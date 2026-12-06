# outland.presentation

### Present a Markdown file as slides

See more details in [Features](#features) and [Documentation](../doc/outland-presentation.txt).

---

⦿ This is a part of [outland](../README.md). See its page for installation,
dependencies and common design principles.

---

## Features

- Shows one Markdown file as slides in a floating window over the editor.
- Every level 1 or level 2 heading (`#` or `##`) starts a new slide. See
  [Slides](#slides).
- Slides that start with a `#` heading are centered; every other slide is
  shown as written, from the top left.
- Move with `l` / `<Right>` and `h` / `<Left>`, with a count to skip. Close
  with `q` / `<Esc>`.
- Toggle the window: it comes back on the slide you left.
- The file is read from disk each time a slide is shown, so edits saved while
  presenting appear the next time you move.
- Slides use the `markdown` filetype, so its highlighting and any Markdown
  renderer you have apply.

## Commands

| Command | Action |
| --- | --- |
| `:OutlandPresentation [file]` | Toggle the presentation of `file`, of `file` from the config, or of the current buffer's file |

## Slides

```markdown
# Outland

Experimental plugins

## Why

- One file per module

### Details

Still the "Why" slide.
```

This is two slides: "Outland", centered, and "Why", shown as written.

- Deeper headings (`###` and on) stay inside their slide, and headings in
  fenced code blocks are ignored.
- Text before the first heading is a slide of its own, unless it is blank.
  Blank lines at the start and end of a slide are left out.
- Centering centers each line across the window and, when it fits, the whole
  slide up and down. A fenced code block moves as one, so it stays aligned.
- Centering is virtual text: the buffer holds the slide as written. Widths are
  measured before Markdown is concealed, so a line with concealed markup sits
  a little left of center.

## Installation

Part of [outland](../README.md); install that. Needs no other module and no
other plugin.

## Setup

```lua
require('outland.presentation').setup()

vim.keymap.set('n', '<Leader>tp', function() OutlandPresentation.toggle() end,
  { desc = 'Toggle presentation' })
```

## Default config

```lua
{
  -- Markdown file to present; nil for the current buffer's file
  file = nil,

  -- Keys in the presentation window
  mappings = {
    next = { 'l', '<Right>' },
    prev = { 'h', '<Left>' },
    close = { 'q', '<Esc>' },
  },

  -- Size and border of the floating window. Sizes up to 1 are a fraction of
  -- the editor; a nil border uses 'winborder', else 'single'.
  window = {
    width = 0.8,
    height = 0.8,
    border = nil,
  },
}
```

## Similar plugins

- [presenting.nvim](https://github.com/sotte/presenting.nvim)
- [present.nvim](https://github.com/tjdevries/present.nvim)
