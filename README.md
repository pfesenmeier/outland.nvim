# outland

Experimental Neovim plugins. They may change or go away without notice; one
that settles moves to a home of its own, as the stable ones did to
[huey](https://github.com/pfesenmeier/huey).

> [!IMPORTANT]
> Needs Neovim 0.12 or later.

## Modules

Each module is set up on its own, in the style of
[mini.nvim](https://github.com/nvim-mini/mini.nvim).

| Module | What it does | Overview | Help |
| --- | --- | --- | --- |
| outland.buffer | Scratch buffers and swap file cleanup | [README](readmes/outland-buffer.md) | [Help](doc/outland-buffer.txt) |
| outland.jj | jj hunks picker, mini.diff source and `:Jj` | [README](readmes/outland-jj.md) | [Help](doc/outland-jj.txt) |
| outland.presentation | A folder of Markdown files as slides | [README](readmes/outland-presentation.md) | [Help](doc/outland-presentation.txt) |
| outland.prs | Open pull requests of every huey project | [README](readmes/outland-prs.md) | [Help](doc/outland-prs.txt) |
| outland.visits | Bulk label removal for mini.visits | [README](readmes/outland-visits.md) | [Help](doc/outland-visits.txt) |

No module needs another. Other plugins they need:

- `outland.jj` - `jj`, mini.pick, and mini.extra and mini.diff for parts of it.
- `outland.prs` - [huey](https://github.com/pfesenmeier/huey)'s
  `huey.projects`, and `gh` or `az`.
- `outland.visits` - mini.visits.

## Installation

```lua
-- vim.pack
vim.pack.add({ 'https://github.com/pfesenmeier/outland.nvim' })

-- mini.deps
MiniDeps.add('pfesenmeier/outland.nvim')

-- lazy.nvim
{ 'pfesenmeier/outland.nvim' }
```

Then set up the modules you want:

```lua
require('outland.buffer').setup()
require('outland.presentation').setup()
```

## Principles

The same as [huey's](https://github.com/pfesenmeier/huey#principles):

- **Modules.** Each is one file under `lua/outland/`, and everything it does
  is a function you can call (`:lua OutlandPrs.open()`).
- **Setup.** `setup()` creates a global named after the module
  (`OutlandJj`, `OutlandPrs`, ...).
- **Mappings.** No global mappings; each module suggests some.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).
