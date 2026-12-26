# Neovim Keybindings Reference

## Szybki powrót do pracy

Otwórz ściągę przez `Spacja ?` lub `:Sciaga`. Wyszukuj przez `/`, przechodź między wynikami przez `n` i `N`, zamknij przez `q` lub `Esc`.

W katalogu projektu wpisz `nvim .`. Klawisz `Esc` wraca do trybu normalnego.
Skróty ze spacją wciskaj kolejno, np. spacja, potem r, potem f.

| Co chcesz zrobić | Skrót |
|---|---|
| Znaleźć plik lub tekst w projekcie | `Spacja rf` lub `Spacja ra` |
| Pokazać lub schować drzewo plików | `Spacja e` |
| Zacząć pisać, wrócić do trybu normalnego | `i`, potem `Esc` |
| Zapisać wszystko, zamknąć okno | `Spacja s`, potem `:q` i Enter |
| Cofnąć zmianę, ponowić | `u`, `Ctrl+r` |
| Przejść do definicji, zobaczyć użycia | `gd`, `gr` |
| Wyświetlić dokumentację lub błąd | `K` lub `Spacja k` |
| Zmienić nazwę symbolu przez LSP | `Spacja rn` |
| Sformatować plik | `Spacja f` |
| Otworzyć Git lub porównać zmiany | `Spacja gg` lub `Spacja gv` |
| Przypiąć plik, pokazać przypięte | `Spacja a`, `Ctrl+e` |

Harpoon przejmuje m.in. `Ctrl+o` i `Ctrl+i`. Do powrotu po skoku możesz użyć dwóch znaków grawisu (klawisz pod Esc na klawiaturze US).


## Leader Key

- Leader is set to `<Space>`

## File Management

### Neo-tree (File Explorer)

- `<C-n>` - Open/focus Neo-tree if closed or unfocused; return to code if focused
- `<leader>e` - Toggle Neo-tree visibility (open/close)

### Telescope (Fuzzy Finder)

- `<leader>gi` - Git files
- `<leader>rf` - Find files
- `<leader>ra` - Live grep
- `<leader>rs` - Grep string with input

## Git Operations

### Neogit

- `<leader>gg` - Open Neogit interface
- `c` - Commit popup
- `P` - Push popup
- `p` - Pull popup
- `r` - Rebase popup
- `m` - Merge popup
- `R` - Reset popup
- `X` - Soft reset popup
- `D` - Diff popup
- `z` - Stash popup

### Diffview

- `<leader>gv` - Open Diffview
- `<leader>gc` - Close Diffview
- `<leader>gh` - File history

## LSP (Language Server Protocol)

### General LSP

- `K` - Hover documentation
- `<leader>k` - Show diagnostics at cursor
- `<leader>gd` - Go to definition
- `<leader>gr` - Go to references
- `<leader>ca` - Code actions
- `<leader>gf` - Format code

### Additional LSP Keybindings

- `gd` - Go to definition
- `gD` - Go to declaration
- `gi` - Go to implementation
- `gr` - References
- `<space>rn` - Rename
- `<space>f` - Format
- `<space>ca` - Code actions
- Note: `<C-k>` signature help was removed to avoid conflict with Harpoon navigation

## Harpoon (File Navigation)

- `<leader>a` - Add file to harpoon
- `<C-e>` - Toggle harpoon quick menu
- `<C-h>` - Navigate to file 1
- `<C-j>` - Navigate to file 2
- `<C-k>` - Navigate to file 3
- `<C-l>` - Navigate to file 4
- `<C-y>` - Navigate to file 5
- `<C-u>` - Navigate to file 6
- `<C-i>` - Navigate to file 7
- `<C-o>` - Navigate to file 8

## General Operations

- `<leader>s` - Save all files
- `<leader>re` - Explore (netrw)
- `<leader>rw` - Replace whole word under cursor in current file (y/n per match, q to stop)

## Completion (nvim-cmp)

- `<C-Space>` - Trigger completion
- `<C-b>` - Scroll docs up
- `<C-f>` - Scroll docs down
- `<C-e>` - Abort completion
- `<CR>` - Confirm selection

## Auto-pairs

- Automatically pairs brackets, quotes, etc.
- `<BS>` - Delete paired character
- `<CR>` - New line with proper indentation

## Treesitter

- Syntax highlighting and indentation for supported languages
- Supported languages: lua, cmake, javascript, cpp, c, java, python, rust, make, typescript, tsx, html, css, go

## File Type Specific

The following file types automatically use 2-space indentation:

- html, css, typescript, javascript, typescriptreact, javascriptreact, vue

## Tips

- Use `:help` to get help on any command
- Use `:checkhealth` to check plugin health
- Use `:Lazy` to manage plugins
- Use `:TSInstall <language>` to install additional Treesitter parsers

## Formatowanie i diagnostyka

- W trybie normalnym użyj `Spacja f` lub `Spacja gf`, żeby sformatować bieżący bufor. Zapis jest osobny (`:w`).
- `Spacja k` pokazuje komunikat pod kursorem. `]d` i `[d` przechodzą między problemami. `Spacja ca` otwiera dostępne akcje LSP.
- `:ConformInfo` pokazuje wybrany formatter, a `:checkhealth vim.lsp` serwery językowe.
- `:MasonToolsInstall` uzupełnia narzędzia. `gofmt` pochodzi z Go, a `rustfmt` i Clippy z Rustup.

| Pliki | Formatowanie | Diagnostyka |
|---|---|---|
| Python | isort, następnie Black | Ruff i Pyright |
| JS, TS, JSX, TSX, Vue | Prettier | ts_ls, Vue LS dla Vue, ESLint w projektach z konfiguracją i zainstalowanym ESLint |
| HTML, CSS, SCSS, Less | Prettier | html, cssls |
| Lua | StyLua | lua_ls |
| C, C++ | clang-format | clangd z clang-tidy, najlepiej z compile_commands.json |
| Go | gofmt | gopls ze Staticcheck |
| Rust | rustfmt | rust-analyzer i Clippy w projekcie Cargo |
| Java | Google Java Format | Checkstyle z regułami Google |
| Bash, sh | shfmt | bashls z ShellCheck |
| JSON, YAML | Prettier | jsonls, yamlls |
| Markdown | Prettier | Marksman i markdownlint-cli2 |
| SQL | sqruff fix | sqruff lint, dialekt ustaw w .sqruff |
| CMake | cmake-format | cmake-language-server i cmake-lint |
| Makefile | ręcznie, zachowaj tabulatory | checkmake |

Serwery LSP działają podczas edycji. Dodatkowe kontrole dla Javy, Markdown, SQL, Make i CMake uruchamiają się przy otwarciu i po zapisie pliku.
