# Changelog

## Unreleased

### outland.presentation

- Moved from huey, where it was `huey.presentation`. `HueyPresentation` and
  `:HueyPresentation` are now `OutlandPresentation` and
  `:OutlandPresentation`.

### outland.buffer, outland.jj, outland.prs, outland.visits

- Moved from a personal Neovim config, where they were `config.buffer`,
  `config.jj`, `config.prs` and `config.visits`. Their globals are now
  `OutlandBuffer`, `OutlandJj`, `OutlandPrs` and `OutlandVisits`, and the
  `OutlandPrs*` highlight groups replace `HueyPrs*`.
- `outland.prs` has a `setup()`, which creates the `:OutlandPrs` command
  (was `:HueyPrs`, made in the config).
