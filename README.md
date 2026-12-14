# Project EMBER — GNU Emacs Workstation

A modular, keyboard-first **GNU Emacs 31.1** configuration engineered for **Project EMBER** on **Arch Linux x86_64 / Sway (Wayland)** and tuned for crisp responsiveness on an **Intel Core i3-2100 (2C/4T)**.

Rather than adopting a monolithic distribution (Doom Emacs or Spacemacs), this configuration follows the clean modular philosophy of **Purcell's `emacs.d`**, **Crafted Emacs**, and **Protesilaos Stavrou's dotfiles**: native Emacs 31.1 primitives (`use-package`, `eglot`, `which-key`, `treesit`, `project.el`, `flymake`) paired with Daniel Mendler's modern completion stack (`vertico`, `orderless`, `marginalia`, `consult`, `embark`, `corfu`, `cape`) and Neovim-familiar modal editing (`evil`, `evil-collection`, `evil-surround`, `evil-commentary`, `general.el`).

---

## Visual Identity — EMBER Palette

Matched directly to Project EMBER's Sway, Waybar, Foot, Alacritty, Wofi, and Mako configurations:

| Role | Hex | Usage |
| :--- | :--- | :--- |
| Primary Background | `#120c0a` | Main editor canvas, dashboard, fringes |
| Secondary Background | `#100b09` | Inactive modeline, code blocks, tab bar |
| Elevated Surface | `#1c120e` | `hl-line`, Corfu popup, active modeline |
| Selection / Accent BG | `#5c2e14` | Visual selection, Vertico/Corfu current item |
| Primary Foreground | `#f3e5d8` | Default warm off-white text |
| Ember Orange | `#e85d04` / `#ff7b29` | Keywords, cursor, active borders, section titles |
| Amber Highlight | `#f48c06` / `#ffb703` | Functions, constants, warnings, badges |
| Crimson Red | `#d62828` / `#ff4d4d` | Errors, `TODO` urgent markers, deletions |
| Sage Green | `#90a955` / `#a7c957` | Strings, git additions, insert cursor |
| Font | `JetBrainsMono Nerd Font 10.5` | Identical to Foot and Alacritty |

---

## Directory Architecture

```text
~/.emacs.d/
├── early-init.el              # Pre-frame UI strip, GC & file-handler startup boost, zero-flash colors
├── init.el                    # Clean module loader
├── lisp/
│   ├── ember-core.el          # Package archives, ~/.emacs.d/var/ hygiene, Wayland wl-copy/Mako bridge
│   ├── ember-ui.el            # EMBER theme, JetBrainsMono Nerd Font, doom-modeline, custom *EMBER* dashboard
│   ├── ember-evil.el          # Evil mode, evil-collection, evil-surround, evil-commentary
│   ├── ember-completion.el    # Vertico, Orderless, Marginalia, Consult, Embark, Corfu, Cape
│   ├── ember-navigation.el    # Avy, Ace-window, Helpful, Project.el, window/buffer/file helpers
│   ├── ember-development.el   # Tree-sitter (Emacs 31.1), Eglot, Flymake, Eldoc, Yasnippet, Apheleia, Compile
│   ├── ember-languages.el     # C, C++, Python, JS/TS, Lua, Bash, Go, Rust, Java, SQL, HTML, CSS, Markdown
│   ├── ember-git.el           # Magit, Diff-hl gutter, Git-timemachine
│   ├── ember-terminal.el      # Libvterm-backed Vterm, Eshell, TRAMP SSH, Man/Info
│   ├── ember-dired.el         # Dired, Dired-x, Diredfl, Nerd-icons-dired, Wdired
│   ├── ember-org.el           # Org mode, Agenda, Capture, Babel, Org-modern, DocView PDF
│   ├── ember-productivity.el  # Bookmarks, registers, on-demand sessions, proced, log tailing
│   └── ember-keybindings.el   # Built-in which-key + General.el SPC leader hierarchy & introspection
├── themes/
│   └── ember-theme.el         # Custom deftheme `ember'
├── snippets/                  # Custom Yasnippet templates (C, Python, Bash, Org + *-ts-mode parents)
├── var/                       # Runtime backups, auto-saves, history, projects, bookmarks (git-clean)
├── EMBER-KEYBINDINGS.md       # Complete operating manual & quick reference
└── EMBER-LEARNING-ROADMAP.md  # Progressive mastery guide
```

### Architectural Notes & Performance Choices
- **Emacs 31.1 Built-ins:** `use-package`, `eglot`, `which-key`, `treesit`, `project`, `flymake`, `xref`, `eldoc`, `hideshow`, `repeat-mode`, and `undo-redo` are all native to Emacs 31.1—avoiding third-party redundancy.
- **Smart Tree-Sitter Activation:** `ember/treesit-refresh-remaps` inspects `(treesit-language-available-p lang)` before adding `major-mode-remap-alist` entries. Installed grammars (`c`, `lua`, `markdown`) automatically activate `*-ts-mode`, while languages without installed grammars stay cleanly on classic modes until you run `SPC d t` (`ember/treesit-install-missing-grammars`).
- **Low-Overhead LSP:** `eglot-autoshutdown t`, `eglot-events-buffer-size 0`, and `ember/eglot-ensure-if-available` ensure Eglot only spawns servers that are actually installed in `PATH` and shuts them down when buffers close.
- **Git:** `magit` + `diff-hl` + `git-timemachine` were chosen over `forge` to avoid heavy SQLite/GitHub sync overhead on the Core i3-2100 (and `gh` CLI is already configured in `~/.gitconfig`).
- **Custom Dashboard:** Built natively in ~140 lines of Elisp (`ember-ui.el`) rather than pulling in external dashboard packages, keeping boot time ultra-fast.

---

## Installed Packages (40 ELPA / MELPA Packages)

| Package | Category | Purpose |
| :--- | :--- | :--- |
| `evil` | Modal Editing | Vim-style modal editing (`undo-redo`, `Y` to EOL, `C-u` scroll) |
| `evil-collection` | Modal Editing | Consistent Vim bindings across Magit, Dired, Help, Vterm, etc. |
| `evil-surround` | Modal Editing | Surround operators (`ys`, `cs`, `ds`, `S`) |
| `evil-commentary` | Modal Editing | Comment operators (`gcc`, `gc`) |
| `general` | Keybindings | Clean `SPC` / `M-SPC` leader key architecture |
| `vertico` | Minibuffer | Fast vertical completion UI (`vertico-directory` included) |
| `orderless` | Minibuffer | Space-separated regex/literal/flex matching |
| `marginalia` | Minibuffer | Rich annotations in completion candidates |
| `consult` | Navigation | `consult-line`, `consult-ripgrep`, `consult-buffer`, `consult-imenu` |
| `consult-eglot` | LSP Navigation | Workspace symbol search via Eglot + Consult |
| `embark` | Actions | Contextual action menu (`C-.` / `C-;`) |
| `embark-consult` | Actions | Live previews when exporting Embark/Consult collections |
| `corfu` | In-Buffer | Lightweight completion-at-point popup + `corfu-popupinfo` |
| `cape` | In-Buffer | Additional completion sources (`dabbrev`, `file`, `keyword`) |
| `avy` | Navigation | Two-keystroke jump to any visible text (`g s`, `SPC s j`) |
| `ace-window` | Windows | Single-letter window switching (`SPC w w`) |
| `helpful` | Help | Enhanced documentation buffers with source & references |
| `doom-modeline` | UI | Compact EMBER-styled mode-line with Evil & LSP status |
| `nerd-icons` | UI | JetBrainsMono Nerd Font icon rendering |
| `nerd-icons-completion` | UI | File & command icons inside Vertico/Marginalia |
| `nerd-icons-corfu` | UI | Kind icons inside Corfu popup |
| `nerd-icons-dired` | UI | File-type icons inside Dired |
| `rainbow-delimiters` | UI | Bracket depth coloring in `prog-mode` |
| `hl-todo` | UI | Highlights `TODO`, `FIXME`, `BUG`, `HACK`, `NOTE`, `PERF` |
| `yasnippet` | Development | Snippet engine (`~/.emacs.d/snippets/`) |
| `yasnippet-snippets` | Development | Community snippet library |
| `apheleia` | Formatting | Asynchronous code formatting (`SPC c f` / `SPC c F`) |
| `magit` | Git | Full Git porcelain inside Emacs (`SPC g g`) |
| `diff-hl` | Git | Live Git gutter diff indicators & hunk staging/reverting |
| `git-timemachine` | Git | Interactive commit-by-commit file history (`SPC g t`) |
| `vterm` | Terminal | Compiled C `libvterm` terminal emulator (`vterm-module.so`) |
| `diredfl` | Dired | Rich EMBER-themed font-locking in Dired |
| `org-modern` | Org | Clean modern bullets, tags, TODO badges, and agenda styling |
| `markdown-mode` | Languages | Markdown & GitHub-flavored Markdown editing |
| `rust-mode` | Languages | Fallback Rust mode when `rust` TS grammar isn't installed |
| `go-mode` | Languages | Fallback Go mode when `go` TS grammar isn't installed |
| `lua-mode` | Languages | Fallback/supplemental Lua mode |
| `yaml-mode` | Languages | YAML editing |
| `toml-mode` | Languages | TOML editing |
| `visual-fill-column` | Reading/Writing | Centered prose mode (`SPC t z`) |

---

## External System Dependencies (Arch Linux)

### Already Installed on Your System
- **Core & Search:** `emacs` (31.1), `git`, `ripgrep` (`rg`), `fd`, `fzf`, `wl-clipboard` (`wl-copy`), `emacsclient`
- **Build & Vterm:** `libvterm` (0.3.3), `cmake`, `gcc`
- **Runtimes:** `python3`, `node`, `npm`, `cargo`, `go`
- **C/C++ & Python Tools:** `clangd` (LSP), `black` (Python formatter)
- **Tree-Sitter Grammars:** `tree-sitter-c`, `tree-sitter-lua`, `tree-sitter-markdown`
- **Fonts:** `JetBrainsMono Nerd Font`

### Optional Language Servers & Formatters (Install Only What You Need)
```bash
# Python LSP & fast linter/formatter
sudo pacman -S pyright ruff

# Bash, Lua, Rust, Go, TypeScript/JS, Web, Java LSPs & formatters (Arch repos)
sudo pacman -S bash-language-server lua-language-server rust-analyzer gopls \
  typescript-language-server vscode-html-languageserver vscode-css-languageserver \
  shfmt stylua prettier

# Optional: Java & SQL
sudo pacman -S jdtls        # plus AUR/go install for sqls if needed: go install github.com/sqls-server/sqls@latest
```

To install missing Tree-sitter grammars inside Emacs after review: press `SPC d t` (`M-x ember/treesit-install-missing-grammars`).

---

## Proposed Sway Integration (Not Applied Automatically)

Your existing `~/.config/sway/config` was **not** modified. If you want a dedicated EMBER keybinding and workspace assignment for Emacs on `2: CODE`, you can append these lines to `~/.config/sway/config` (or `~/Projects/ember/dotfiles/sway/config`):

```sway
# Launch GNU Emacs (GUI) or connect fast via emacsclient
bindsym $mod+Shift+Return exec emacsclient -c -a emacs

# Assign Emacs windows to Workspace 2: CODE
assign [class="Emacs"] workspace number 2: CODE
assign [app_id="emacs"] workspace number 2: CODE
```

---

## Backup & Validation

- **Original `~/.emacs.d` backup:** `~/.emacs.d.backup-20261214-1300`
- **Manual:** [EMBER-KEYBINDINGS.md](file:///home/muturi/.emacs.d/EMBER-KEYBINDINGS.md)
- **Roadmap:** [EMBER-LEARNING-ROADMAP.md](file:///home/muturi/.emacs.d/EMBER-LEARNING-ROADMAP.md)
