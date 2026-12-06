# Changelog

## Unreleased

### outland.presentation

- Moved from huey, where it was `huey.presentation`. `HueyPresentation` and
  `:HueyPresentation` are now `OutlandPresentation` and
  `:OutlandPresentation`.
- Presents one Markdown file instead of a folder: every `#` and `##`
  heading starts a slide. `open()`, `toggle()` and `:OutlandPresentation`
  take a file, and the `dir` option is now `file` (default: the current
  buffer's file).
- Front matter and the `center` option are gone: slides that start with a
  `#` heading are centered, every other slide is not.
- `get_state()` returns `{ file, slides, index }`.

### outland.buffer, outland.jj, outland.prs, outland.visits

- Moved from a personal Neovim config, where they were `config.buffer`,
  `config.jj`, `config.prs` and `config.visits`. Their globals are now
  `OutlandBuffer`, `OutlandJj`, `OutlandPrs` and `OutlandVisits`, and the
  `OutlandPrs*` highlight groups replace `HueyPrs*`.
- `outland.prs` has a `setup()`, which creates the `:OutlandPrs` command
  (was `:HueyPrs`, made in the config).
