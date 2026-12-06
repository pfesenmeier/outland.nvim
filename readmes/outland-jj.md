# outland.jj

### jj hunks picker, mini.diff source and :Jj command

See more details in [Features](#features) and [Documentation](../doc/outland-jj.txt).

---

⦿ This is a part of [outland](../README.md). See its page for installation,
dependencies and common design principles.

---

## Features

- `pick_hunks()` - a [mini.pick](https://github.com/nvim-mini/mini.pick)
  picker of the hunks of `jj diff -r <revset>`, with a diff preview.
  Registered as `MiniPick.registry.jj_hunks`.
- `gen_diff_source()` - a [mini.diff](https://github.com/nvim-mini/mini.diff)
  source whose reference is the file at a revision (`@-` by default).
  Applying hunks squashes them into that revision. The reference updates on
  every jj operation.
- `:Jj` - runs jj without blocking, modeled on mini.git's `:Git`.
  Informational output (`log`, `diff`, `show`, `status`, ...) goes to a
  scratch split; everything else is a notification. Commands that open an
  editor (`describe`, `commit`) edit in a split; diff editors (`split`,
  `diffedit`, `resolve`) run in a terminal. Completion comes from jj itself.

jj has no index, so `@` (the working copy commit) stands in for git's
unstaged changes and `@-` for staged ones. The picker and the source fall back
to their git equivalent outside a jj workspace.

## Setup

```lua
require('outland.jj').setup()

require('mini.diff').setup({
  source = {
    require('outland.jj').gen_diff_source(),
    require('mini.diff').gen_source.git(),
  },
})
```

Needs `jj` and [mini.pick](https://github.com/nvim-mini/mini.pick);
[mini.extra](https://github.com/nvim-mini/mini.extra) for the picker's git
fallback and [mini.diff](https://github.com/nvim-mini/mini.diff) for the source.
