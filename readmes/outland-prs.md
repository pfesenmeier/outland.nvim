# outland.prs

### Open pull requests of every project

See more details in [Features](#features) and [Documentation](../doc/outland-prs.txt).

---

⦿ This is a part of [outland](../README.md). See its page for installation,
dependencies and common design principles.

---

## Features

- A floating window listing the open pull requests of every project of
  [huey.projects](https://github.com/pfesenmeier/huey/blob/main/readmes/huey-projects.md),
  with their build and review status. Draft PRs are left out unless they
  are your own.
- GitHub through `gh`, Azure DevOps through `az`, picked from each project's
  `origin` remote.
- Every project is fetched at once and redraws as its result arrives.
  Results are kept between opens and fetched again every two minutes.
- Each line shows build (`✓` pass, `✗` fail, `∿` running) and review (`●`
  approved, `◌` pending, `!` changes requested), then number, title, author
  and branch. `⚠` marks merge conflicts; your own PRs are bold.

## Mappings

| Key | Action |
| --- | --- |
| `<CR>`, `gx` | Open the PR in the browser |
| `y` | Copy the PR URL |
| `o` | Connect to the PR's project |
| `R` | Fetch now |
| `g?` | Show mappings |
| `q`, `<Esc>` | Close |

## Setup

```lua
require('huey.projects').setup()
require('outland.prs').setup()

vim.keymap.set('n', '<Leader>er', function() OutlandPrs.open() end,
  { desc = 'Pull requests' })
```

`:OutlandPrs` toggles the window. Needs
[huey](https://github.com/pfesenmeier/huey) with `huey.projects` set up, and
`gh` or `az`.
