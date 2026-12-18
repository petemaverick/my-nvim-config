# Neovim config (NvChad)

A personal [NvChad](https://github.com/NvChad/NvChad) (v2.5) setup tuned to feel like
PyCharm / GoLand: peek popups instead of quickfix windows, call & type hierarchy,
file structure, project-wide symbol search, refactoring tools and a full git UI.

- **Leader key:** `Space`
- **Forgot a key?** Press `Space` and wait (which-key), `Space wK` for every mapping,
  or `Space ch` for the NvChad cheatsheet.
- Keys marked **†** live on `main` and arrive on the feature branch when it is merged.

---

## 1. Code navigation (floating peek, no stray windows)

Only active in buffers with an attached language server.

| Key | Action | JetBrains equivalent |
|---|---|---|
| `gd` | Go to **definition** | Ctrl+B |
| `gI` | Go to **implementation** | Ctrl+Alt+B |
| `gr` | **Find usages** | Alt+F7 |
| `gy` / `Space D` | Go to **type** definition | Ctrl+Shift+B |
| `gD` | Go to declaration | |
| `K` | Hover docs | Ctrl+Q |
| `Space cd` | Diagnostics on this line (float) | |
| `]d` / `[d` | Next / previous diagnostic | F2 |

A single result jumps straight there. Several results open a **peek popup** with a
preview pane. Inside the popup:

| Key | Action |
|---|---|
| `j` `k` / arrows | Move through results |
| `Enter` / `o` | Jump **and close** the popup |
| `Ctrl-v` / `Ctrl-x` / `Ctrl-t` | Jump in vsplit / split / new tab |
| `Tab` | Switch between list and preview (preview is editable) |
| `Ctrl-q` | Send results to the quickfix list |
| `q` / `Esc` | Close |

## 2. Hierarchy

| Key | Action |
|---|---|
| `Space ci` | **Call hierarchy**: incoming (who calls this) |
| `Space co` | **Call hierarchy**: outgoing (what this calls) |
| `Space ct` | **Type hierarchy**: supertypes ▲ and subtypes ▼ in one popup |

Call-hierarchy tree keys: `e` / `l` expand, `E` expand all, `c` / `h` collapse,
`t` toggle, `s` switch incoming ⇄ outgoing, `d` go to definition, `q` quit
(insert mode: `Ctrl-e` expand, `Ctrl-h` collapse). `Enter` jumps to the call site.

> Type hierarchy needs server support (clangd has it). On servers without it
> (e.g. pyright, gopls, rust-analyzer) `Space ct` falls back to the implementations popup.

## 3. File structure & search

| Key | Action | JetBrains equivalent |
|---|---|---|
| `Space o` | Toggle **file structure** sidebar (right) | Structure tool window |
| `Space fs` | Searchable popup of symbols in this file | Ctrl+F12 |
| `Space fS` | **Search symbols across the whole project** (live LSP query) | Ctrl+Alt+Shift+N |
| `]s` / `[s` | Next / previous symbol | |
| `Space ff` | Find files | Shift Shift |
| `Space fa` | Find all files (hidden + ignored) | |
| `Space fw` | Live grep in project | Ctrl+Shift+F |
| `Space fz` | Fuzzy find in current buffer | |
| `Space fb` | Find open buffers | |
| `Space fo` | Recent files | Ctrl+E |
| `Space ma` | Marks | |
| `Space fh` | Help tags | |

Sidebar keys: `Enter` jump, `o`/`za` toggle node, `l`/`h` open/close, `{` `}` prev/next,
`p` scroll preview, `q` close, `?` help.

> `]s` / `[s` replace Vim's spell-check navigation.

## 4. Refactoring

| Key | Action | JetBrains equivalent |
|---|---|---|
| `Space ra` / `F2` | **Rename** with live preview of every occurrence | Shift+F6 |
| `Space ca` | **Code actions** with a diff preview | Alt+Enter |
| `Space ro` | **Organize imports** | Ctrl+Alt+O |
| `Space fm` | Format buffer / selection | Ctrl+Alt+L |
| `Space rr` | **Refactor this…** menu | Ctrl+Alt+Shift+T |
| `Space re` | Extract function (+ motion, or visual selection) | Ctrl+Alt+M |
| `Space rE` | Extract function to a new file | |
| `Space rv` | Extract variable | Ctrl+Alt+V |
| `Space ri` | Inline variable | Ctrl+Alt+N |
| `Space rI` | Inline function | |
| `Space uh` | Toggle inlay hints | |

Extract/inline are operator-style: press the key, then a motion (e.g. `Space re` `ip`),
or select first in visual mode. Renaming or moving a file in the file tree updates
imports through the language server (where the server supports it).

## 5. Git

| Key | Action |
|---|---|
| `Space gg` | **Neogit** floating UI: status, stage, commit, push, pull, rebase |
| `Space gD` | Toggle **diff view** of the working tree |
| `Space gh` | History of the **current file** (visual mode: of the selection) |
| `Space gH` | History of the **whole repo** |
| `Space gl` | Branches |
| `Space gt` | Git status (picker) |
| `Space cm` | Git commits (picker) |

**Hunks** (gitsigns, in any tracked file):

| Key | Action |
|---|---|
| `]h` / `[h` | Next / previous hunk |
| `Space gp` | Preview hunk |
| `Space gs` | Stage hunk |
| `Space gu` | Undo stage hunk |
| `Space gr` | Reset hunk |
| `Space gS` / `Space gR` | Stage / reset the whole buffer |
| `Space gd` | Diff this file against index |
| `Space gb` | Blame line (full popup) |
| `Space gB` | Toggle inline blame |

**Inside Neogit:** `?` help for every key, `s` stage, `u` unstage, `S` stage all
unstaged, `x` discard, `Tab` fold/unfold, `Enter` open file, `c` commit, `P` push,
`p` pull, `b` branch, `l` log, `q` close.

**Inside Diffview** (diff view, file history, merge tool): `Tab` / `Shift-Tab` next /
previous file, `Space e` focus file panel, `Space b` toggle file panel, `g?` help,
`S` / `U` stage / unstage all, `X` restore file.
**Merge conflicts:** `]x` / `[x` next / previous conflict, `Space co` choose **ours**,
`Space ct` **theirs**, `Space cb` **base**, `Space ca` **all**, `dx` delete the conflict.
(These win over the hierarchy keys inside Diffview buffers only.)

## 6. Diagnostics

| Key | Action |
|---|---|
| `Space xx` | Toggle Trouble diagnostics panel |
| `Space ds` | Diagnostics to location list |

## 7. Files, buffers & windows

| Key | Action |
|---|---|
| `Space e` | Toggle file tree |
| `Ctrl-n` | Toggle file tree (NvChad default) |
| `Shift-l` / `Shift-h` **†** | Next / previous buffer (Tab and Shift-Tab are unbound) |
| `Space x` | Close buffer |
| `Space b` | New buffer |
| `Ctrl-h` `j` `k` `l` | Move between windows |
| `Ctrl-s` | Save |
| `Ctrl-c` | Copy whole file to clipboard |

Auto-save is on: it saves shortly after you leave insert mode or stop changing text,
and immediately when you leave the buffer or lose focus.

## 8. Editing & general

| Key | Action |
|---|---|
| `;` | Enter command mode (same as `:`) |
| `kl` (insert) | Leave insert mode |
| `Space /` | Toggle comment (line, or selection in visual mode) |
| `Esc` | Clear search highlight |
| `Space n` | Toggle line numbers |
| `Space rn` | Toggle relative numbers |
| `Ctrl-d` `Ctrl-u` `Ctrl-f` `Ctrl-b` `zt` `zz` `zb` | Smooth scrolling |
| `Space th` | Theme picker |
| `Space ch` | NvChad cheatsheet |
| `Space wK` / `Space wk` | Show all keymaps / search keymaps (which-key) |

Insert-mode cursor movement: `Ctrl-b` line start, `Ctrl-e` line end, `Ctrl-h` `j` `k` `l`
left / down / up / right.

## 9. Terminal

| Key | Action |
|---|---|
| `Space t` | Floating terminal |
| `Alt-i` | Toggle floating terminal |
| `Alt-h` / `Alt-v` | Toggle horizontal / vertical terminal |
| `Space h` / `Space v` | New horizontal / vertical terminal |
| `Space pt` | Pick a hidden terminal |
| `kl` / `lk` / `Ctrl-x` (in terminal) | Back to normal mode |

---

## Layout of this config

```
init.lua                      entry point (bootstraps lazy.nvim + NvChad)
lua/options.lua               options (incl. rounded borders on all floats)
lua/mappings.lua              global keymaps
lua/chadrc.lua                NvChad theme / UI
lua/plugins/*.lua             ONE lazy.nvim spec per plugin
lua/configs/lspconfig.lua     language servers + file-rename capability
lua/configs/lsp_keymaps.lua   per-buffer IDE keys (gd, gI, gr, rename, ...)
lua/configs/type_hierarchy.lua  supertypes/subtypes popup
```

**Opening a project:** `nvim <dir>` makes `<dir>` the working directory, so the file tree,
Telescope and terminals all start there. (`nvim <file>` leaves the cwd alone.)

**Python virtualenvs:** pyright is pointed at the project's interpreter automatically.
It looks for `.venv`, `venv` or `env` upward from the project root (so a venv at the repo
root works for sub-projects), then falls back to an activated `$VIRTUAL_ENV`, then to
`python` on `PATH`. To use a different interpreter for the current session:
`:LspPyrightSetPythonPath /path/to/venv/bin/python`. Imports still flagged after that
usually mean the package isn't installed in that venv.

Language servers (via mason): html, cssls, pyright, ts_ls, gopls, clangd, rust_analyzer.

**Why the LSP keys are in `lsp_keymaps.lua` and not `mappings.lua`:** NvChad binds
`gd`, `<leader>D` and `<leader>ra` *buffer-locally* when a server attaches, which would
shadow a global map. `lsp_keymaps.lua` registers its own `LspAttach` hook after NvChad's.

**Verify plugin installs without opening the editor:**
`nvim --headless "+Lazy! sync" +qa`

---

## About

This repo is used as a config by NvChad users: the main NvChad repo (NvChad/NvChad)
is loaded as a plugin, and modules are imported like `require "nvchad.options"`.

### Credits

1. [LazyVim starter](https://github.com/LazyVim/starter), which inspired NvChad's starter.
