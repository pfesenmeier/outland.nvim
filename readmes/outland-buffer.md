# outland.buffer

### Scratch buffers and swap file cleanup

See more details in [Features](#features) and [Documentation](../doc/outland-buffer.txt).

---

⦿ This is a part of [outland](../README.md). See its page for installation,
dependencies and common design principles.

---

## Features

- `new_scratch_buffer()` opens a scratch buffer in the current window.
- `new_scratch_buffer_with_ft()` does the same with a filetype you are asked
  for. Handy for scratch SQL.
- `delete_buf_swaps()` deletes the swap files of the current buffer.

## Setup

```lua
require('outland.buffer').setup()

vim.keymap.set('n', '<Leader>bs', function() OutlandBuffer.new_scratch_buffer_with_ft() end,
  { desc = 'Scratch (ft)' })
vim.keymap.set('n', '<Leader>bS', function() OutlandBuffer.new_scratch_buffer() end,
  { desc = 'Scratch' })
vim.keymap.set('n', '<Leader>bP', function() OutlandBuffer.delete_buf_swaps() end,
  { desc = 'Swap files (delete)' })
```

Needs no other module and no other plugin.
