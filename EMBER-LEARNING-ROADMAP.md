# EMBER-LEARNING-ROADMAP — Mastering Project EMBER GNU Emacs

> A structured progression from your first session to full keyboard-driven workstation mastery. Move to the next stage when the current stage's shortcuts feel automatic.

---

## Stage 1 — Survival & Core Movement (Days 1–2)

**Goal:** Open files, move comfortably with Evil, save, and switch buffers without touching the mouse.

1. **Dashboard Launch:** Start `emacs`. Practice launching from `*EMBER*` with `f` (find file), `r` (recent files), `p` (projects).
2. **Leader Habit:** Whenever you forget a shortcut, press `SPC` and wait 0.35s for `which-key`.
3. **Evil Muscle Memory:**
   - Move: `h j k l`, `w` / `b`, `C-u` / `C-d`, `g g` / `G`
   - Edit: `i`, `a`, `o`, `c w`, `d d`, `y y`, `p`, `u`, `C-r`
   - Comment: `g c c`, `g c <motion>`
   - Save & quit buffer: `SPC f s` and `SPC b k`
4. **Buffer & Window Basics:**
   - `SPC ,` (`consult-buffer`) to switch buffers
   - `SPC TAB` to flip between your last two buffers
   - `SPC w v` / `SPC w s` to split, `SPC w h/j/k/l` to move, `SPC w d` to close

**Milestone:** You can edit any config or source file and manage two side-by-side splits purely by keyboard.

---

## Stage 2 — High-Speed Search & Navigation (Days 3–7)

**Goal:** Eliminate arrow-key scrolling and manual directory hunting.

1. **Orderless Filtering:** In `SPC f f` or `SPC ,`, type multiple partial words separated by spaces (e.g. `emb dev`).
2. **In-Buffer Search:** Replace scrolling with `SPC s s` (`consult-line`) and `SPC s i` (`consult-imenu` to jump straight to functions).
3. **Project Ripgrep:** Use `SPC /` (`consult-ripgrep`) to search across a codebase with live previews.
4. **Visual Teleporting:** Use `g s` (`avy-goto-char-timer`) to jump to any visible identifier in 3 keystrokes, and `SPC w w` (`ace-window`) when 3+ windows are open.
5. **Surround Mastery:** Practice `ysiw"`, `cs"'`, and `ds)` until editing brackets and quotes is effortless.

**Milestone:** You rarely hold `j` or `k` to move more than a few lines—you jump straight to targets.

---

## Stage 3 — Systems & Software Engineering Workflow (Week 2)

**Goal:** Build, debug, format, and version-control real code inside Emacs.

1. **Project Workflow (`SPC p`):**
   - `SPC p p` to switch projects
   - `SPC SPC` to open any project file
   - `SPC p c` (`ember/smart-compile`) to build C (`gcc`/`make`/`cmake`), Python, Rust, or Go projects and jump to errors in `*compilation*`
2. **LSP & Diagnostics (`SPC c` + direct Evil keys):**
   - `g d` to jump to definition, `C-o` to jump back
   - `g r` to inspect all references
   - `K` for hover docs, `] d` / `[ d` for next/prev Flymake error, `SPC c x` for full diagnostic list
   - `SPC c R` (`eglot-rename`), `SPC c a` (`eglot-code-actions`), `SPC c f` (`ember/format-buffer`), `SPC c o` (header/source toggle)
3. **Git with Magit (`SPC g`):**
   - `] h` / `[ h` to step through `diff-hl` hunks
   - `SPC g g` for Magit: `TAB` to expand diffs, `s` to stage hunks selectively, `c c` + `C-c C-c` to commit, `b b` / `b c` for branches, `SPC g b` for blame, `SPC g t` for `git-timemachine`

**Milestone:** You write, compile, format, and commit an entire feature in C or Python without leaving Emacs.

---

## Stage 4 — Terminal, SysAdmin, Dired & Org (Week 3)

**Goal:** Replace external GUI file managers and scattered scratchpads with Emacs.

1. **Dired Mastery (`SPC f d`):**
   - Navigate with `h` / `l`, toggle dotfiles with `.`, mark files with `m`, copy/move with `C`/`R` across dual Dired splits.
   - Use **Wdired** (`W`) to bulk-rename files using Vim search-and-replace or macros, then `C-c C-c` to apply.
2. **Vterm & Linux Admin (`SPC t` & `SPC d`):**
   - `SPC t t` to toggle a persistent Bash terminal split; `M-SPC t t` to hide it.
   - `SPC d p` (`proced`) to monitor processes, `SPC d l` to tail log files, `SPC d m` to read Linux man pages for symbols under cursor.
   - Open remote files over SSH using `SPC f f` with `/ssh:user@host:/path`.
3. **Org Knowledge System (`SPC o`):**
   - `SPC o c` (`org-capture`) to capture tasks (`t`) and engineering notes (`n`) in seconds.
   - `SPC o a` (`org-agenda`) to review active work.
   - Try Org Babel (`src` snippet -> `C-c C-c`) to keep executable shell/Python/C experiments inside notes.

**Milestone:** Emacs serves as your unified workspace for code, shell, file operations, and engineering notes.

---

## Stage 5 — Operator Mastery & Customization (Week 4+)

**Goal:** Bend Emacs to your exact personal engineering style.

1. **Embark Power Actions:** Press `C-.` (`embark-act`) on anything—a filename in Vertico, a symbol in code, a URL, or a grep result—and explore contextual actions (including `E` to export Consult search results into a dedicated buffer).
2. **Helpful Self-Inspection:** Use `SPC h k`, `SPC h f`, and `SPC h v` whenever you wonder how a feature works; read the Elisp source directly.
3. **Registers & Sessions:** Use `SPC o R` / `SPC o r` for quick registers and `SPC o s` / `SPC o L` to save/restore complex multi-window layouts.
4. **Extend Your Config:**
   - Open `~/.emacs.d/` with `SPC e c`, add custom Yasnippets under `~/.emacs.d/snippets/`, tune `themes/ember-theme.el`, and test changes live with `SPC e r` (`ember/reload-config`).
   - Add missing LSP servers or Tree-sitter grammars (`SPC d t`) as you take on new languages.
