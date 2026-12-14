<!-- Sanctum — a privacy-first personal finance and crypto vault.
     Copyright (C) 2026  yfloress

     This program is free software: you can redistribute it and/or modify
     it under the terms of the GNU Affero General Public License as
     published by the Free Software Foundation, either version 3 of the
     License, or (at your option) any later version.

     This program is distributed in the hope that it will be useful,
     but WITHOUT ANY WARRANTY; without even the implied warranty of
     MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
     GNU Affero General Public License for more details.

     You should have received a copy of the GNU Affero General Public License
     along with this program.  If not, see <https://www.gnu.org/licenses/agpl-3.0.html>. -->

<script lang="ts">
  import PrivateAmount from './PrivateAmount.svelte'
  import { app } from '../lib/stores/app.svelte'
  import { formatDate } from '../lib/dates'
  import * as ingestion from '../lib/api/ingestion'
  import * as crypto from '../lib/api/crypto'
  import { errorMessage } from '../lib/errors'
  import { i18n } from '../lib/stores/i18n.svelte'
  import type { CsvAnalysisResult, CustomCsvMapping, ImportResultsResponse, WalletDetailResponse, WalletDto, WalletHoldingDto } from '../lib/types'
  import CustomCsvMapper from './CustomCsvMapper.svelte'

  let { busy = $bindable(false), onimported }: {
    busy?: boolean
    onimported: () => Promise<void>
  } = $props()

  interface Entry {
    id: number
    file: File
    wallet: string
    source: string
    analysis?: CsvAnalysisResult
    mapping?: CustomCsvMapping
    preview?: ImportResultsResponse
    result?: ImportResultsResponse
    error?: string
    allowPartial: boolean
  }

  let sequence = 0
  let entries = $state<Entry[]>([])
  let wallets = $state<WalletDto[]>([])
  let error = $state('')
  let activeMapper = $state<number | null>(null)
  let mapperContent = $state('')
  let walletName = $state('')
  let walletCategory = $state('exchange')
  let drag = $state(false)
  let balances = $state<WalletDetailResponse[]>([])
  let expected = $state<Record<string, string>>({})
  let pending = $derived(entries.filter(row => !row.result))
  let ready = $derived(pending.length > 0 && pending.every(row => row.preview && !row.error))
  let totals = $derived(entries.reduce((sum, row) => {
    if (row.result) {
      sum.inserted += row.result.inserted
      sum.skipped += row.result.skipped
      sum.errors += row.result.errors.length
    }
    return sum
  }, { inserted: 0, skipped: 0, errors: 0 }))

  async function preview(row: Entry, existingContent?: string) {
    row.error = undefined
    row.preview = undefined
    row.allowPartial = false
    if (!row.wallet || (row.analysis && !row.mapping)) return
    const content = existingContent ?? await row.file.text()
    row.preview = row.mapping
      ? await ingestion.previewCustomCsv(content, row.mapping, row.wallet)
      : await ingestion.previewExchangeCsv(content, row.wallet)
  }

  async function addFiles(files: File[]) {
    if (busy || !files.length) return
    busy = true
    error = ''
    try {
      const limit = await ingestion.maxImportFileSize()
      wallets = (await crypto.fetchWallets()).wallets
      for (const file of files) {
        entries.push({ id: ++sequence, file, wallet: '', source: '', allowPartial: false })
        const row = entries[entries.length - 1]
        try {
          if (file.size > limit) throw new Error(i18n.t('crypto-batch-file-large', 'File exceeds the import size limit.'))
          const content = await file.text()
          const detected = await ingestion.detectExchangeSource(content)
          if (detected) {
            row.source = detected.exchange
            row.wallet = wallets.find(w => w.name.toLowerCase() === detected.suggested_wallet.toLowerCase())?.name ?? ''
          } else {
            row.analysis = await ingestion.analyzeCustomCsv(content)
            row.mapping = await ingestion.loadCustomCsvMapping(row.analysis.headers) ?? undefined
          }
          await preview(row, content)
        } catch (e) {
          row.error = errorMessage(e)
        }
      }
    } catch (e) {
      error = errorMessage(e)
    } finally {
      busy = false
    }
  }

  async function changeWallet(row: Entry, name: string) {
    if (busy) return
    busy = true
    row.wallet = name
    try {
      await preview(row)
    } catch (e) {
      row.error = errorMessage(e)
    } finally {
      busy = false
    }
  }

  async function createWallet() {
    if (busy || !walletName.trim()) return
    busy = true
    error = ''
    try {
      await crypto.addWallet(walletName.trim(), walletCategory)
      wallets = (await crypto.fetchWallets()).wallets
      walletName = ''
    } catch (e) {
      error = errorMessage(e)
    } finally {
      busy = false
    }
  }

  async function editMapping(row: Entry) {
    if (busy) return
    busy = true
    try {
      mapperContent = await row.file.text()
      activeMapper = row.id
    } catch (e) {
      row.error = errorMessage(e)
    } finally {
      busy = false
    }
  }

  function closeMapper() {
    activeMapper = null
    mapperContent = ''
  }

  async function loadBalances() {
    balances = []
    for (const name of new Set(entries.filter(row => row.result).map(row => row.wallet))) {
      const wallet = wallets.find(w => w.name === name)
      if (wallet) balances.push(await crypto.fetchWalletDetail(wallet.id))
    }
  }

  async function apply() {
    if (busy || !ready) return
    busy = true
    error = ''
    try {
      for (const row of pending) {
        try {
          const content = await row.file.text()
          const current = row.mapping
            ? await ingestion.previewCustomCsv(content, row.mapping, row.wallet)
            : await ingestion.previewExchangeCsv(content, row.wallet)
          if (current.errors.length && (!row.allowPartial ||
              JSON.stringify(current.errors) !== JSON.stringify(row.preview?.errors))) {
            row.preview = current
            row.allowPartial = false
            break
          }
          row.result = row.mapping
            ? await ingestion.importCustomCsv(content, row.mapping, row.wallet)
            : await ingestion.importExchangeCsv(content, row.wallet)
        } catch (e) {
          row.error = errorMessage(e)
          break
        }
      }
      if (entries.some(row => row.result)) {
        // Refresh the wallet list so the "last import" stamps show this run.
        wallets = (await crypto.fetchWallets()).wallets
        await onimported()
        await loadBalances()
      }
    } catch (e) {
      error = errorMessage(e)
    } finally {
      busy = false
    }
  }

  function difference(text: string, recorded: number): string {
    if (!text || !Number.isFinite(Number(text))) return ''
    const delta = Number(text) - recorded
    const tolerance = 4 * Number.EPSILON * Math.max(Math.abs(recorded), Math.abs(Number(text)))
    return Math.abs(delta) <= tolerance
      ? i18n.t('crypto-batch-matches', 'Matches')
      : i18n.t('crypto-batch-difference', 'Difference') + ' ' + Number(delta.toPrecision(15))
  }

  function hasOpeningBalance(detail: WalletDetailResponse, coinId: string): boolean {
    return detail.transactions.some(t => t.subtype === 'opening_balance' && t.coin_id === coinId)
  }

  /** When the wallet's history was last refreshed by an import, formatted
   *  for display. Empty when the wallet has never been imported. */
  function lastImportText(name: string): string {
    const stamp = wallets.find(w => w.name === name)?.last_import
    if (!stamp) return ''
    const date = formatDate(stamp)
    return i18n.tArgs('crypto-batch-last-import', { date }, `Last import: ${date}`)
  }

  /** Earliest recorded movement touching a coin, mirroring the ledger guard:
   *  an opening balance must sit strictly before it. */
  function firstMovementDate(detail: WalletDetailResponse, coinId: string): string | null {
    let first: string | null = null
    for (const t of detail.transactions) {
      const touches = t.coin_id === coinId || (t.fee_coin_id === coinId && Number(t.fee_amount) > 0)
      if (!touches) continue
      const day = t.date.slice(0, 10)
      if (first === null || day < first) first = day
    }
    return first
  }

  function dayBefore(iso: string): string {
    const date = new Date(iso + 'T00:00:00Z')
    date.setUTCDate(date.getUTCDate() - 1)
    return date.toISOString().slice(0, 10)
  }

  /** The typed expected balance differs from what the history records: the
   *  missing coins become an opening balance dated before the first
   *  movement, so the recorded history stays untouched. */
  async function setAsOpeningBalance(detail: WalletDetailResponse, holding: WalletHoldingDto) {
    if (busy) return
    const key = JSON.stringify([detail.id, holding.coin_id])
    const text = expected[key] ?? ''
    const delta = Number(text) - holding.recorded_amount
    const tolerance = 4 * Number.EPSILON * Math.max(Math.abs(holding.recorded_amount), Math.abs(Number(text)))
    if (!Number.isFinite(delta) || delta <= tolerance) return
    busy = true
    error = ''
    try {
      const first = firstMovementDate(detail, holding.coin_id)
      await crypto.addCryptoTransaction({
        wallet_id: detail.id,
        coin_id: holding.coin_id,
        symbol: holding.symbol,
        transaction_type: 'trade',
        amount: String(Number(delta.toPrecision(15))),
        price: '0',
        fee: '0',
        date: first ? dayBefore(first) : new Date().toISOString().slice(0, 10),
        subtype: 'opening_balance',
      })
      delete expected[key]
      await onimported()
      await loadBalances()
      app.showToast(i18n.t('crypto-batch-opening-created', 'Opening balance created'))
    } catch (e) {
      error = errorMessage(e)
    } finally {
      busy = false
    }
  }
</script>

<div class="batch" aria-busy={busy}>
  <label class="drop" class:drag class:inactive={busy}>
    <span class="upload-icon" aria-hidden="true"></span>
    <strong>{i18n.t('crypto-batch-select', 'Choose or drop history files')}</strong>
    <span class="extensions">CSV · TSV · TXT</span>
    <input type="file" accept=".csv,.tsv,.txt" multiple disabled={busy}
      aria-label={i18n.t('crypto-batch-select', 'Choose or drop history files')}
      ondragenter={() => drag = true}
      ondragleave={() => drag = false}
      ondrop={() => drag = false}
      onchange={e => { const files = Array.from(e.currentTarget.files ?? []); e.currentTarget.value = ''; void addFiles(files) }} />
  </label>
  <details class="exchange-help">
    <summary>{i18n.t('settings-import-exchange-help', 'How to export from each exchange or wallet')}</summary>
    <ul class="exchange-help-list">
      <li>{i18n.t('import-exchange-hint-kraken', 'Kraken: Documents > export Ledgers and Trades CSV files (you can upload both together).')}</li>
      <li>{i18n.t('import-exchange-hint-kraken-pro', 'Kraken Pro: History > Statements > export Ledgers and Trades CSV files (you can upload both together).')}</li>
      <li>{i18n.t('import-exchange-hint-binance', 'Export from Binance: Orders > Transaction History > Generate All Statements')}</li>
      <li>{i18n.t('import-exchange-hint-mexc', 'MEXC: Help Center > Account Data Export > select required reports > convert to CSV. Supports 17 report CSV types; you can upload multiple files at once.')}</li>
      <li>{i18n.t('import-exchange-hint-notbank', 'NotBank (CryptoMarket): Exchange Pro > Reports > Single Report > Transaction and Trade Activity (you can upload both together).')}</li>
      <li>{i18n.t('import-exchange-hint-feather', 'Export from Feather Wallet: History > Export CSV')}</li>
      <li>{i18n.t('import-exchange-hint-monero-gui', 'Export from Monero GUI: Wallet > History > Export CSV')}</li>
      <li>{i18n.t('import-exchange-hint-monero-view-only', 'Monero without the spend key: in Feather, Wallet > View-Only creates a wallet from your address and private view key. Import its key images (needs your own node or a trusted one) so outgoing payments count, then export the History CSV.')}</li>
    </ul>
  </details>
  {#if entries.length}
    <details>
      <summary>{i18n.t('crypto-batch-new-wallet', 'Create a destination wallet')}</summary>
      <div class="controls">
        <input aria-label={i18n.t('settings-import-wallet-placeholder', 'Wallet name')} bind:value={walletName}
          placeholder={i18n.t('settings-import-wallet-placeholder', 'Wallet name')} disabled={busy} />
        <select aria-label={i18n.t('crypto-wallet-category', 'Category')} bind:value={walletCategory} disabled={busy}>
          <option value="exchange">Exchange</option><option value="software">Software</option><option value="hardware">Hardware</option>
        </select>
        <button class="glass-btn" onclick={createWallet} disabled={busy || !walletName.trim()}>{i18n.t('crypto-batch-create', 'Create')}</button>
      </div>
    </details>
  {/if}
  {#each entries as row (row.id)}
    {@const summary = row.result ?? row.preview}
    <section>
      <div class="file-heading"><div><strong>{row.file.name}</strong>{#if row.source}<small>{row.source}</small>{/if}</div>
        {#if !row.result}
          <button class="glass-btn" disabled={busy} onclick={() => { if (activeMapper === row.id) closeMapper(); entries = entries.filter(r => r.id !== row.id) }}>
            {i18n.t('crypto-batch-remove', 'Remove')}
          </button>
        {/if}
      </div>
      {#if (row.source || row.analysis) && !row.result}
        <label>{i18n.t('settings-import-target-wallet', 'Target Wallet')}
          <select value={row.wallet} disabled={busy} onchange={e => changeWallet(row, e.currentTarget.value)}>
            <option value="">—</option>
            {#each wallets as w (w.id)}<option value={w.name}>{w.name}</option>{/each}
          </select>
        </label>
        {#if row.wallet && lastImportText(row.wallet)}
          <small>{lastImportText(row.wallet)}</small>
        {/if}
        {#if row.analysis}
          {#if activeMapper === row.id}
            <CustomCsvMapper headers={row.analysis.headers} sampleRow={row.analysis.sample_row} content={mapperContent}
              wallets={wallets.map(w => w.name)} initialWallet={row.wallet} loading={busy}
              submitLabel={i18n.t('settings-import-preview-btn', 'Preview')}
              oncancel={closeMapper} onimport={(mapping, name) => { row.mapping = mapping; closeMapper(); void changeWallet(row, name) }} />
          {:else}
            <button class="glass-btn" disabled={busy} onclick={() => editMapping(row)}>{i18n.t('crypto-batch-map', 'Review columns')}</button>
          {/if}
        {/if}
      {/if}
      {#if summary}
        <p>{row.result ? i18n.t('history-added', 'Added') : i18n.t('history-to-add', 'To add')} {summary.inserted}
          · {i18n.t('settings-import-skipped', 'Skipped:')} {summary.skipped}</p>
        {#if row.result}<p>{i18n.t('settings-import-target-wallet', 'Target wallet')} · {row.wallet}</p>{/if}
        {#if summary.skipped > 0}
          <ul>{#each Object.entries(summary.skipped_reasons ?? {}) as [reason, count]}<li>{reason} · {count}</li>{/each}</ul>
        {/if}
        {#if summary.errors.length}
          <details><summary>{i18n.t('settings-import-errors', 'Errors')} ({summary.errors.length})</summary>
            <ul>{#each summary.errors as issue}<li>{issue.line ?? '—'} · {issue.message}</li>{/each}</ul>
          </details>
          {#if !row.result}
            <label><input type="checkbox" bind:checked={row.allowPartial} disabled={busy} />
              {i18n.t('crypto-batch-partial', 'Import valid rows and skip these errors')}</label>
          {/if}
        {/if}
      {/if}
      {#if row.error}<p role="alert">{row.error}</p>
        {#if row.wallet && (row.source || row.mapping)}
          <button class="glass-btn" disabled={busy} onclick={() => changeWallet(row, row.wallet)}>{i18n.t('crypto-batch-retry', 'Retry preview')}</button>
        {/if}
      {/if}
    </section>
  {/each}
  {#if pending.length}
    <small>{i18n.t('crypto-batch-overlap', 'Previews are per file. Overlaps are checked again as each file is imported.')}</small>
    <button class="primary-btn" disabled={busy || !ready || pending.some(r => r.preview?.errors.length && !r.allowPartial)} onclick={apply}>
      {i18n.t('crypto-batch-apply', 'Import reviewed files')} ({pending.length})
    </button>
  {/if}
  {#if entries.some(row => row.result)}
    <p>{i18n.t('settings-import-inserted', 'Inserted:')} {totals.inserted} · {i18n.t('settings-import-skipped', 'Skipped:')} {totals.skipped} · {i18n.t('settings-import-errors', 'Errors')} {totals.errors}</p>
    {#each balances as detail (detail.id)}
      <details open>
        <summary>{detail.name} · {i18n.t('crypto-batch-balances', 'Compare balances')}{#if lastImportText(detail.name)} · {lastImportText(detail.name)}{/if}</summary>
        {#each detail.holdings as holding (holding.coin_id)}
          {@const key = JSON.stringify([detail.id, holding.coin_id])}
          {@const entered = !!expected[key] && Number.isFinite(Number(expected[key]))}
          {@const delta = entered ? Number(expected[key]) - holding.recorded_amount : 0}
          {@const tolerance = 4 * Number.EPSILON * Math.max(Math.abs(holding.recorded_amount), Math.abs(delta))}
          <div class="controls"><PrivateAmount value={holding.recorded_amount} unit={holding.symbol} />
            {#if !app.hideBalances}
            <input type="number" step="any" aria-label={holding.symbol + ' · ' + i18n.t('crypto-batch-expected', 'Wallet balance')} placeholder={i18n.t('crypto-batch-expected', 'Wallet balance')}
              value={expected[key] ?? ''} oninput={e => expected[key] = e.currentTarget.value} />
            {difference(expected[key], holding.recorded_amount)}
            {#if entered && delta > tolerance}
              {#if hasOpeningBalance(detail, holding.coin_id)}
                <small>{i18n.t('crypto-batch-opening-exists', 'This wallet already has an opening balance for that asset.')}</small>
              {:else}
                <button class="glass-btn" disabled={busy} onclick={() => setAsOpeningBalance(detail, holding)}>
                  {i18n.t('crypto-batch-set-opening', 'Use as opening balance')}
                </button>
              {/if}
            {:else if entered && delta < -tolerance}
              <small>{i18n.t('crypto-batch-opening-negative', 'The recorded balance exceeds the file. An opening balance cannot remove coins; review the import.')}</small>
            {/if}
            {/if}
          </div>
        {:else}
          <p>{i18n.t('crypto-batch-no-balances', 'No holdings recorded for this wallet.')}</p>
        {/each}
      </details>
    {/each}
  {/if}
  {#if error}<p role="alert">{error}</p>{/if}
  {#if busy}<p role="status">{i18n.t('settings-import-loading', 'Loading...')}</p>{/if}
</div>

<style>
  .batch { display: grid; gap: 1rem; }
  .drop {
    position: relative; display: grid; gap: .35rem; justify-items: center; text-align: center;
    padding: 1.5rem 1rem; border: 1px dashed var(--accent); border-radius: var(--radius-md, 12px);
    background: var(--accent-glow); color: var(--text-primary);
  }
  .drop input { position: absolute; inset: 0; width: 100%; height: 100%; opacity: 0; cursor: pointer; }
  .drop.drag, .drop:focus-within { outline: 2px solid var(--accent); outline-offset: 2px; }
  .drop.inactive { opacity: .65; }
  .upload-icon { width: 1.65rem; height: 1.65rem; background: var(--accent); mask: url('/assets/icons/upload.svg') center / contain no-repeat; }
  .extensions, small { color: var(--text-secondary); font-size: .875rem; }
  .exchange-help { font-size: .875rem; }
  .exchange-help summary { cursor: pointer; color: var(--text-secondary); user-select: none; }
  .exchange-help summary:hover { color: var(--text-primary); }
  .exchange-help-list { margin: 6px 0 0; padding-left: 1.1rem; display: grid; gap: 6px; color: var(--text-secondary); line-height: 1.45; }
  section, details[open] { display: grid; gap: .75rem; }
  section, details { padding: 1rem; border: 1px solid var(--glass-border-hover); border-radius: var(--radius-md, 12px); background: var(--row-bg); min-width: 0; }
  .file-heading { display: flex; align-items: start; justify-content: space-between; gap: .75rem; }
  .file-heading > div { min-width: 0; display: grid; }
  strong, p, li { overflow-wrap: anywhere; }
  .controls { display: flex; align-items: center; flex-wrap: wrap; gap: .65rem; }
  .controls > input, .controls > select { flex: 1 1 10rem; }
  section > label { display: grid; gap: .35rem; }
  section > label:has(input[type="checkbox"]) { display: block; }
  details > .controls { margin-top: .7rem; }
  p, ul { margin: 0; }
  summary { cursor: pointer; font-weight: 600; }
  [role="alert"] { color: var(--danger); }
  .batch > .primary-btn { justify-self: end; }
  @media (max-width: 480px) { .batch > .primary-btn { width: 100%; } }
</style>
