# nvim

Minimal Neovim 0.12 config. Plugins are managed by the built-in `vim.pack`
(pinned in `nvim-pack-lock.json`). No AI completion.

## Layout

```
init.lua                 leader keys, plugin list (vim.pack.add), :PackUpdate / :PackClean
plugin/options.lua       editor options, diagnostics display
plugin/keymaps.lua       core keymaps and <leader>t toggles
plugin/autocmds.lua      yank highlight, cursor restore, ...
plugin/<topic>.lua       one file per plugin area (lsp, completion, format, fzf, git, mini, ...)
after/ftplugin/*.lua     per-filetype tweaks (markdown wraps lines)
```

Everything in `plugin/` is loaded automatically. To drop a feature, delete its file
(or lines) and its entry in `init.lua`, then run `:PackClean`.

## Plugins (18)

| Plugin | Does |
| --- | --- |
| kanagawa | Theme (`kanagawa-dragon`; also `-wave`, `-lotus`) |
| mini.nvim | Statusline, file explorer, `:Git`, key hints, text objects, surround, pairs, sessions, icons, TODO/color highlights |
| fzf-lua | Fuzzy finder: files, grep, buffers, LSP, git, keymaps, help |
| flash | Jump anywhere on screen with labels |
| grug-far | Project-wide search & replace with preview |
| nvim-lspconfig + mason + mason-lspconfig | Language server configs + installer |
| SchemaStore | JSON/YAML schemas (package.json, tsconfig, workflows, ...) |
| lazydev | Neovim API completion when editing this config |
| blink.cmp | Completion menu (LSP + paths) |
| conform | Format on save (oxfmt / biome / stylua, else LSP) |
| nvim-treesitter (+context, ts-autotag) | Parsers, sticky function header, auto-close tags |
| gitsigns | Git change markers, hunks, blame |
| render-markdown | Styled markdown in the buffer |
| markdown-plus | Markdown editing: list continuation, Tab nesting, renumbering, checkboxes, links, tables |

Language servers: vtsls, astro, svelte, tailwindcss, cssls, tombi (TOML), oxlint/biome, jsonls, yamlls,
lua_ls, gopls, rust_analyzer (from rustup, runs Clippy on save), pyrefly, marksman (harper_ls is set up but off; see `plugin/lsp.lua`).

## Keys

Leader is `<Space>`; local leader (filetype-specific keys) is `\`. Press any prefix and wait for a popup of what follows;
`<Space>fk` searches every keymap.

| Keys | Action |
| --- | --- |
| `<Space><Space>` / `<Space>,` / `<Space>/` | Find files / buffers / grep |
| `<Space>f…` | Find: `o` recent, `w` word, `r` resume, `d` diagnostics, `s`/`S` symbols, `k` keymaps, `h` help, `n` config files |
| `<Space>e` / `<Space>E` | File explorer at current file / project root (`=` applies edits) |
| `s` / `S` | Flash jump / select syntax node |
| `<Space>r` / `<Space>R` | Search & replace in project / this file |
| `K` | Hover: type info and docs |
| `gd` `gD` `grr` `gri` `grt` `gO` | Definition, declaration, references, implementations, type definition, symbols |
| `grn` / `gra` | Rename / code action |
| `[d` `]d` / `<Space>d` | Prev/next diagnostic (shows its full message) / full messages for this line |
| `<Space>cf` | Format |
| `<Space>g…` | Git: `s` status (`<C-s>` stage/unstage, `<C-x>` discard), `c` commit, `a` amend, `b` branches, `l`/`L` log, `h` stage hunk, `r` reset hunk, `p` preview, `k` blame line, `K` blame file, `d` diff, `P` push, `F` pull |
| `]h` `[h` / `ih` | Next/prev git hunk / hunk text object |
| `gsa` `gsd` `gsr` | Surround add / delete / replace |
| Markdown lists | `<CR>`/`o` continue a list, `<CR>` on an empty item ends it, `<Tab>`/`<S-Tab>` nest (insert mode), `\mx` toggles a checkbox (`<C-t>` in insert) |
| Markdown links | `\mk` link the URL or domain under the cursor (`astro.build` → `[astro.build](https://astro.build)`), `\ml` insert a link / link the selection, `\ma` link a URL with a custom title, `\me` edit link, `gx` open. Press `\` and wait for all markdown keys |
| `<Space>t…` | Toggles: `f` format on save, `h` inlay hints, `d` diagnostics, `w` wrap, `b` inline blame, `m` markdown rendering |
| `<Space>s…` | Sessions: `s` save, `l` load (this dir), `f` find, `d` delete |
| `<Space>bd` / `<Space>bo` | Delete buffer / other buffers |
| `<Space>q` / `<Space>l` | Toggle quickfix / location list |
| `<Space>u` | Undo tree |
| `<C-h/j/k/l>` | Move between splits |
| Insert: `<CR>` `<C-j>` `<C-k>` `<C-space>` | Accept / next / prev / open completion |

## Maintenance

- `:PackUpdate`: review plugin updates, `:w` to apply. Commit `nvim-pack-lock.json`.
- `:PackClean`: remove plugins no longer listed in `init.lua`.
- `:Mason`: language servers and formatters. `:checkhealth` for problems.

Requires: Neovim ≥ 0.12, git, `tree-sitter` CLI, a C compiler, ripgrep, fd, fzf ≥ 0.53,
a Nerd Font in the terminal.
