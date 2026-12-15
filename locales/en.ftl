# ==================== Sanctum English Translations ====================
# Base language file - all keys must be defined here first
#
# Fluent syntax: https://projectfluent.org/fluent/guide/
# - Variables: { $variableName }
# - Plurals: { $count -> [one] item *[other] items }

# ==================== Common ====================
app-name = SANCTUM
app-subtitle = Personal Financial Fortress

# Common actions
action-delete = Delete
action-edit = Edit
action-close = Close
action-undo = Undo

# Time
time-today = Today

# ==================== Login Page ====================
login-subtitle = Privacy-first personal vault
login-placeholder-unlock = Enter master password
login-placeholder-create = Create master password
login-unlock = Unlock vault
login-create = Create vault
login-confirm-create = Confirm creation
login-authenticating = Authenticating...
login-initializing = Initializing...
login-weak-hint = Press again to create it anyway with this weak password
login-restore = Restore from backup
login-label-unlock = Master password
login-label-create = Choose a master password
login-show-password = Show password
login-hide-password = Hide password
login-caps-lock = Caps Lock is on
login-create-hint = It encrypts everything and cannot be recovered: if you forget it, the data is lost. Write it down somewhere safe.
login-version = Sanctum v0.1.0

# ==================== Sidebar ====================
nav-dashboard = Dashboard
nav-finances = Finances
nav-crypto = Crypto
nav-settings = Settings
nav-lock = Lock
nav-collapse = Collapse
nav-expand = Expand
nav-group-overview = Overview
nav-group-vault = Vault
nav-group-system = System
nav-hide-balances = Hide Balances
nav-light-mode = Light mode
nav-dark-mode = Dark mode
nav-show-balances = Show Balances
nav-menu = Menu
nav-close = Close

# ==================== Dashboard ====================
dashboard-retry = Retry
dashboard-net-worth = Net Worth
dashboard-fx-missing = No exchange rate yet: totals that mix currencies are approximate. Sync prices in Crypto.
dashboard-fiat = Fiat
dashboard-crypto = Crypto
dashboard-income = Income
dashboard-expenses = Expenses
dashboard-net = Net
dashboard-last = last
dashboard-net-worth-trend = Net Worth Trend
dashboard-monthly-cash-flow = Monthly Cash Flow
dashboard-last-6-months = Last 6 months
dashboard-no-data-range = No data for this range
dashboard-spending-breakdown = Spending Breakdown
dashboard-recent-activity = Recent Activity
dashboard-welcome = Welcome to Sanctum
dashboard-welcome-desc = Add accounts and transactions in the Finances page to see your overview here.

# Tabs & hero
finances-total-balance = Total Balance
finances-tab-overview = Overview
finances-tab-activity = Activity
finances-tab-accounts = Accounts
finances-tab-credits = Credits
finances-tab-planning = Planning
finances-budget-this-month = Budget this month
finances-budget-manage = Manage
finances-no-budgets-hint = No budgets yet. Set a monthly limit per category in Planning.
finances-tab-settings = Settings

# Overview stats
finances-income-this-month = Income this month
finances-expenses-this-month = Expenses this month
finances-net-this-month = Net this month
finances-vs-last-month = vs. the same days last month
finances-mixed-currency-note = This month has accounts in more than one currency, so the totals are not added up.

# Overview charts
finances-monthly-overview = Monthly Overview
finances-balance-distribution = Balance Distribution
finances-no-positive-balances = No positive balances to display
finances-expenses-by-category = Expenses by Category

# Overview accounts section
finances-accounts = Accounts
finances-transfer = Transfer
finances-new-account = New Account
finances-no-accounts = No accounts yet.
finances-recent-transactions = Recent Transactions
finances-view-all = View All
finances-no-transactions = No transactions yet.

# Activity
finances-search-placeholder = Search transactions...
finances-all-accounts = All Accounts
finances-all-categories = All Categories
finances-date-range = Date range
finances-date-all = All time
finances-date-this-month = This month
finances-date-last-30 = Last 30 days
finances-date-last-90 = Last 90 days
finances-date-this-year = This year
finances-date-custom = Custom range
finances-date-from = From
finances-date-to = To
finances-clear = Clear
filters-button = Filters
filters-clear = Clear filters
filters-done = Done
filters-remove = Remove filter
crypto-filter-wallet = Wallet
crypto-filter-type = Type
finances-new-entry = New Entry
finances-no-matching = No matching transactions
finances-no-transactions-yet = No transactions yet
finances-load-more = Load More

# Accounts tab
finances-my-accounts = My Accounts
finances-no-accounts-create = No accounts yet. Create your first account.

# Settings/Categories
finances-new-category = New Category
finances-category-placeholder = Category name...
finances-expense = Expense
finances-expenses = Expenses
finances-income = Income
finances-add = Add

# Detail panel
finances-change-icon = Change Icon
finances-close = Close
finances-type = Type
finances-currency = Currency
finances-balance = Balance
finances-edit-account = Edit Account
finances-delete-account = Delete Account
finances-reconcile = Reconcile
finances-tags = Tags
finances-tags-placeholder = snack, work...
finances-tag-remove = Remove {$tag}
finances-all-tags = All Tags
finances-bulk-tag = Add tag
finances-bulk-tagged = {$count} tagged

# Reconciliation
reconcile-title = Reconcile {$account}
reconcile-hint = Enter the balance your bank shows, then tick the rows that appear on your statement.
reconcile-statement = Balance according to your bank
reconcile-marked = Marked in Sanctum
reconcile-difference = Difference
reconcile-balanced = Everything matches.
reconcile-nothing-pending = Nothing left to confirm on this account.
reconcile-confirm = Confirm {$count}
reconcile-done = {$count} confirmed
reconcile-confirmed = Confirmed against your bank

# Transaction modal
finances-edit-transaction = Edit Transaction
finances-add-transaction = Add Transaction
finances-account = Account
finances-amount = Amount
finances-category = Category
finances-select = Select...
finances-description = Description
finances-date = Date
finances-cancel = Cancel
finances-update = Update
finances-add-btn = Add

# Account modal
finances-edit-account-modal = Edit Account
finances-new-account-modal = New Account
finances-name = Name
finances-account-name-placeholder = Account name
finances-account-type-bank = Bank
finances-account-type-savings = Savings
finances-account-type-credit = Credit Card
finances-account-type-cash = Cash
finances-account-type-other = Other
finances-initial-balance = Initial Balance
finances-icon = Icon
finances-change = Change
finances-create = Create

# Transfer modal
finances-edit-transfer = Edit Transfer
finances-transfer-funds = Transfer Funds
finances-from = From
finances-to = To
finances-transfer-note = Transfer note
finances-transfer-btn = Transfer

# Toast messages
finances-tx-added = Transaction added
finances-tx-updated = Transaction updated
finances-tx-deleted = Transaction deleted
finances-tx-restored = Transaction restored
finances-acc-created = Account created
finances-acc-updated = Account updated
finances-acc-deleted = Account deleted
finances-acc-restored = Account restored
finances-archived-accounts = Archived Accounts
finances-restore = Restore
finances-duplicate = Duplicate
finances-tf-completed = Transfer completed
finances-tf-updated = Transfer updated
finances-cat-added = Category added
finances-cat-deleted = Category deleted
finances-cat-restored = Category restored

# -- Tabs & Hero --
crypto-tab-portfolio = Portfolio
crypto-tab-wallets = Wallets
crypto-tab-tax = Tax
crypto-tab-activity = Activity
crypto-portfolio-value = Portfolio Value
crypto-last-updated-label = Last updated: {$value}
crypto-toast-synced = Prices updated
crypto-consent-title = Coins outside the top 250
crypto-consent-message = Sanctum fetches the 250 largest coins in one request that is the same for every user. These are outside it, so getting their price means asking CoinGecko for them by name, which reveals that you follow them.
crypto-consent-allow = Allow
crypto-welcome = Welcome to Crypto
crypto-welcome-desc = Add wallets and transactions in the Wallets tab to start tracking your portfolio.

# -- Ticker bar --
crypto-no-tickers = No tickers configured
crypto-sync-prices = Sync prices
crypto-configure-ticker = Configure ticker

# -- Portfolio tab --
crypto-new-transaction = New Transaction
crypto-unrealized-pnl = Unrealized P&L
crypto-realized-ytd = Realized YTD
crypto-roi = ROI
crypto-portfolio-trend = Portfolio Trend
crypto-trend-period = in {$days} days
crypto-distribution = Distribution
crypto-recent-transactions = Recent Transactions
crypto-view-all = View all
crypto-no-transactions = No transactions yet.
crypto-search-transactions = Search transactions...
crypto-no-matching = No matching transactions
crypto-load-more = Load More
crypto-no-assets-empty = No assets yet. Create a wallet and add transactions to get started.

# -- Wallets tab --
crypto-wallets-title = Wallets
crypto-add-wallet = Add Wallet
crypto-no-wallets = No wallets yet.
crypto-wallet-assets-one = asset
crypto-wallet-assets-other = assets
crypto-delete-wallet = Delete Wallet

# -- Wallet detail panel --
crypto-click-rename = Click to rename
crypto-holdings = Holdings
crypto-transactions = Transactions
crypto-save = Save
crypto-cancel = Cancel
crypto-saving = Saving...
crypto-edit = Edit
crypto-delete = Delete
crypto-duplicate = Duplicate
crypto-all-wallets = All Wallets
crypto-all-types = All Types
crypto-type-trade = Trade
crypto-type-income = Income
crypto-type-expense = Expense
crypto-type-transfer = Transfer
crypto-toast-tx-duplicated = Transaction duplicated
crypto-change = Change
crypto-close = Close
crypto-wallet-icon = Wallet Icon
crypto-change-icon = Change Icon

# -- Asset detail panel --
crypto-amount = Amount
crypto-value = Value
crypto-allocation = Allocation

# -- Tax tab --
crypto-tax-period-id = Tax Period ID
crypto-tax-period-placeholder = e.g., 2024
crypto-tax-load-settings = Load Settings
crypto-tax-jurisdiction = Jurisdiction
crypto-tax-method = Method
crypto-tax-generate-report = Generate Report

# -- Tax report --
crypto-tax-report-summary = Report Summary
crypto-tax-disposals = Disposals
crypto-tax-total-proceeds = Total Proceeds
crypto-tax-total-cost = Total Cost
crypto-tax-total-gain = Total Gain
crypto-tax-short-term = Short-term Gain
crypto-tax-long-term = Long-term Gain
crypto-tax-warnings = Warnings
crypto-tax-readiness = Readiness
crypto-tax-events = Events (showing first 50)
crypto-tax-col-date = Date
crypto-tax-col-coin = Coin
crypto-tax-col-amount = Amount
crypto-tax-col-proceeds = Proceeds
crypto-tax-col-cost-basis = Cost Basis
crypto-tax-col-gain = Gain
crypto-tax-col-term = Term
crypto-tax-export-events = Export Events CSV
crypto-tax-export-history = Export History CSV

# -- IPC import --
crypto-ipc-label = IPC Price History
crypto-ipc-no-data = No IPC data imported
crypto-ipc-import = Import IPC CSV
crypto-ipc-desc = Download the official IPC series, convert it to CSV, and import it here. No network requests are made by default.

# -- Tax settings modal --
crypto-tax-settings-title = Tax Settings
crypto-tax-jurisdiction-us = United States
crypto-tax-jurisdiction-cl = Chile
crypto-tax-jurisdiction-other = Other
crypto-tax-method-fifo = FIFO
crypto-tax-method-lifo = LIFO
crypto-tax-method-hifo = HIFO
crypto-tax-method-avg = Average Cost
crypto-tax-method-chile-hint = Chile (SII) only accepts FIFO and Average Cost.
crypto-tax-method-usa-hint = USA accepts FIFO and Specific ID (LIFO/HIFO); average cost is not allowed for crypto.
crypto-tax-include-swaps-label = Include Swaps in Disposals
crypto-tax-include-fee-label = Include Fee Crypto as Disposal
crypto-tax-exclude-wallets = Exclude Wallets
crypto-tax-loading-settings = Loading…
crypto-tax-regenerate = Regenerate
crypto-tax-onboarding-title = Tax Reporting
crypto-tax-onboarding-desc = Generate a tax report for your crypto transactions. Follow the steps below to get started.
crypto-tax-step1-title = Enter tax year
crypto-tax-step1-desc = Type the year to report (e.g. 2024) and load your settings.
crypto-tax-step2-title = Configure jurisdiction & method
crypto-tax-step2-desc = Select your tax jurisdiction, cost basis method, and optional settings. For Chile, import IPC data.
crypto-tax-step3-title = Generate & export
crypto-tax-step3-desc = Generate the report, review warnings, fix missing prices, and export CSV for your filing.
crypto-tax-chile-info-title = Chile Tax Notes
crypto-tax-chile-ipc = IPC adjustments (correccion monetaria) are applied to cost basis and gains automatically.
crypto-tax-chile-clp = All values in this report are shown in Chilean Pesos (CLP). For filing, use the Dolar Observado published by SII.
crypto-tax-chile-f22 = File under Formulario 22, Línea 10, code 1032 (mayor valor, other income). Verify current codes in the SII suplemento tributario.
crypto-tax-chile-exemption = Net annual income under 13.5 UTA (~$11.3M CLP in 2026) is exempt from IGC.
crypto-tax-chile-fees = Fees and commissions treatment may vary. Consult a Chilean tax professional for your specific situation.
crypto-tax-beta-badge = Beta
crypto-tax-disclaimer = Tax reporting is experimental. These figures are estimates, not tax advice — verify the results with a qualified tax professional before filing.
crypto-tax-exclude-wallets-desc = Wallets you exclude are left out of tax calculations (e.g. DeFi play wallets or donation-only wallets).
crypto-tax-no-wallets = No wallets to exclude.
crypto-tax-excluded-suffix = wallet(s) excluded
crypto-tax-saved = Saved
crypto-tax-report-stale = Settings changed since this report was generated. Regenerate to apply them.
crypto-tax-no-disposals = No taxable disposals in this period. Income, transfers and unsold holdings do not produce a gain until sold or swapped.
crypto-tax-export-title = Export Tax CSV
crypto-tax-taxable-income = Taxable Income
crypto-tax-end-balance = End-of-period Balance
crypto-tax-tx-in-period = Transactions in Period
crypto-tax-volume = Volume Processed
crypto-tax-fetch-price = Fetch price
crypto-tax-fetching = Fetching…
crypto-tax-toast-price-filled = Price filled successfully

# -- Add wallet modal --
crypto-new-wallet = New Wallet
crypto-wallet-name = Name
crypto-wallet-name-placeholder = Wallet name
crypto-wallet-category = Category
crypto-wallet-create = Create

# -- Ticker config modal --
crypto-ticker-tab = Ticker
crypto-coins-tab = Coins
crypto-ticker-active = Active — use arrows to reorder
crypto-ticker-no-selected = No tickers selected yet.
crypto-ticker-add-coins = Add coins
crypto-ticker-search = Search coins...
crypto-ticker-save = Save
crypto-fx-stale = Rate is out of date — sync to refresh it

# -- Coin catalog --
crypto-custom-coin = Add Custom Coin
crypto-custom-id = ID
crypto-custom-name = Name
crypto-custom-symbol = Symbol
crypto-custom-add = Add

# -- Transaction modal --
crypto-tx-title = New Transaction
crypto-tx-buy = Buy
crypto-tx-sell = Sell
crypto-tx-income = Income
crypto-tx-fee = Fee
crypto-tx-transfer = Transfer
crypto-tx-swap = Swap
crypto-tx-coin = Coin
crypto-tx-search-coin = Search coin...
crypto-tx-wallet = Wallet
crypto-tx-from-wallet = From Wallet
crypto-tx-to-wallet = To Wallet
crypto-tx-amount = Amount
crypto-tx-received-amount = Received Amount (optional)
crypto-tx-received-placeholder = Same as sent if empty
# Transaction action labels (in list rows)
crypto-tx-received = Received {$detail}
crypto-tx-sent = Sent {$detail}
crypto-tx-transferred = Transferred {$detail}
crypto-tx-sold = Sold {$detail}
crypto-tx-swapped = Swapped {$detail}
crypto-tx-bought = Bought {$detail}
crypto-tx-from-coin = From Coin
crypto-tx-from-amount = From Amount
crypto-tx-to-coin = To Coin
crypto-tx-to-amount = To Amount
crypto-tx-price = Price (per coin)
crypto-tx-fee-label = Fee
crypto-tx-date = Date
crypto-tx-notes = Notes (optional)
crypto-tx-notes-placeholder = Notes...
crypto-tx-add = Add
crypto-tx-edit-title = Edit Transaction
crypto-tx-subtype = Subtype
crypto-tx-fee-coin-id = Fee Coin (optional)
crypto-tx-fee-coin-amount = Fee Coin Amount (optional)
crypto-tx-override-proceeds = Override Proceeds (optional)
crypto-tx-override-cost-basis = Override Cost Basis (optional)

# -- Toast messages --
crypto-toast-ticker-saved = Ticker config saved
crypto-toast-no-coins-sync = No coins to sync. Configure ticker first.
crypto-toast-custom-added = Custom coin added
crypto-toast-custom-deleted = Custom coin deleted
crypto-toast-tx-added = Transaction added
crypto-toast-tx-updated = Transaction updated
crypto-toast-tx-deleted = Transaction deleted
crypto-toast-tx-restored = Transaction restored
crypto-toast-wallet-restored = Wallet restored
crypto-toast-custom-restored = Custom coin restored
crypto-toast-wallet-created = Wallet created
crypto-toast-wallet-deleted = Wallet deleted
crypto-toast-wallet-renamed = Wallet renamed
crypto-toast-ipc-imported = IPC data imported
crypto-toast-settings-saved = Settings saved
crypto-toast-enter-period = Please enter a period ID
crypto-toast-exported = Exported to {$path}

# ==================== Settings ====================
settings-title = Settings

# Section headers
settings-appearance = Appearance
settings-regional = Regional
settings-security = Security
settings-vault-backup = Vault Backup
settings-data-import = Data Import
settings-data-sync = Data Sync
settings-about = About
settings-reset-section = Reset

# Appearance
settings-dark-mode = Dark Mode
settings-dark-mode-desc = Toggle dark/light theme
settings-background = Background
settings-background-desc = Choose the app background style
settings-bg-aurora = Aurora
settings-bg-diamonds = Diamonds
settings-bg-dots = Dots
settings-bg-dragon = Dragon
settings-bg-stars = Stars

# Regional
settings-preferred-currency = Preferred Currency
settings-language = Language

# Security
settings-session-timeout = Session Timeout
settings-session-timeout-desc = Auto-lock after inactivity
settings-timeout-5min = 5 minutes
settings-timeout-15min = 15 minutes
settings-timeout-30min = 30 minutes
settings-timeout-1hour = 1 hour

# Vault Backup
settings-vault-note = Your vault is encrypted with SQLCipher (AES-256).
settings-export-vault = Export Vault
settings-last-backup = Last backup
settings-last-backup-never = never
settings-last-backup-days = {$count} days ago
settings-export-transactions = Export Transactions
settings-export-transactions-desc = Plain CSV of your whole ledger, unencrypted
settings-export-csv-done = {$count} transactions exported
settings-export-btn = Export
settings-export-success = Backup saved successfully

# Data Import
settings-import-generic = Generic CSV
settings-import-generic-desc = Import transactions from a CSV file
settings-import-exchange = Exchange / Wallet CSV
settings-import-exchange-desc = Import from Kraken, Binance, MEXC, Feather, Monero…
settings-import-custom = Custom CSV (manual mapping)
settings-import-custom-desc = Import from any other exchange by mapping its columns
settings-import-custom-intro = Match each Sanctum field to a column from your CSV. Date, asset and amount are required.
settings-import-custom-preview = Column preview (first row)
settings-import-custom-select = — Select column —
settings-import-custom-none = — None —
settings-import-custom-no-wallets = Create a wallet in the Crypto section first.
settings-import-custom-date = Date
settings-import-custom-asset = Asset (coin)
settings-import-custom-amount = Amount
settings-import-custom-type = Type
settings-import-custom-fee = Fee
settings-import-custom-fee-currency = Fee currency
settings-import-custom-price = Price
settings-import-custom-notes = Notes
settings-import-select-file = Select File
settings-import-loading = Loading...
settings-import-detected = Detected:
settings-import-records = records
settings-import-target-wallet = Target Wallet
settings-import-wallet-placeholder = Wallet name
settings-import-wallet-required = Wallet name is required
settings-import-no-detection = Could not detect exchange format
settings-import-preview-btn = Preview
settings-import-to-add = to add
settings-import-to-skip = to skip
settings-import-importing = Importing...
settings-import-confirm = Confirm Import
settings-import-processed = Processed:
settings-import-inserted = Inserted:
settings-import-skipped = Skipped:
settings-import-errors = Errors
settings-import-missing-note = The file uses accounts, wallets or categories that do not exist yet. Create them to import its rows.
settings-import-create-missing = Create and preview again
settings-import-line = Line
settings-import-done = Done

# Data Sync
settings-auto-fetch = Auto-fetch Prices
settings-auto-fetch-desc = Off: Sanctum never goes online on its own. On: refreshes prices every 10 minutes while the window is visible.
settings-use-proxy = Use Proxy
settings-use-proxy-desc = Route API calls through a proxy
settings-proxy-url = Proxy URL
settings-proxy-placeholder = socks5h://127.0.0.1:9050
settings-proxy-no-url = Without a proxy URL, Sanctum makes no network requests.

# About
settings-about-version = Version
settings-about-encryption = Encryption
settings-about-storage = Storage

# Reset
settings-reset-all = Reset All Settings
settings-reset-all-desc = Restore default values for all settings
settings-reset-btn = Reset
settings-reset-success = Settings reset to defaults

# Common actions
settings-cancel = Cancel

# Confirmation dialogs
confirm-delete-title = Confirm Delete
confirm-delete-message = This action cannot be undone.
confirm-delete-button = Delete
confirm-delete-account = Are you sure you want to delete this account?
confirm-delete-account-tx-count = This will also remove {$count} transaction(s).
confirm-delete-category = Are you sure you want to delete this category?
confirm-delete-transaction = Are you sure you want to delete this transaction?
confirm-reset-settings = Reset all settings to their default values? This will not affect your data.

# ==================== Data Import ====================

import-errors = Errors

import-error-account-not-found = Account not found: { $name }
import-error-currency-mismatch-detail = Currency mismatch: import has { $import } but account { $account } uses { $expected }
import-error-category-not-found-detail = Category not found: { $name } (type: { $type })
import-error-destination-account-not-found = Destination account not found: { $name }
import-error-same-account-transfer = Cannot transfer to the same account
import-error-transfer-currency-mismatch = Transfers need both accounts in the same currency ({ $from } → { $to })
import-error-wallet-not-found = Wallet not found: { $name }
import-error-insufficient-crypto-balance = Insufficient { $symbol } balance in { $wallet }: have { $available }, need { $required }
import-error-db-read = The wallet balance could not be read to verify this row. Try the import again.
import-error-db-write = This row could not be saved. Try the import again.
import-skipped-duplicate-transaction = Duplicate transaction (same date/account/amount/type/description)
import-skipped-duplicate-crypto = Duplicate crypto transaction (same date/wallet/coin/type/amount)
import-skipped-crypto-not-found = Crypto asset not found in catalog (row ignored)

import-preview-change-income = Income
import-preview-change-expense = Expense
import-preview-change-transfer = Transfer
import-preview-change-crypto = Crypto Transaction

# ==================== Exchange CSV Import ====================
import-exchange-hint-kraken = Kraken: Documents > export Ledgers and Trades CSV files (you can upload both together).
import-exchange-hint-kraken-pro = Kraken Pro: History > Statements > export Ledgers and Trades CSV files (you can upload both together).
import-exchange-hint-binance = Export from Binance: Orders > Transaction History > Generate All Statements
import-exchange-hint-mexc = MEXC: Help Center > Account Data Export > select required reports > convert to CSV. Supports 17 report CSV types; you can upload multiple files at once.
import-exchange-hint-notbank = NotBank (CryptoMarket): Exchange Pro > Reports > Single Report > Transaction and Trade Activity (you can upload both together).
import-exchange-hint-feather = Export from Feather Wallet: History > Export CSV
import-exchange-hint-monero-gui = Export from Monero GUI: Wallet > History > Export CSV
settings-import-exchange-help = How to export from each exchange or wallet
settings-import-wallet-missing = Wallet "{$name}" doesn't exist yet. Create it?
settings-import-create-wallet-preview = Create wallet & preview

# ==================== Session Lock Warning ====================
session-warning-title = Vault about to lock
session-warning-body = Locking in {$seconds}s due to inactivity.
session-warning-stay = Stay unlocked
session-warning-lock-now = Lock now
session-locked = Vault locked

# ==================== Master Password ====================
settings-change-password = Master Password
settings-change-password-desc = Re-encrypts the whole vault with a new password
settings-change-password-btn = Change
settings-password-current = Current password
settings-password-new = New password
settings-password-confirm = Confirm new password
settings-password-mismatch = The new passwords do not match
settings-password-changing = Re-encrypting…
settings-password-changed = Master password changed
settings-password-rollback-at = Rollback copy, still using the old password:
settings-password-backup-warning = A backup is saved first and is required. That backup keeps the OLD password: restoring it later needs the password you are replacing now.

# interface language. Categories the user creates are shown verbatim instead.
category-food = Food
category-transport = Transport
category-utilities = Utilities
category-entertainment = Entertainment
category-health = Health
category-shopping = Shopping
category-education = Education
category-other = Other
category-salary = Salary
category-freelance = Freelance
category-investment = Investment
category-gift = Gift
category-transfer = Transfer

# ==================== Recurring Entries ====================
finances-recurring = Recurring Entries
finances-recurring-desc = Created automatically on their date. Opening the app after a while fills in everything it owes.
finances-recurring-new = New
finances-recurring-frequency = Frequency
finances-recurring-weekly = Weekly
finances-recurring-monthly = Monthly
finances-recurring-yearly = Yearly
finances-recurring-first = First occurrence
finances-recurring-next = Next
finances-recurring-paused = Paused
finances-recurring-pause = Pause
finances-recurring-resume = Resume
finances-recurring-added = Recurring entry saved
finances-recurring-deleted = Recurring entry deleted
finances-recurring-delete-confirm = Delete this recurring entry? Transactions it already created are kept.
finances-recurring-applied = {$count} recurring transactions added

# ==================== Monthly Budgets ====================
finances-budgets = Monthly Budgets
finances-budgets-desc = A spending limit per category. Progress covers the current month and resets on the 1st.
finances-budget-new = New
finances-budget-saved = Budget saved
finances-budget-left = left
finances-budget-over = Over by
finances-no-budgets = No budgets yet.

# ==================== Credits ====================
finances-credits = Credits
finances-credits-desc = Debts you pay off over a fixed number of dated payments. Marking one as paid writes the expense into the account it comes out of.
finances-credit-new = New
finances-credit-name = What did you buy?
finances-credit-installment = Amount per installment
finances-credit-count = How many
finances-credit-first-due = First one due on
finances-credit-cash-price = Price if you paid it all at once (optional)
finances-credit-total = Total
finances-credit-extra = You pay {$amount} more than the thing costs
finances-credit-added = Credit saved
finances-credit-deleted = Credit deleted
finances-credit-delete-confirm = Delete this credit? Payments already made stay in your ledger.
finances-no-credits = No credits yet.
finances-credit-installments = installments
finances-credit-left = left
finances-credit-next = Next
finances-credit-interest = Interest
finances-credit-done = Finished
finances-credit-overdue = Overdue: {$count}
finances-credit-ahead = Ahead of schedule
finances-credit-on-track = Up to date
finances-credit-pay = Pay {$amount}
finances-credit-pay-short = Pay
finances-credit-undo = Undo
finances-credit-paid = Installment paid
finances-credit-undone = Payment undone
finances-credit-show-schedule = Schedule
finances-credit-hide-schedule = Hide schedule
finances-credit-inst-paid = Paid
finances-credit-inst-overdue = Overdue
finances-credit-inst-pending = Pending

finances-credit-kind-installments = They told me the payment
finances-credit-kind-loan = They told me the rate
finances-credit-down-payment = Down payment
finances-credit-down-payment-optional = Paid up front (optional)
finances-credit-down-payment-date = Handed over on
finances-credit-principal = Amount financed
finances-credit-rate = Interest rate (%)
finances-credit-rate-period = Quoted as
finances-credit-rate-monthly = Monthly
finances-credit-rate-annual = Annual
finances-credit-rate-monthly-short = monthly
finances-credit-suggested = Calculated from the rate. If your contract says something else, type that instead.
finances-credit-pay-next = Pay next
finances-credit-name-label = Name
finances-credit-name-placeholder = e.g. Laptop, car loan
finances-credit-paid-from = Paid from
finances-credit-catch-up = Catch up ({$count})
finances-credit-catch-up-confirm = Record the {$count} overdue installments as paid on their due dates?
finances-credit-caught-up = {$count} installments recorded
finances-credit-charge-delete-confirm = Delete this charge?
finances-credit-pay-title = Record a payment
finances-credit-was-due = Was due on {$date}
finances-credit-due-today = Due today
finances-credit-paying-ahead = Due on {$date}: paying ahead
finances-credit-pay-date = Paid on
finances-credit-pay-today = Today
finances-credit-pay-on-due = On its due date ({$date})
finances-credit-pay-confirm = Record payment
finances-credit-edit = Edit
finances-credit-edit-title = Correct this installment
finances-credit-edit-desc = For a plan whose payments are not all equal: a larger final one, a skipped month, a figure that came out different.
finances-credit-updated = Installment updated
finances-credit-due-date = Due on
finances-credit-charge = Charge
finances-credit-charges = Charges
finances-credit-add-charge = Add charge
finances-credit-charge-title = Record a charge
finances-credit-charge-desc = A late fee or interest the lender added. Enter what they actually charged you: the rules and figures behind it differ by country and by lender, so this app does not guess at them.
finances-credit-charge-amount = Amount charged
finances-credit-charge-note = What was it for?
finances-credit-charge-added = Charge recorded
finances-credit-breakdown = Breakdown
finances-credit-col-payment = Payment
finances-credit-col-interest = Interest
finances-credit-col-principal = Principal
finances-credit-col-balance = Still owed
finances-save = Save
# ==================== Activity Sorting ====================
finances-sort = Sort by
finances-sort-date-desc = Newest first
finances-sort-date-asc = Oldest first
finances-sort-amount-desc = Largest amount
finances-sort-amount-asc = Smallest amount

# ==================== Entry Form ====================
finances-date-today = Today
finances-date-yesterday = Yesterday

# ==================== Bulk Actions ====================
finances-select-row = Select transaction
finances-bulk-selected = {$count} selected
finances-bulk-move = Move to category
finances-bulk-deleted = {$count} transactions deleted
finances-bulk-moved = {$count} transactions moved
finances-bulk-move-undone = Categories restored
finances-bulk-restored = {$count} transactions restored
finances-bulk-restored-partial = Restored {$count} of {$total} transactions
confirm-delete-transactions = Delete {$count} transactions?

# ==================== Command Palette ====================
palette-title = Command palette
palette-placeholder = Type a command, or search your data...
palette-no-results = Nothing found
search-kind-account = Account
search-kind-category = Category
search-kind-coin = Coin
search-kind-transaction = Transaction
search-kind-wallet = Wallet

# ==================== Keyboard Shortcuts ====================
shortcuts-title = Keyboard Shortcuts
shortcuts-group-navigation = Navigation
shortcuts-group-actions = Actions
shortcuts-group-dialogs = Dialogs
shortcuts-toggle-sidebar = Collapse or expand the sidebar
shortcuts-new-entry = New entry on the current page
shortcuts-search = Jump to the search box
shortcuts-lock = Lock the vault now
shortcuts-confirm = Confirm the open form
shortcuts-close = Close without saving
shortcuts-help = Show this list
shortcuts-palette = Open the command palette

# ==================== Bank statements ====================
import-statement-unreadable = The PDF could not be read. It may be damaged.
import-statement-no-text = The PDF has no text. If it is a scanned statement, download it again from the bank's website.
import-statement-unknown-bank = The bank of this statement was not recognized. Choose it from the list.
import-statement-wrong-bank = The statement is not from the chosen bank.
import-statement-no-period = The statement period was not found.
import-statement-invalid-row = One of the rows has an invalid date, amount or description.
import-statement-invalid-transfer = A transfer's account does not exist, is the same account or uses another currency.
import-statement-account-missing = The chosen account no longer exists.
import-statement-account-not-clp = Statements can only be imported into peso (CLP) accounts.
import-statement-format-banco_chile_account = Banco de Chile · account
import-statement-format-banco_chile_credit = Banco de Chile · credit card
import-statement-format-banco_estado_account = BancoEstado · account
import-statement-format-santander_account = Santander · account
import-statement-format-santander_credit = Santander · credit card
import-statement-format-copec_pay = Copec Pay
import-statement-format-mercado_pago = Mercado Pago
import-statement-warning-totals = The movements do not match the statement summary: charges { $parsed_out } of { $declared_out }, credits { $parsed_in } of { $declared_in }. A row may be missing; check the problems below.
import-statement-warning-section = Section { $section } of the statement adds up to { $parsed }, but the bank declares { $declared }.
import-statement-warning-unreadable = The statement summary could not be read, so it was not checked that every row is here.
import-statement-issue-amount = It has no readable amount.
import-statement-issue-ambiguous = It has more than one amount and the movement cannot be told apart.
import-statement-issue-sign = It is not clear whether it is a charge or a credit.
import-statement-issue-description = It has no description.
import-statement-issue-date = The date does not fit the statement period.
import-statement-issue-unreadable = The row's format is not recognized.
finances-import-statement = Import statement
statement-title = Import statement
statement-account = Account
statement-file = PDF file
statement-drop = Drop the statement here or click to choose it
statement-bank = Bank
statement-bank-auto = Detect automatically
statement-password = PDF password
statement-password-hint = Many banks use your RUT, without dots or dash. It is not saved.
statement-wrong-password = The password is not correct.
statement-read = Read statement
statement-reading = Reading…
statement-no-clp-accounts = You need a peso (CLP) account to import statements.
statement-count = {$count} movements
statement-credit-note = Card statement: this month's purchases, installments and fees are imported, not the payments to the card.
statement-duplicates = {$count} were already in the account and start unchecked.
statement-problems = {$count} rows could not be read
statement-include = Import this row
statement-duplicate = Already in the account
statement-installment = Installment {$n}
statement-learned = Category learned from earlier movements
statement-learned-short = Learned
statement-transfer-group = Transfer with another account
statement-sign-guessed = The direction was read from the description. Check it.
statement-flip = Flip direction
statement-back = Back
statement-import = Import {$count}
statement-enter-hint = Enter confirms the row and moves to the next; on the last row it imports.
statement-imported = {$count} movements imported
crypto-import-history = Import history
crypto-import-lead = Download the history from the exchange or wallet and choose the file here. Importing the same history again does not duplicate anything.
crypto-wallet-last-movement = Last movement: {$date}
import-exchange-hint-monero-view-only = Monero without the spend key: in Feather, Wallet > View-Only creates a wallet from your address and private view key. Import its key images (needs your own node or a trusted one) so outgoing payments count, then export the History CSV.
crypto-tax-open-movement = Open movement
crypto-tax-warning-missing_price = The coin's price on the movement's date is missing.
crypto-tax-warning-fee_missing_price = The price of the coin the fee was paid in is missing.
crypto-tax-warning-swap_missing_price = The price of one of the swapped coins is missing.
crypto-tax-warning-income_missing_price = The price of the coin received as income is missing.
crypto-tax-warning-missing_price_non_usd_quote = The price is quoted in a currency other than the dollar and that date's exchange rate is missing.
crypto-tax-warning-swap_missing_price_non_usd_quote = The swap is quoted in a currency other than the dollar and its exchange rate is missing.
crypto-tax-warning-income_missing_price_non_usd_quote = The income is quoted in a currency other than the dollar and its exchange rate is missing.
crypto-tax-warning-ipc_missing = A month's IPC is missing, so the cost could not be adjusted.
crypto-tax-warning-invalid_date = The movement has an invalid date.
crypto-tax-warning-invalid_type = The movement has a type the calculation does not recognize.
crypto-tax-warning-no_lots = A coin was sold or sent with no earlier purchases recorded. The wallet or exchange it came from is missing.
crypto-tax-warning-insufficient_lots = More was sold than was bought. Part of the history or an incoming transfer is missing.
crypto-tax-warning-swap_unpaired = One side of the swap has no counterpart.
crypto-tax-warning-swap_inferred = The swap was built by pairing two movements; check they are the right ones.
finances-quick-placeholder = Quick add: 5000 lunch, +250000 salary
finances-quick-label = Quick add
finances-quick-add = Add
statement-mirror = Matches {$account}
statement-mirror-hint = This movement is already in the other account; it becomes the transfer instead of being added twice.
import-exchange-drop = Drop the exchange or wallet CSV here, or click to choose it

crypto-batch-select = Choose or drop history files
crypto-batch-overlap = Previews are per file. Overlaps are checked again as each file is imported.
crypto-batch-file-large = File exceeds the import size limit.
crypto-batch-new-wallet = Create a destination wallet
crypto-batch-create = Create
crypto-batch-remove = Remove
crypto-batch-map = Review columns
crypto-batch-partial = Import valid rows and skip these errors
crypto-batch-retry = Retry preview
crypto-batch-apply = Import reviewed files
crypto-batch-set-opening = Use as opening balance
crypto-batch-last-import = Last import: {$date}
crypto-batch-opening-negative = The recorded balance exceeds the file. An opening balance cannot remove coins; review the import.
crypto-batch-opening-exists = This wallet already has an opening balance for that asset.
crypto-batch-opening-created = Opening balance created
crypto-batch-balances = Compare balances
crypto-batch-expected = Wallet balance
crypto-batch-matches = Matches
crypto-batch-difference = Difference
crypto-batch-no-balances = No holdings recorded for this wallet.

mapping-assistant = Suggest columns with an AI assistant
mapping-prompt = Copy this prompt. It contains generic column labels and invented examples.
mapping-response = Paste the JSON suggestion here
mapping-apply = Apply suggestion to fields
mapping-invalid = Enter a JSON mapping with one distinct column number per field, or null for an unknown field.
mapping-remember = Remember these columns in this vault for CSV files with the same headers
mapping-direction = Without a type column, positive quantities are deposits and negative quantities are withdrawals.
mapping-unit-price = Confirm that the price column is USD per unit.
mapping-preview = Preview mapped transactions
mapping-preview-count = To import: {$added}. Skipped: {$skipped}. Row errors: {$errors}.

kraken-sync-result = { $count } imported, { $duplicates } duplicates
kraken-wallet-missing = Wallet unavailable
kraken-synced-through = Updated through
kraken-sync-now = Update ledger
kraken-disconnect = Disconnect
kraken-key-help = Create a dedicated Kraken API key with only Query ledger entries enabled. Credentials are stored in your encrypted vault.
kraken-wallet = Destination wallet
kraken-select-wallet = Select a wallet
kraken-sync-on-unlock = Update when I unlock this vault
kraken-connect = Save connection
kraken-working = Working…

crypto-sources-title = History sources
crypto-folders-title = CSV export folders
crypto-folders-help = Choose a dedicated folder for one wallet and format. New CSV exports are imported locally after unlock.
crypto-folders-remove = Disconnect
crypto-folders-wallet = Wallet
crypto-folders-format = CSV format
crypto-folders-add = Choose folder
crypto-folders-scan = Import new files
crypto-folders-count = Imported movements
crypto-folders-review = Review these files in Import history
crypto-folders-issues = Some exports need review in Crypto → History sources
crypto-folders-failed = Could not check export folders
crypto-kraken-retry = Review Kraken in History sources
crypto-monero-guide = Read account 0 of an authenticated local monero-wallet-rpc at 127.0.0.1:18083. Requires curl. Includes transfers with at least 10 confirmations.
crypto-monero-address = Primary wallet address
crypto-monero-user = RPC username
crypto-monero-pass = RPC password
crypto-monero-read = Preview movements
crypto-monero-new = New movements
crypto-monero-import = Import
crypto-transfer-review = Review transfers between my wallets
crypto-transfer-match-note = Suggestions have equal amounts in the same asset within three days. Confirm only transfers you recognize.
crypto-transfer-ids = Movement identifiers
crypto-transfer-link = Confirm own transfer
crypto-transfer-unlink = Unlink movements
crypto-transfer-no-matches = No matching movements found.
crypto-transfer-refresh = Refresh
crypto-transfer-more = Showing the first 200 suggestions. Confirm matches to see more.
crypto-history-deposit = Deposit
crypto-history-withdrawal = Withdrawal
history-added = Added
history-to-add = To add
ticker-up = Move up
ticker-down = Move down
login-restore-pick = Choose the vault backup
login-restore-filter = Sanctum backup
icon-default = Default icon
password-weak-common = It is one of the most used passwords, among the first anyone would try.
password-weak-predictable = It is an easy pattern to guess: a repetition, a sequence or a keyboard row.
password-weak-app-name = It contains the app's name, one of the first things anyone would try.
password-weak-short = It is shorter than 15 characters. A phrase of several words is safer and easier to remember.
settings-password-weak-hint = Press again to use it anyway.
crypto-tx-opening = Opening balance
crypto-opening-cost = Total acquisition cost (USD, optional)
crypto-opening-help = Enter what you held at the end of this date, before your recorded movements. Leave the cost blank if unknown. Tax reporting requires the original acquisitions.
crypto-opening-overlap = An opening balance already exists or this wallet has movements for the asset on or before that date. Review the history first.
crypto-opening-invalid = An opening balance takes only an amount and, optionally, its total cost. Remove the price, the fees or the linked transfer.
crypto-opening-predates = This movement is on or before the wallet's opening balance for that asset. Move the opening balance to an earlier date, or remove it and import the full history first.
crypto-opening-pending = Pending
crypto-opening-tax-pending = This period includes an opening balance. Its date does not establish when you acquired the coins. Replace it with the original acquisitions to calculate the tax report.
