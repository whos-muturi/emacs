# EMBER-KEYBINDINGS — Project EMBER GNU Emacs Operating Manual

> **Verified against:** GNU Emacs 31.1 · `ember-keybindings.el` · `ember-evil.el` · `ember-completion.el` · `ember-dired.el` · `ember-ui.el`
>
> Every keybinding in this manual is implemented in `~/.emacs.d/`. If you press `SPC` and wait **0.35 seconds**, the built-in `which-key` popup will display all available follow-up keys live.

---

## THE EMBER OPERATOR'S QUICK REFERENCE

| Category | Key | Command | Where |
| :--- | :--- | :--- | :--- |
| **Leader** | `SPC` / `M-SPC` | Open EMBER Leader | Normal/Visual/Motion (`M-SPC` anywhere) |
| **Files** | `SPC f f` / `SPC .` | Find file (`find-file`) | Global |
| **Recent** | `SPC f r` | Recent files (`consult-recent-file`) | Global |
| **Save** | `SPC f s` / `:w` | Save buffer (`save-buffer`) | Global / Evil Ex |
| **Projects** | `SPC p p` | Switch project (`project-switch-project`) | Global |
| **Project File** | `SPC SPC` / `SPC p f` | Find file in project (`project-find-file`) | Global |
| **Buffers** | `SPC b b` / `SPC ,` | Switch buffer (`consult-buffer`) | Global |
| **Last Buffer** | `SPC TAB` / `SPC b l` | Toggle last two buffers | Global |
| **Kill Buffer** | `SPC b k` | Kill current buffer | Global |
| **Windows** | `SPC w v` / `SPC w s` | Split vertical / horizontal | Global |
| **Move Window** | `SPC w h/j/k/l` | Focus window left/down/up/right | Global |
| **Jump Window** | `SPC w w` | Ace-window quick jump | Global |
| **Search Buffer** | `SPC s s` | Live line search (`consult-line`) | Global |
| **Search Project** | `SPC /` / `SPC s g` | Ripgrep (`consult-ripgrep`) | Global |
| **Jump Visible** | `g s` / `SPC s j` | Avy jump to visible text | Normal / Motion |
| **Git Status** | `SPC g g` | Open Magit status (`magit-status`) | Global |
| **LSP Definition** | `g d` / `SPC c d` | Go to definition (`xref-find-definitions`) | Normal / Code |
| **LSP Hover** | `K` / `SPC c k` | Documentation buffer (`eldoc-doc-buffer`) | Prog Normal / Code |
| **Format** | `SPC c f` | Format buffer (`ember/format-buffer`) | Code |
| **Compile** | `SPC c c` | Smart compile (`ember/smart-compile`) | Code |
| **Terminal** | `SPC t t` | Toggle bottom Vterm (`ember/vterm-toggle`) | Global |
| **Dired** | `SPC f d` / `SPC o d` | Open Dired at current file (`dired-jump`) | Global |
| **Org Capture** | `SPC o c` | Capture task/note (`org-capture`) | Global |
| **Help Key** | `SPC h k` | Inspect any key (`helpful-key`) | Global |
| **Embark** | `C-.` | Contextual actions on candidate/thing | Anywhere |

---

## 1. The Leader Key & How It Works

Project EMBER uses `general.el` with `override` priority so the leader key behaves identically across almost every mode (including Magit, Dired, Dashboard, and Info).

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC` | Opens the EMBER leader prefix menu | All buffers | Evil `normal`, `visual`, `motion` | Press `SPC`, pause 0.35s to see all categories (`Files`, `Projects`, `Git`, etc.). |
| `M-SPC` | Global EMBER leader prefix | All buffers (including terminals & insert mode) | Any state (`insert`, `emacs`, `vterm`) | Press `Alt+Space t t` while typing inside Vterm or Insert state to toggle terminal. |
| `SPC :` | Run any Emacs command by name (`execute-extended-command`) | All buffers | Evil `normal`, `visual`, `motion` | Run `M-x` commands such as `SPC : align-regexp` without reaching for `Alt-x`. |
| `SPC ;` | Evaluate an Emacs Lisp expression (`eval-expression`) | All buffers | Evil `normal`, `visual`, `motion` | Inspect a variable or run quick Lisp math right in the minibuffer. |
| `SPC u` | Emacs universal argument (`universal-argument`) | All buffers | Evil `normal`, `visual`, `motion` | Pass numeric/prefix arguments (since `C-u` scrolls up in Vim style). |

### Top-Level Fast Actions

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC SPC` | Find file in current project (`project-find-file`) | Project buffers | Leader state | Instantly jump to `src/main.c` inside a Git project. |
| `SPC .` | Find any file (`find-file`) | All buffers | Leader state | Open `/etc/hosts` or create a new file anywhere. |
| `SPC ,` | Switch buffer (`consult-buffer`) | All buffers | Leader state | Switch between open files, recent files, and bookmarks. |
| `SPC /` | Ripgrep search (`consult-ripgrep`) | Project or directory | Leader state | Search for `malloc` across an entire C codebase. |
| `SPC TAB` | Switch to previous buffer (`ember/switch-to-previous-buffer`) | All buffers | Leader state | Rapidly alternate between header and implementation files. |

---

## 2. Evil Mode States & Navigation

Evil provides Vim-modal editing with state-colored EMBER cursors:

| State | Cursor Shape & Color | How to Enter | How to Exit | Where It Works |
| :--- | :--- | :--- | :--- | :--- |
| **Normal** | Box `#ff7b29` (bright orange) | `ESC`, `C-[`, or `C-g` from Insert | `i`, `a`, `v`, `:` | All editing buffers |
| **Insert** | Bar `#a7c957` (ember green) | `i`, `a`, `o`, `O`, `I`, `A` | `ESC` or `C-g` | Editing & Vterm (`vterm-mode` starts here) |
| **Visual** | Box `#ffb703` (amber) | `v` (char), `V` (line), `C-v` (block) | `ESC` | Selecting text for operators |
| **Motion** | Box `#ff9e64` (peach) | Automatic in read-only UIs | `SPC` or buffer commands | `*EMBER*` Dashboard, Help, Info |
| **Replace** | Underline `#ff4d4d` (red) | `R` (overwrite) or `r` (single char) | `ESC` | Overwriting fixed-width text |
| **Emacs** | Box `#e6cbb8` (soft cream) | `C-z` | `C-z` | Temporarily use pure Emacs bindings |

### Core Navigation Bindings

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `h` / `j` / `k` / `l` | Move left / visual-line down / visual-line up / right | All buffers | Evil `normal`, `visual`, `motion` | Move smoothly across wrapped Markdown or Org paragraphs (`j`/`k` respect visual lines). |
| `C-u` / `C-d` | Scroll half-page up / down | All buffers | Evil `normal`, `motion` | Scan long source files quickly. |
| `g g` / `G` | Jump to top / bottom of buffer | All buffers | Evil `normal`, `motion` | Return to includes at top of file or end of log. |
| `g s` | Jump anywhere visible via Avy (`avy-goto-char-timer`) | All visible windows | Evil `normal`, `motion` | Type `g s` then 2 chars of a function name, then press the highlighted jump letter. |
| `%` | Jump to matching bracket/brace/paren | Code & text | Evil `normal`, `motion` | Jump from opening `{` to closing `}` of a C function. |

---

## 3. Basic Editing Shortcuts

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `u` / `C-r` | Undo / Redo (`undo-redo`) | Editable buffers | Evil `normal` | Step backward and forward cleanly using Emacs built-in undo/redo. |
| `Y` | Yank to end of line (`evil-want-Y-yank-to-eol`) | Editable buffers | Evil `normal` | Copy from cursor to end of line, matching Neovim behavior. |
| `g c c` | Toggle comment on current line (`evil-commentary`) | Programming/config modes | Evil `normal` | Comment out a single C or Python line. |
| `g c <motion>` | Toggle comment over motion (`gcip`, `gc5j`) | Programming/config modes | Evil `normal` | `gcip` comments out an entire paragraph/block. |
| `g c` | Toggle comment on visual selection | Programming/config modes | Evil `visual` | Select 10 lines with `V`, press `gc` to comment them. |
| `y s <motion> <char>` | Add surrounding delimiter (`evil-surround`) | Editable buffers | Evil `normal` | `ysiw"` wraps word under cursor in double quotes. |
| `c s <old> <new>` | Change surrounding delimiter | Editable buffers | Evil `normal` | `cs"'` changes surrounding `"text"` to `'text'`. |
| `d s <char>` | Delete surrounding delimiter | Editable buffers | Evil `normal` | `ds)` removes outer parentheses around an expression. |
| `S <char>` | Surround visual selection | Editable buffers | Evil `visual` | Select text with `viw`, press `S]` to wrap in `[...]`. |

---

## 4. File Management (`SPC f`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC f f` | Open or create file (`find-file`) | Global | Leader state | Open `~/.bashrc` with Vertico directory completion. |
| `SPC f F` | Fast recursive file finder (`ember/consult-find-files-in-dir` via `fd`) | Global | Leader state | Find nested files under `~/Projects` by fuzzy name. |
| `SPC f r` | Browse recently opened files (`consult-recent-file`) | Global | Leader state | Reopen a config file you edited yesterday. |
| `SPC f s` | Save current buffer (`save-buffer`) | File buffers | Leader state | Save changes without typing `:w`. |
| `SPC f S` | Prompt to save all modified buffers (`save-some-buffers`) | Global | Leader state | Save across multi-file refactoring before compiling. |
| `SPC f d` | Jump to Dired at current file (`dired-jump`) | Global | Leader state | Inspect sibling files or rename files in current directory. |
| `SPC f y` | Copy current file path (`ember/copy-file-path`) | Global | Leader state | Copy full path to clipboard/kill-ring for pasting in Sway/terminal. |
| `SPC f R` | Rename current file & buffer (`ember/rename-current-file`) | File buffers | Leader state | Rename `draft.c` to `parser.c` in place. |
| `SPC f D` | Delete current file & close buffer (`ember/delete-current-file`) | File buffers | Leader state | Remove an obsolete scratch file after confirmation. |

---

## 5. Buffer Management (`SPC b`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC b b` | Switch buffer with preview (`consult-buffer`) | Global | Leader state | Jump to an open buffer, recent file (`r SPC`), or bookmark (`m SPC`). |
| `SPC b B` | Open `ibuffer` list manager | Global | Leader state | Mark and close 10 buffers in bulk. |
| `SPC b p` / `SPC b n` | Previous / Next buffer | Global | Leader state | Cycle sequentially through open buffers. |
| `SPC b l` | Toggle last two buffers (`ember/switch-to-previous-buffer`) | Global | Leader state | Flip between `main.c` and `Makefile`. |
| `SPC b k` | Kill current buffer immediately (`ember/kill-this-buffer`) | Global | Leader state | Close the current file without confirmation prompt. |
| `SPC b K` | Kill all buffers except current & `*EMBER*` (`ember/kill-other-buffers`) | Global | Leader state | Clean up workspace clutter after finishing a feature. |
| `SPC b r` | Reload buffer from disk (`revert-buffer`) | File buffers | Leader state | Refresh a file modified externally. |
| `SPC b s` | Save buffer (`save-buffer`) | File buffers | Leader state | Save current buffer. |
| `SPC b m` | Jump to bookmark (`consult-bookmark`) | Global | Leader state | Open bookmarked project entry points or `/etc` configs. |
| `SPC b d` | Open EMBER Dashboard (`ember-dashboard-open`) | Global | Leader state | Return to the `*EMBER*` startup workstation screen. |

---

## 6. Window Management (`SPC w`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC w w` | Jump to any window by letter (`ace-window`) | Multi-window frame | Leader state | Press `SPC w w`, then press `a`/`s`/`d` shown in bright orange over each window. |
| `SPC w h/j/k/l` | Move focus left / down / up / right | Multi-window frame | Leader state | Navigate splits using Vim directions (consistent with Sway `$mod+h/j/k/l`). |
| `SPC w v` / `SPC w /` | Split side-by-side & focus right (`ember/split-vertical`) | Global | Leader state | Compare two source files side-by-side. |
| `SPC w s` / `SPC w -` | Split top/bottom & focus bottom (`ember/split-horizontal`) | Global | Leader state | Open header above and test output below. |
| `SPC w d` / `SPC w c` | Close focused window (`delete-window`) | Multi-window frame | Leader state | Dismiss a split when finished. |
| `SPC w o` | Close all other windows (`delete-other-windows`) | Multi-window frame | Leader state | Focus exclusively on the active buffer. |
| `SPC w m` | Toggle maximize/restore window layout (`ember/toggle-maximize-window`) | Multi-window frame | Leader state | Temporarily zoom a split to full frame, then restore layout. |
| `SPC w =` | Equalize window dimensions (`balance-windows`) | Multi-window frame | Leader state | Reset uneven splits to balanced sizes. |

---

## 7. Project Navigation (`SPC p`)

Projects are detected automatically via Git (`.git`) or markers (`.project`, `Cargo.toml`, `go.mod`, `pyproject.toml`, `package.json`, `CMakeLists.txt`, `Makefile`).

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC p p` | Switch project (`project-switch-project`) | Global | Leader state | Switch to `~/Projects/ember` and pick file, ripgrep, Magit, Dired, or Vterm. |
| `SPC p f` | Find file in current project (`project-find-file`) | Project buffers | Leader state | Open any tracked/project file by fuzzy name. |
| `SPC p s` | Ripgrep across current project (`consult-ripgrep`) | Project buffers | Leader state | Find all callers of `init_buffer` in a project. |
| `SPC p b` | Switch among buffers in current project (`consult-project-buffer`) | Project buffers | Leader state | Filter buffer list strictly to the active project. |
| `SPC p d` | Open Dired at project root (`project-dired`) | Project buffers | Leader state | Inspect root files (`Makefile`, `README.md`, `src/`). |
| `SPC p c` | Smart compile current project (`ember/smart-compile`) | Project buffers | Leader state | Auto-detects `Makefile`, `CMakeLists.txt`, `Cargo.toml`, `go.mod`, or `package.json`. |
| `SPC p t` | Open project-scoped Vterm (`ember/vterm-project`) | Project buffers | Leader state | Launch Bash inside the project root in a reusable `*vterm:<proj>*` buffer. |
| `SPC p g` | Open Magit for current project (`magit-project-status`) | Project buffers | Leader state | Inspect repository git status for the active project. |
| `SPC p k` | Close all buffers belonging to current project (`project-kill-buffers`) | Project buffers | Leader state | Cleanly close a finished project before switching to another. |

---

## 8. Search & Replacement (`SPC s`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC s s` | Live line search with preview (`consult-line`) | Any buffer | Leader state | Jump to any line matching multiple space-separated words. |
| `SPC s S` | Live line search across all open buffers (`consult-line-multi`) | Global | Leader state | Locate a note or symbol across every open buffer. |
| `SPC s g` | Asynchronous Ripgrep search (`consult-ripgrep`) | Project or dir | Leader state | Search regex across codebase with live file previews. |
| `SPC s f` | Fast file search via `fd` (`consult-fd`) | Project or dir | Leader state | Locate files by path pattern. |
| `SPC s i` | Jump to function/struct/variable in buffer (`consult-imenu`) | Code / Org / Markdown | Leader state | List all functions in a 500-line `.c` or `.py` file and jump instantly. |
| `SPC s I` | Jump to symbol across open buffers (`consult-imenu-multi`) | Code buffers | Leader state | Jump directly to a function in another open file. |
| `SPC s o` | Navigate headings/outline (`consult-outline`) | Org / Markdown / Elisp | Leader state | Jump to any section header in a large manual. |
| `SPC s j` | Avy character-timer jump (`avy-goto-char-timer`) | Visible windows | Leader state | Jump cursor visually to any visible word on screen. |
| `SPC s l` | Avy line jump (`avy-goto-line`) | Visible windows | Leader state | Jump to any visible line number label. |
| `SPC s c` | Clear Evil `/` search highlight (`evil-ex-nohighlight`) | All buffers | Leader state | Dismiss highlighted matches after `/` searching. |
| `:%s/old/new/gc` | Interactive search-and-replace in buffer | Editable buffers | Evil Ex (`normal`) | Replace `old` with `new` with per-match confirmation (`y`/`n`/`a`). |

> **Pro Project-Wide Search & Replace Workflow:** Run `SPC s g` (`consult-ripgrep`) -> press `C-.` (`embark-act`) -> `E` (`embark-export` to a `*grep*` buffer) -> `C-x C-q` (if using `wgrep` or inspect matches directly with `RET`).

---

## 9. Git & Magit (`SPC g`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC g g` | Open Magit status (`magit-status`) | Git repositories | Leader state | View untracked/unstaged/staged changes, commit, push, pull, rebase. |
| `SPC g d` | Magit global command popup (`magit-dispatch`) | Git repositories | Leader state | Trigger any Magit transient menu from anywhere. |
| `SPC g f` | Magit file actions popup (`magit-file-dispatch`) | Tracked files | Leader state | Stage, unstage, diff, or view log for the current file only. |
| `SPC g b` | Toggle inline Git blame (`magit-blame-addition`) | Tracked files | Leader state | See who last modified each block and in which commit (`q` exits blame). |
| `SPC g l` | Commit log for current file (`magit-log-buffer-file`) | Tracked files | Leader state | Inspect commit history touching just this file. |
| `SPC g L` | Commit log for current branch (`magit-log-current`) | Git repositories | Leader state | Browse recent commits (`RET` opens full commit diff). |
| `SPC g t` | Step through file history interactively (`git-timemachine`) | Tracked files | Leader state | Use `p` / `n` to travel backward and forward through historical versions of a file (`q` quits). |
| `SPC g n` / `] h` | Jump to next diff hunk (`diff-hl-next-hunk`) | Git-tracked buffers | Leader / Normal | Step directly to the next edited block in the gutter. |
| `SPC g p` / `[ h` | Jump to previous diff hunk (`diff-hl-previous-hunk`) | Git-tracked buffers | Leader / Normal | Review previous unstaged change. |
| `SPC g s` | Stage current hunk (`diff-hl-stage-current-hunk`) | Git-tracked buffers | Leader state | Stage the change under your cursor without opening Magit. |
| `SPC g r` | Revert current hunk (`diff-hl-revert-hunk`) | Git-tracked buffers | Leader state | Discard an accidental edit in the current hunk. |

### Essential Keys Inside the `*magit*` Status Buffer (with `evil-collection`)

| Key | Action in Magit | Example |
| :--- | :--- | :--- |
| `j` / `k` | Navigate sections/files/hunks | Move to an unstaged file or hunk |
| `TAB` | Expand / collapse section or diff | Expand `Unstaged changes` or inspect a file diff |
| `s` / `u` | Stage / Unstage file or hunk at point | Stage only one hunk out of a modified file |
| `x` | Discard change at point | Revert unwanted local edits |
| `c c` | Start commit (`C-c C-c` to finish, `C-c C-k` to abort) | Write commit message and commit |
| `b b` / `b c` | Checkout branch / Create new branch | Switch to or create a feature branch |
| `F u` / `P u` | Pull / Push to upstream | Sync branch with remote |
| `r i` | Interactive rebase | Squash or reorder commits before pushing |
| `g r` | Refresh Magit status | Update status manually |
| `q` | Quit Magit | Return to code buffer |

---

## 10. Programming & LSP (`SPC c` & Direct Bindings)

Eglot starts automatically when opening a file whose language server executable exists in `PATH` (for example, `clangd` for C/C++).

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `g d` / `SPC c d` | Jump to symbol definition (`xref-find-definitions`) | Code buffers | Normal / Leader | Jump to a function or struct definition (`C-o` jumps back!). |
| `g r` / `SPC c r` | Find all symbol references (`xref-find-references`) | Code buffers | Normal / Leader | List all call sites of a function in Consult preview. |
| `K` / `SPC c k` | Show hover documentation (`eldoc-doc-buffer`) | `prog-mode` Normal / Leader | Normal / Leader | Read full C/Python API signature and docs in a split. |
| `SPC c R` | Rename symbol across project (`eglot-rename`) | Eglot-managed buffers | Leader state | Safely rename a variable/function across all project files. |
| `SPC c a` | Apply LSP code action (`eglot-code-actions`) | Eglot-managed buffers | Leader state | Auto-import a header/module or apply a quick fix. |
| `SPC c s` | Search workspace symbols (`consult-eglot-symbols`) | Eglot-managed buffers | Leader state | Fuzzy-find any symbol indexed by the language server. |
| `SPC c x` | Browse diagnostics via Consult (`consult-flymake`) | Flymake buffers | Leader state | Jump straight to any compiler error or warning. |
| `] d` / `SPC c n` | Next diagnostic (`flymake-goto-next-error`) | Flymake buffers | Normal / Leader | Step forward to next warning/error. |
| `[ d` / `SPC c p` | Previous diagnostic (`flymake-goto-prev-error`) | Flymake buffers | Normal / Leader | Step backward to previous warning/error. |
| `SPC c c` | Smart compile (`ember/smart-compile`) | Global / Code | Leader state | Auto-selects `make`, `cmake`, `cargo`, `go`, `gcc`, `python3`, etc. |
| `SPC c C` | Re-run last compile command (`recompile`) | Global / Code | Leader state | Re-run build after fixing a compiler error. |
| `SPC c l` | Manually start/attach Eglot (`eglot`) | Code buffers | Leader state | Attach LSP manually or pick a custom server command. |
| `SPC c h` | Toggle LSP inlay hints (`eglot-inlay-hints-mode`) | Eglot-managed buffers | Leader state | Show or hide inline parameter/type hints. |
| `SPC c o` | Switch between header and source (`ff-find-other-file`) | C / C++ buffers | Leader state | Flip between `buffer.h` and `buffer.c`. |
| `z a` / `z c` / `z o` | Toggle / close / open code fold (`hideshow`) | `prog-mode` | Evil `normal` | Collapse a long function body while reading surrounding code (`zM`/`zR` fold/unfold all). |

---

## 11. Code Formatting (`SPC c f` / `SPC c F`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC c f` | Format buffer (`ember/format-buffer`) | Code buffers | Leader state | Uses Eglot formatter, Apheleia (`black`, `clang-format`, `prettier`, etc.), or `indent-region`. |
| `SPC c F` | Toggle async format-on-save (`apheleia-mode`) | Code buffers | Leader state | Enable automatic formatting on save for the current buffer. |

---

## 12. Terminal & Shell Operations (`SPC t` & `SPC d`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC t t` | Toggle bottom Vterm split (`ember/vterm-toggle`) | Global | Leader state | Open a fast `libvterm` Bash terminal at the bottom, or hide it without killing processes. |
| `SPC t p` | Open project-root Vterm (`ember/vterm-project`) | Project buffers | Leader state | Launch a dedicated terminal in the root of your current Git repository. |
| `SPC t h` | Open new Vterm in current directory (`ember/vterm-here`) | Global | Leader state | Spawn an independent terminal buffer in the active file's folder. |
| `SPC t e` | Open Emacs Eshell (`eshell`) | Global | Leader state | Run shell commands mixed seamlessly with Emacs Lisp functions. |
| `SPC t x` | Launch external Foot/Alacritty (`ember/open-external-terminal`) | Global | Leader state | Pop open a native Wayland terminal window under Sway. |
| `SPC d p` | Open Linux process manager (`proced`) | Global | Leader state | Inspect and signal running Linux processes inside Emacs. |
| `SPC d l` | Tail a log file (`ember/view-log-file`) | Global | Leader state | Watch `/var/log/...` or application logs live in read-only tail mode. |
| `SPC d m` | Open Man page for word at point (`ember/man-at-point`) | Any buffer | Leader state | Place cursor on `epoll_wait` or `malloc` in C and press `SPC d m`. |

> **Tip inside Vterm:** `vterm-mode` starts in Evil **Insert** state so all keys pass straight to Bash. Press `M-SPC` to run any EMBER leader command from inside the terminal, or `ESC` to enter Evil Normal state to copy terminal output with `y`!

---

## 13. Dired File Management (`SPC f d` / `SPC o d`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC f d` | Open Dired on current file (`dired-jump`) | Global | Leader state | Jump directly into the current file's directory with cursor on the file. |
| `h` | Go up to parent directory (`dired-up-directory`) | `dired-mode` | Evil `normal` | Climb directory hierarchy quickly. |
| `l` / `RET` | Open directory or file (`dired-find-file`) | `dired-mode` | Evil `normal` | Enter folder or open file in Emacs. |
| `.` | Toggle hidden dotfiles (`dired-omit-mode`) | `dired-mode` | Evil `normal` | Reveal or hide `.git` and `.env` files. |
| `W` | Enter Writable Dired (`wdired-change-to-wdired-mode`) | `dired-mode` | Evil `normal` | Bulk-rename files or edit permissions using Vim motions/macros, then `C-c C-c` (`ZZ`) to apply (`C-c C-k` aborts)! |
| `m` / `u` / `U` | Mark / Unmark / Unmark all files | `dired-mode` | Evil `normal` | Select multiple files for copy, move, or delete. |
| `C` / `R` | Copy / Rename (Move) marked files | `dired-mode` | Evil `normal` | With two Dired splits open, `dired-dwim-target` pre-fills the other window's directory! |
| `d` / `x` | Flag for deletion / Execute deletions | `dired-mode` | Evil `normal` | Safely move flagged files to Trash. |
| `+` | Create new directory | `dired-mode` | Evil `normal` | Create a `src/` or `tests/` directory. |

---

## 14. Org Mode & Knowledge Management (`SPC o`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC o a` | Open Org Agenda (`org-agenda`) | Global | Leader state | View all `TODO`/`NEXT`/`PROG` items and scheduled tasks across `~/Documents/org/`. |
| `SPC o c` | Capture task/note/log (`org-capture`) | Global | Leader state | Press `SPC o c` then `t` (Task), `n` (Note), `p` (Project), or `l` (SysAdmin Log). |
| `SPC o i` | Open `~/Documents/org/inbox.org` (`ember/open-org-inbox`) | Global | Leader state | Review and triage captured tasks. |
| `SPC o n` | Open `~/Documents/org/notes.org` (`ember/open-org-notes`) | Global | Leader state | Browse technical reference notes. |
| `SPC o r` / `SPC o R` | Jump to / Store Register (`consult-register` / `consult-register-store`) | Global | Leader state | Save window configs, positions, or snippets into single-key registers. |
| `SPC o b` / `SPC o B` | Jump to / Set Bookmark (`consult-bookmark` / `bookmark-set`) | Global | Leader state | Persist named jumps across Emacs restarts. |
| `SPC o s` / `SPC o L` | Save / Restore session (`ember/session-save` / `ember/session-restore`) | Global | Leader state | Save or reload a full multi-window workspace session. |
| `SPC t z` | Toggle Zen centered prose (`ember/toggle-zen-writing`) | Org / Markdown | Leader state | Center text at 100 columns for distraction-free writing. |

### Inside Org Buffers

| Key Combination | Action | State |
| :--- | :--- | :--- |
| `TAB` | Cycle heading fold / visibility | Normal |
| `C-c C-t` | Cycle TODO state (`TODO -> NEXT -> PROG -> WAIT -> DONE`) | Normal / Insert |
| `C-c C-s` / `C-c C-d` | Schedule date / Set deadline | Normal |
| `C-c C-c` | Execute Babel code block / Toggle checkbox / Set tags | Normal |
| `M-RET` | Insert new heading or list item | Insert / Normal |

---

## 15. Help & Documentation (`SPC h`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC h f` | Describe function (`helpful-callable`) | Global | Leader state | View signature, docstring, source code, and callers of any Elisp function. |
| `SPC h v` | Describe variable (`helpful-variable`) | Global | Leader state | Inspect live value, default value, and source definition of a variable. |
| `SPC h k` | Describe key (`helpful-key`) | Global | Leader state | Press `SPC h k` then any shortcut to see exactly what it runs. |
| `SPC h c` | Describe command (`helpful-command`) | Global | Leader state | Inspect interactive commands. |
| `SPC h s` | Describe symbol (`helpful-symbol`) | Global | Leader state | Inspect any symbol (function, variable, or face). |
| `SPC h b` | Search all active keybindings (`embark-bindings`) | Global | Leader state | Fuzzy-search every keybinding currently active in the current buffer. |
| `SPC h m` | Open Linux `man` page (`man`) | Global | Leader state | Read `man 2 mmap` or `man 5 sway` inside Emacs. |
| `SPC h i` | Open GNU `info` manual (`info`) | Global | Leader state | Browse Emacs, Elisp, GCC, or Bash Info manuals. |
| `SPC h w` | Show all `SPC` top-level bindings (`which-key-show-top-level`) | Global | Leader state | Inspect the leader map on demand. |

---

## 16. Emacs Configuration Management (`SPC e`) & View Toggles (`SPC t`)

| Key Combination | What It Does | Where It Works | Required Mode / State | Example Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `SPC e c` | Browse `~/.emacs.d/` (`ember/open-config`) | Global | Leader state | Open any module in `~/.emacs.d/lisp/`. |
| `SPC e i` | Open `~/.emacs.d/init.el` (`ember/open-init`) | Global | Leader state | Inspect module load order. |
| `SPC e r` | Reload `~/.emacs.d/init.el` (`ember/reload-config`) | Global | Leader state | Apply edits made to configuration modules without restarting Emacs. |
| `SPC e k` | Open this manual (`EMBER-KEYBINDINGS.md`) | Global | Leader state | Quick reference lookup inside Emacs. |
| `SPC e l` | Open `EMBER-LEARNING-ROADMAP.md` | Global | Leader state | Follow the progressive mastery path. |
| `SPC e p` | Open package manager (`list-packages`) | Global | Leader state | Check installed/upgradable packages. |
| `SPC e t` | Switch theme live (`consult-theme`) | Global | Leader state | Preview or switch back to `ember`. |
| `SPC e q` | Quit Emacs (`save-buffers-kill-terminal`) | Global | Leader state | Save modified buffers and exit cleanly. |
| `SPC t l` | Toggle relative line numbers | Global | Leader state | Hide line numbers when reading prose or screenshots. |
| `SPC t w` | Toggle line wrapping (`toggle-truncate-lines`) | Global | Leader state | Switch between wrapped text and horizontal scrolling for wide logs. |
| `SPC d t` | Install missing Tree-sitter grammars | Global | Leader state | Build `.so` parsers for Python, C++, Rust, Go, etc. |
| `SPC d s` | Insert Yasnippet template (`yas-insert-snippet`) | Editable buffers | Leader state | Pick and expand `main`, `guard`, `ifmain`, `bash`, or `src`. |

---

## 17. Useful Native Emacs Shortcuts

| Key Combination | What It Does | Where It Works | Example Use Case |
| :--- | :--- | :--- | :--- |
| `C-g` | Keyboard quit / cancel command / escape | Everywhere | Immediately cancel any stuck prompt or partial key sequence. |
| `M-x` | Run command by name (`execute-extended-command`) | Everywhere | Standard Emacs command palette (enhanced by Vertico + Marginalia + Orderless). |
| `C-x C-f` | Find file | Everywhere | Classic Emacs file open. |
| `C-x C-s` | Save buffer | Everywhere | Classic Emacs save. |
| `C-x C-c` | Exit Emacs (prompts `y/n`) | Everywhere | Classic Emacs exit. |
| `C-h k` / `C-h f` / `C-h v` | Helpful key / function / variable lookup | Everywhere | Works even when Evil is in Insert state or in the minibuffer. |
| `C-x o` | Cycle windows (repeatable with `o` via `repeat-mode`) | Multi-window | Press `C-x o o` to cycle across splits. |

---

## 18. Minibuffer Completion & Embark

| Key Combination | What It Does | Where It Works | Example Use Case |
| :--- | :--- | :--- | :--- |
| `C-j` / `C-k` | Next / Previous completion candidate | Vertico minibuffer & Corfu popup | Move through results without leaving home row. |
| `Space` (in query) | Separate Orderless match tokens | Vertico minibuffer | Type `emb key` to match `ember-keybindings.el` in any order. |
| `DEL` | Delete whole directory segment | File prompts (`vertico-directory`) | Quickly back up one folder when opening files. |
| `M-RET` | Submit literal typed text (`vertico-exit-input`) | Vertico minibuffer | Create a new file whose prefix matches an existing file. |
| `M-A` | Cycle Marginalia annotation verbosity | Vertico minibuffer | Toggle detailed file permissions/sizes or docstrings. |
| `C-.` | Embark contextual action (`embark-act`) | Minibuffer or any buffer | Act on a file, buffer, symbol, or URL (delete, rename, copy, export). |
| `C-;` | Embark default action (`embark-dwim`) | Minibuffer or any buffer | Perform the smartest default action on the thing at point. |
| `TAB` / `S-TAB` | Select next / previous Corfu completion | Code buffers (Insert state) | Cycle through LSP / Yasnippet / Dabbrev completions. |
| `M-d` | Toggle Corfu documentation popup | Corfu popup active | Read inline docs for the highlighted completion item. |

---

## 19. Which-Key Usage

1. Press `SPC` in Normal, Visual, or Motion state (or `M-SPC` anywhere).
2. Wait **0.35s** — a clean bottom drawer pops up showing all prefix groups (`+Files`, `+Projects`, `+Buffers`, `+Windows`, `+Search`, `+Git`, `+Code`, `+DevTools`, `+Terminal/Toggle`, `+Org/Open`, `+Emacs`, `+Help`).
3. Press a group key (e.g. `g`) — `which-key` immediately narrows to Git commands (`g -> Magit status`, `b -> Git blame`, `t -> Git timemachine`).
4. Press `C-h` inside any incomplete prefix (or `SPC h w`) to inspect or page through bindings.

---

## 20. Common Workflows

### Workflow A: Open a C Project, Edit with LSP, Format & Compile
1. Press `SPC p p` -> select `~/Projects/c-projects` -> press `f` to pick a `.c` file.
2. `c-ts-mode` + `clangd` (Eglot) attach automatically.
3. Navigate to a symbol with `g s` (`avy-goto-char-timer`), inspect docs with `K`, jump to definition with `g d`, jump back with `C-o`.
4. Format with `SPC c f`, then compile & run with `SPC c c` (`ember/smart-compile`).

### Workflow B: Review & Commit Changes with Magit
1. Notice orange/green/red `diff-hl` gutter bars while editing; jump between hunks with `] h` / `[ h`.
2. Press `SPC g g` to open Magit Status.
3. Press `TAB` on a modified file to inspect hunks, `s` to stage selected hunks, `c c` to write a commit message, and `C-c C-c` to commit.

### Workflow C: Bulk-Rename Files in Dired
1. Press `SPC f d` to open Dired in the target directory.
2. Press `W` (`wdired-change-to-wdired-mode`).
3. Edit filenames using Evil visual block (`C-v`), search-and-replace (`:%s/.../.../g`), or macros.
4. Press `C-c C-c` (`ZZ`) to apply all renames atomically (`C-c C-k` cancels).

---

## MY FIRST 30 MINUTES IN EMBER EMACS

Follow this hands-on walkthrough to master the core EMBER workstation loop in half an hour.

### Minutes 0–5: Launch & Explore the Dashboard
1. Launch `emacs` (or `emacs -nw` inside Foot).
2. You land on the `*EMBER*` startup dashboard. Notice the orange flame logo, boot timing, recent files, and known projects.
3. Press `k` (or `SPC e k`) to open this manual, then `SPC b d` to return to `*EMBER*`.

### Minutes 5–10: Open a Project & Navigate Files
1. Press `SPC p p` and select any repository under `~/Projects/` (for example `~/Projects/ember` or `~/Projects/c-learning-lab`).
2. Pick `f` (`Find file`) and type a few characters with spaces (Orderless matching!) to open a file.
3. Press `SPC w v` to split vertically, open a second file with `SPC SPC`, and jump between splits using `SPC w h` / `SPC w l` or `SPC w w` (Ace-window).

### Minutes 10–18: Search, Jump, & Edit Code
1. Press `SPC s s` (`consult-line`) and type a word to jump directly to a line in the buffer.
2. Press `SPC /` (`consult-ripgrep`) to search across the whole project. Watch live previews update in the background!
3. Enter Insert state with `i`, type `main` and press `TAB` (or `SPC d s`) in a C file to test Yasnippet + Corfu. Press `ESC` to return to Normal state.
4. Comment a line with `g c c`, undo with `u`, redo with `C-r`, and wrap a word in quotes with `y s i w "`.

### Minutes 18–24: Git with Magit & Diff Gutter
1. Make a small edit in a tracked repo and notice the amber bar in the left gutter (`diff-hl`).
2. Press `SPC g g` to open Magit Status.
3. Move to your file with `j`/`k`, press `TAB` to view the diff, `x` to discard your test edit (or `s` to stage), and `q` to close Magit.

### Minutes 24–30: Terminal, Dired, & Capture
1. Press `SPC t t` to slide open a Bash `vterm` split at the bottom. Run `uname -a` or `ls`, then press `M-SPC t t` to hide the terminal without killing it.
2. Press `SPC f d` to open Dired. Navigate with `h` / `l`, toggle hidden dotfiles with `.`, and return to your buffer with `SPC TAB`.
3. Press `SPC o c` then `t` to capture your first engineering TODO into `~/Documents/org/inbox.org` (`C-c C-c` saves it), then press `SPC o a` to view your Org Agenda.
