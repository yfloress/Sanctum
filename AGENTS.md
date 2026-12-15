# Repository Guidelines

## Approach
- Be concise in output but thorough in reasoning.
- No sycophantic openers or closing fluff.
- This repository is public. Code comments, docs, config and commit messages must never
  leak the private chat: no session context or back-and-forth reasoning, and no inferred
  personal data (location, timezone, routine). Write them for a stranger reading the repo.
- User instructions always override this file.

## Search Tooling
- **NEVER use `grep`.** Always use `ripgrep` (`rg`) via the Grep tool or direct shell invocation.
  Ripgrep respects `.gitignore`, is orders of magnitude faster, and produces cleaner output.
- Use `rg --type rust` / `rg --type svelte` / `rg -g '*.ts'` to scope by language.
- For file discovery, prefer `rg --files | rg <pattern>` or the Glob tool over `find`.

## Memory & Progress Tracking (engram MCP)
> **This entire section only applies when the `engram` MCP server is active in the current session.**
> If the `mcp__engram__*` tools are not available, ignore everything in this section — do not attempt to invoke them, do not fabricate memories, do not mention them to the user.

The `engram` MCP server is the **authoritative knowledge store** for this project. It provides
persistent memory that survives across sessions *and* context compactions. Use it proactively to
persist context — not just ad-hoc conversation memory.

Memories are stored as **observations**, not files. Each observation has a `title`, a `type`, and a
`content` body, and is automatically scoped to a **project** that engram detects from the git remote
(this repo resolves to project `sanctum`). There is no directory layout to maintain — you search and
recall by query.

**When to save** (`mem_save`) — proactively, immediately after any of these:
- An architectural or cross-cutting decision future sessions must respect.
- A non-obvious bug: what was wrong, the root cause, and the fix.
- A new pattern, convention, or configuration/environment change.
- A discovery or gotcha that would save a future session time.
- Finishing an audit, migration step, or feature — what was done and what remains.

**When to read** (`mem_context` / `mem_search`):
- At session start or after a compaction: `mem_context` to reload what was happening.
- At the start of a non-trivial task: `mem_search` for prior context on the area you're touching.
- Before architectural decisions: `mem_search` for prior decisions so you don't contradict them.
- When the user references something from a past session ("the thing we did with X").

**Content conventions** for `mem_save`:
- Keep `title` short and searchable (e.g. `Settings audit`, `Kraken refid pairing`, `Fixed N+1 in tax engine`).
- Pick a `type`: `decision`, `architecture`, `bugfix`, `pattern`, `config`, `discovery`, or `learning`.
- Structure `content` with the `**What**` / `**Why**` / `**Where**` / `**Learned**` fields (omit `Learned` if there's nothing notable).
- For knowledge that evolves over time, pass a stable `topic_key` (e.g. `architecture/tax-engine`) so the entry is upserted instead of duplicated.

## Project Intent & Mindset
Sanctum is a personal finance/crypto app focused on **security and privacy first**.
Default to safer behavior: minimize data exposure, avoid unnecessary network calls, and
preserve user trust. When in doubt, prioritize privacy and data integrity over convenience.

## Project Structure and Module Organization
This repo uses a **feature-sliced** layout with strict layer separation:
`UI → IPC (Tauri commands) → Controller → Features (service/repository) → DB`.

## Workflow Rules (Important)
- Controllers coordinate only; business logic must live in `features/*/service.rs` or `services/*`.
- Validation: shared rules in `src/core/validation.rs`, domain wrappers in `features/*/validation.rs`.
- Use `nix develop -c ...` for Rust commands (build/test).
- Never run cargo run or cargo build.
- Tax rule: for Chile jurisdiction, tax reports, tax history exports, and displayed tax totals must always use CLP.
- Do NOT use npm, only pnpm. Its settings live in `pnpm-workspace.yaml` (`ignoreScripts`,
  `minimumReleaseAge`); since pnpm 11 `.npmrc` is read for auth and registry only, so anything
  else placed there is silently ignored.
- Never use emojis — use SVG icons from `ui/assets/icons/` instead.
### IPC rules
- IPC types go in `src/ui/dto/` — one file per domain, `#[derive(Serialize, Deserialize)]`.
- Tauri commands go in `src-tauri/src/commands/` — `#[tauri::command]` functions.
- DTOs must map 1:1 with what the frontend needs — never expose internal models directly.
- Tauri invoke parameter names must exactly match Rust function parameter names (snake_case).
- No external CDN or runtime network resources in the frontend.

## AGPL Header
Every source file (including tests) must start with this exact header:
```rust
// Sanctum — a privacy-first personal finance and crypto vault.
// Copyright (C) 2026  yfloress
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/agpl-3.0.html>.
//
```

## Definition of Done
All generated code must pass the following without exception before being considered complete:
- `nix develop -c cargo fmt` (formatting applied)
- `nix develop -c cargo clippy -- -D warnings` (zero warnings)
- `nix develop -c cargo test` (all tests pass)
- `nix develop -c cargo machete` (no new unused dependencies)
- `nix develop -c cargo deny --workspace check` (no advisories, licence or source violations; `--workspace` goes before `check`)

Do not mark a task as done if any of these fail. If clippy or tests
fail, fix them before continuing. Do not silence warnings with `#[allow]`
without explicitly justifying it.

## Commit Guidelines
- Do not create commits unless the user explicitly asks for a commit.
- Git-flow style: `feat:`, `fix:`, `docs:`, `chore:`, etc.
  Example: `feat(crypto): add tax report export`.

## Security Notes
- **Database at rest**: SQLCipher encrypts the SQLite database. The vault password derives the encryption key — never log it, never store it.
- **Secrets in memory**: use `secrecy::SecretString` / `Zeroize` for sensitive values (passwords, keys). Zero memory after use.
- **No sensitive data in logs**: financial details, passwords, keys, and PII must never reach log output. Review `security_log.rs` usage.
- **Supply chain**: `cargo deny --workspace check` for Rust advisories and licences, `ignoreScripts` plus a
  `minimumReleaseAge` quarantine for JS deps. The quarantine also covers transitive packages,
  which Dependabot's own cooldown does not.
- **Tauri CSP**: keep `tauri.conf.json` CSP restrictive. No inline scripts, no external CDNs.
- **Local-first**: all data stays on device. No network calls unless user-initiated (e.g., price fetch).
- **Input validation**: use `core/validation.rs` for shared rules, domain validators in `features/*/validation.rs`. Never trust raw input.
- **No secrets in git**: API keys, tokens, passwords → env vars or config files outside the repo. Semgrep/secrets rules in CI.
