# Purpose

This file is volatile project memory and a compact current-state handoff
cockpit, not a chronological log. It is a dated snapshot and never overrides
current repository facts, command output, tests, latest user instructions, or
`.ai4X/BEHAVIOR.md`. Target 60-90 lines; hard ceiling 120 unless active
complexity explicitly requires more.

# Snapshot

- Observed 2026-12-22 CET. PR #3 merged into remote `trunk` at
  `b2159c2249b2c7d9529e953d89b53298ed027892`; GitHub merge and trunk verified.
- User tested the feature branch locally in Ghostty, reported success, and
  explicitly approved merging. Local branch/worktree after the merge is UNKNOWN.
- Last observed local environment (2026-12-19): `lightline`, no environment
  override, Vim 9.2 (MacVim build, patches 1-1252) on macOS arm64, Node v26.15.1.
  Both ~/.vim and ~/.vimrc resolved to this repository. Current plugin health
  and profile selection were not rechecked.

# Completed Work — Markdown Preview (2026-12-22)

- PR #3 adds optional Glow preview through a shared autoload helper and
  buffer-local `<leader>mp`; unsaved text is streamed via `:write !`.
- No profile, plugin declaration, or existing Markdown folding changes.
  The MacVim GUI is deliberately outside the preview scope.
- Four isolated Vim Tiny PTY tests with a stub viewer verified named/unnamed
  and read-only buffers plus nonzero shell exit: exact current text,
  interactive terminal input, original file unchanged, modified flag retained.
- Real terminal Vim/Glow/Ghostty operation accepted by the user. Individual
  checklist items, other profiles, GUI guard, and fresh plugin health were
  not separately attested. Do not treat them as independently verified.
- README and CONTEXT describe the merged implementation and optional dependency.

# Completed Work (2026-12-19)

- Ran `:PlugUpdate --sync` for all 11 installed plugins and reviewed
  `:PlugDiff`. Three advanced and eight were already current.
- coc.nvim on release advanced from `5950d87e3` to `6330c53bd`.
- fzf advanced from `26ff936d` to `9438a918`. Its install hook upgraded the
  bundled executable from 0.74.5 to 0.76.0 (`96b2a980`).
- fzf.vim advanced from `023de3c` to `fe5f1fd`.
- User also approved updating the separately managed coc-json extension.
  `:CocUpdateSync` upgraded it from 1.9.17 to 1.9.19. coc-highlight remained
  current at 2.0.5. Both versions matched npm's latest tags at verification.

# Verification (2026-12-19)

- All 11 checkouts were clean and matched their fetched upstream revisions.
  Installed directories matched the active profile's declarations exactly.
- `./bin/sync-plugins lightline` reported `Finished. 0 error(s).` before and
  after `Already clean.` CoC build and fzf executable checks passed.
- Vim resolved the bundled fzf executable. Noninteractive filtering passed.
- Terminal Vim initialized CoC at VimEnter with isolated copies of the user's
  extensions. RPC reported both activated. Formatting a JSON buffer succeeded
  before and after the coc-json update.
- Full Vim startup for lightline and a process-only crafted override passed.
  Script loading, shared commands, 12 theme toggles per profile, statuslines,
  fold highlights, terminal colors, Markdown folds with YAML frontmatter,
  and NERDTree visibility checks passed. Startup followed macOS dark mode.
- Isolated checks of the vimrc through profile configuration verified the
  legacy fallback, exact plugin declarations, NERDTree policy and dark/light
  theme data for all five profiles.

# Recovery And Limits

- At the user's request, removed the verified recovery directory containing
  the vim-plug snapshot, previous fzf executable, coc-json and extension
  manifest. Confirmed its absence. Swap and undo directories remain intact.
- Installed plugins and CoC extensions are local. This commit records their
  verified versions and does not pin them for a fresh installation.
- Full legacy, everforest and zenbones runtime checks remain UNVERIFIED.
  Their extra plugins are absent. No persistent profile switch was made.
- HLS wrapper reported 2.14.0.0. Haskell project attachment, interactive
  completion and the MacVim GUI remain UNVERIFIED.

# Re-entry

- Follow BEHAVIOR's startup protocol. Check Git history and live `origin/trunk`
  for publication, then recheck local selection and plugin health.
- Markdown preview is complete and accepted; no outstanding implementation.
- If the local checkout is still on the feature branch, switch to trunk and
  fast-forward from origin after confirming the worktree is clean.
