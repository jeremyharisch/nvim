# Neovim Config Cheatsheet

> `<leader>` key is `\` by default (unless changed in your config)

---

## NeoTree (File Explorer)

| Key | Action |
|-----|--------|
| `Ctrl-n` | Open NeoTree / reveal current file |
| `q` | Close NeoTree (while focused in it) |
| `a` | Create new file or directory |
| `d` | Delete file/directory |
| `r` | Rename file/directory |
| `?` | Show all available NeoTree keys |

---

## LSP / Code Navigation

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Show all references |
| `K` | Hover documentation |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code actions (fix imports, refactors, etc.) |
| `[d` / `]d` | Jump to previous / next diagnostic error |
| `Ctrl-o` | Jump back (after gd/gi/etc.) |
| `Ctrl-i` | Jump forward |

> **Treesitter context**: current function/class is pinned at top of screen while scrolling — no keybinding needed, always on.

---

## Auto-completion (nvim-cmp)

| Key | Action |
|-----|--------|
| `Ctrl-Space` | Manually trigger completion |
| `Enter` | Accept selected suggestion |
| `Ctrl-e` | Close completion menu |
| `Ctrl-b` / `Ctrl-f` | Scroll docs in popup |

---

## GitHub Copilot

Suggestions appear inline as you type (ghost text).

| Key | Action |
|-----|--------|
| `Tab` | Accept suggestion |
| `Ctrl-]` | Dismiss suggestion |
| `Alt-]` | Next suggestion |
| `Alt-[` | Previous suggestion |
| `Alt-\` | Request suggestion manually |

---

## Telescope (Fuzzy Finder)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search text across project) |
| `<leader>fb` | Switch between open buffers |
| `<leader>fh` | Search Neovim help docs |

---

## Harpoon (File Bookmarks)

Pin up to 4 files you're actively working on and jump between them instantly.

| Key | Action |
|-----|--------|
| `Ctrl-9` | Pin current file to harpoon list |
| `Ctrl-0` | Open harpoon menu |
| `Ctrl-1/2/3/4` | Jump to pinned file 1/2/3/4 |
| `Ctrl-8` | Clear harpoon list |

**Inside the harpoon menu:** it's a normal buffer — use `j`/`k` to navigate, `Enter` to open, `dd` to remove an entry, reorder by moving lines. Closes and saves automatically.

---

## Trouble (Diagnostics Panel)

| Key | Action |
|-----|--------|
| `<leader>xx` | Toggle project-wide diagnostics |
| `<leader>xX` | Toggle diagnostics for current file only |
| `<leader>cs` | Symbols panel |
| `<leader>cl` | LSP references/definitions panel |
| `<leader>xL` | Location list |
| `<leader>xQ` | Quickfix list |

---

## Git — Fugitive

| Key / Command | Action |
|-----|--------|
| `<leader>gs` | Open Git status window |
| `g?` | Show all keys (inside status window) |
| `s` | Stage file (inside status window) |
| `u` | Unstage file (inside status window) |
| `cc` | Commit (inside status window) |
| `ca` | Amend last commit (inside status window) |
| `dd` | Diff file (inside status window) |
| `:Git push` / `:Git pull` | Push / pull |
| `:Git blame` | Blame current file |
| `:Gdiffsplit` | Diff staged vs working tree |
| `:Git <cmd>` | Run any git command, e.g. `:Git log` |

---

## Git — Diffview

| Key | Action |
|-----|--------|
| `<leader>dv` | Open diff of current uncommitted changes |
| `<leader>gh` | File history for current file |
| `<leader>gH` | Full branch history |
| `<leader>gc` | Close diffview |

**Inside diffview:**

| Key | Action |
|-----|--------|
| `Tab` / `Shift-Tab` | Next / previous file |
| `j` / `k` | Navigate file list |
| `Enter` | Open selected file |
| `[x` / `]x` | Previous / next merge conflict |
| `g?` | Show all keys |

---

## Undotree

| Key | Action |
|-----|--------|
| `<leader>u` | Toggle undo history tree |
