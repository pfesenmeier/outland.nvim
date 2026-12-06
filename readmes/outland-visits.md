# outland.visits

### Bulk label removal for mini.visits

See more details in [Features](#features) and [Documentation](../doc/outland-visits.txt).

---

⦿ This is a part of [outland](../README.md). See its page for installation,
dependencies and common design principles.

---

## Features

[mini.visits](https://github.com/nvim-mini/mini.visits) decays and prunes
ordinary visits but keeps labeled ones, so a label set only ever grows, and
it removes a label from one path at a time. `clear_label()` asks for a label,
with completion, and removes it from every path of this project, or of every
project. The index is written at once, so another running Neovim does not
write the label back on exit.

## Setup

```lua
require('outland.visits').setup()

vim.keymap.set('n', '<Leader>vx', function() OutlandVisits.clear_label('') end,
  { desc = 'Clear label (all)' })
vim.keymap.set('n', '<Leader>vX', function() OutlandVisits.clear_label() end,
  { desc = 'Clear label (cwd)' })
```

Needs [mini.visits](https://github.com/nvim-mini/mini.visits).
