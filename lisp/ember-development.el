;;; ember-development.el --- LSP (Eglot), Tree-sitter, snippets, formatting, compile -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures GNU Emacs 31.1 built-in Eglot, Tree-sitter, Flymake, Eldoc,
;; Xref, Hideshow code folding, Yasnippet, Apheleia formatting, and smart compile.

;;; Code:

;; ============================================================================
;; Tree-Sitter (Emacs 31.1 Native)
;; ============================================================================
(require 'treesit)

(setq treesit-language-source-alist
      '((bash       "https://github.com/tree-sitter/tree-sitter-bash")
        (c          "https://github.com/tree-sitter/tree-sitter-c")
        (cpp        "https://github.com/tree-sitter/tree-sitter-cpp")
        (css        "https://github.com/tree-sitter/tree-sitter-css")
        (go         "https://github.com/tree-sitter/tree-sitter-go")
        (html       "https://github.com/tree-sitter/tree-sitter-html")
        (java       "https://github.com/tree-sitter/tree-sitter-java")
        (javascript "https://github.com/tree-sitter/tree-sitter-javascript" "master" "src")
        (json       "https://github.com/tree-sitter/tree-sitter-json")
        (lua        "https://github.com/tree-sitter-grammars/tree-sitter-lua")
        (markdown   "https://github.com/tree-sitter-grammars/tree-sitter-markdown" "split_parser" "tree-sitter-markdown/src")
        (python     "https://github.com/tree-sitter/tree-sitter-python")
        (rust       "https://github.com/tree-sitter/tree-sitter-rust")
        (sql        "https://github.com/DerekStride/tree-sitter-sql" "gh-pages")
        (toml       "https://github.com/tree-sitter/tree-sitter-toml")
        (tsx        "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
        (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
        (yaml       "https://github.com/ikatyang/tree-sitter-yaml")))

(defvar ember-treesit-mode-map
  '((c          c-mode          c-ts-mode)
    (cpp        c++-mode        c++-ts-mode)
    (python     python-mode     python-ts-mode)
    (javascript js-mode         js-ts-mode)
    (typescript typescript-mode typescript-ts-mode)
    (lua        lua-mode        lua-ts-mode)
    (bash       sh-mode         bash-ts-mode)
    (go         go-mode         go-ts-mode)
    (rust       rust-mode       rust-ts-mode)
    (java       java-mode       java-ts-mode)
    (html       html-mode       html-ts-mode)
    (css        css-mode        css-ts-mode)
    (json       js-json-mode    json-ts-mode)
    (yaml       yaml-mode       yaml-ts-mode)
    (toml       toml-mode       toml-ts-mode))
  "Mapping of Tree-sitter grammar languages to classic and ts major modes.")

;; Only enable *-ts-mode remapping when the shared library is actually present,
;; preventing missing-grammar prompts when opening files offline.
(defun ember/treesit-refresh-remaps ()
  "Enable Tree-sitter major-mode remaps for all currently available grammars."
  (interactive)
  (let ((enabled-modes nil))
    (dolist (entry ember-treesit-mode-map)
      (pcase-let ((`(,lang ,classic ,ts) entry))
        (when (and (treesit-language-available-p lang)
                   (fboundp ts))
          (add-to-list 'major-mode-remap-alist (cons classic ts))
          (push ts enabled-modes))))
    (when (treesit-language-available-p 'tsx)
      (add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))
      (push 'tsx-ts-mode enabled-modes))
    enabled-modes))

(ember/treesit-refresh-remaps)

(defun ember/treesit-install-missing-grammars ()
  "Install missing Tree-sitter grammars for EMBER's prioritized languages."
  (interactive)
  (dolist (entry ember-treesit-mode-map)
    (let ((lang (car entry)))
      (unless (treesit-language-available-p lang)
        (message "[EMBER] Installing Tree-sitter grammar: %s" lang)
        (ignore-errors (treesit-install-language-grammar lang)))))
  (ember/treesit-refresh-remaps)
  (message "[EMBER] Tree-sitter grammar check complete."))

;; ============================================================================
;; Eglot (Built-in LSP Client)
;; ============================================================================
(defvar ember-lsp-executables
  '((c-mode          . ("clangd"))
    (c-ts-mode       . ("clangd"))
    (c++-mode        . ("clangd"))
    (c++-ts-mode     . ("clangd"))
    (python-mode     . ("pyright-langserver" "pylsp" "jedi-language-server" "ruff"))
    (python-ts-mode  . ("pyright-langserver" "pylsp" "jedi-language-server" "ruff"))
    (js-mode         . ("typescript-language-server"))
    (js-ts-mode      . ("typescript-language-server"))
    (typescript-ts-mode . ("typescript-language-server"))
    (tsx-ts-mode     . ("typescript-language-server"))
    (lua-mode        . ("lua-language-server"))
    (lua-ts-mode     . ("lua-language-server"))
    (sh-mode         . ("bash-language-server"))
    (bash-ts-mode    . ("bash-language-server"))
    (go-mode         . ("gopls"))
    (go-ts-mode      . ("gopls"))
    (rust-mode       . ("rust-analyzer"))
    (rust-ts-mode    . ("rust-analyzer"))
    (java-mode       . ("jdtls"))
    (java-ts-mode    . ("jdtls"))
    (sql-mode        . ("sqls"))
    (html-mode       . ("vscode-html-language-server"))
    (html-ts-mode    . ("vscode-html-language-server"))
    (css-mode        . ("vscode-css-language-server"))
    (css-ts-mode     . ("vscode-css-language-server")))
  "Map of major modes to candidate LSP server binaries in PATH.")

(defun ember/eglot-ensure-if-available ()
  "Start Eglot only when an appropriate language server executable exists in PATH."
  (when-let* ((candidates (alist-get major-mode ember-lsp-executables)))
    (when (seq-some #'executable-find candidates)
      (eglot-ensure))))

(use-package eglot
  :ensure nil
  :hook ((prog-mode . ember/eglot-ensure-if-available)
         (eglot-managed-mode . (lambda ()
                                 ;; Keep inline clutter off by default; toggle with SPC c h
                                 (when (fboundp 'eglot-inlay-hints-mode)
                                   (eglot-inlay-hints-mode -1)))))
  :config
  (setq eglot-autoshutdown t
        eglot-events-buffer-size 0
        eglot-sync-connect nil
        eglot-connect-timeout 15
        eglot-send-changes-idle-time 0.4
        eglot-confirm-server-initiated-edits nil))

(use-package consult-eglot
  :after (consult eglot))

;; ============================================================================
;; Diagnostics (Flymake) & Documentation (Eldoc)
;; ============================================================================
(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :config
  (setq flymake-no-changes-timeout 0.5
        flymake-fringe-indicator-position 'left-fringe))

(use-package eldoc
  :ensure nil
  :config
  (setq eldoc-echo-area-use-multiline-p nil
        eldoc-idle-delay 0.35))

;; ============================================================================
;; Snippets (Yasnippet)
;; ============================================================================
(use-package yasnippet
  :hook ((prog-mode org-mode text-mode) . yas-minor-mode)
  :config
  (let ((custom-dir (expand-file-name "snippets" user-emacs-directory)))
    (make-directory custom-dir t)
    (add-to-list 'yas-snippet-dirs custom-dir))
  (yas-reload-all))

(use-package yasnippet-snippets
  :after yasnippet)

;; ============================================================================
;; Formatting (Apheleia)
;; ============================================================================
(use-package apheleia
  :commands (apheleia-format-buffer apheleia-mode)
  :config
  (setf (alist-get 'python-mode apheleia-mode-alist) '(black))
  (setf (alist-get 'python-ts-mode apheleia-mode-alist) '(black)))

(defun ember/format-buffer ()
  "Format buffer using Apheleia, Eglot, or fallback indentation."
  (interactive)
  (cond
   ((and (bound-and-true-p eglot--managed-mode)
         (eglot--server-capable :documentFormattingProvider))
    (eglot-format-buffer))
   ((fboundp 'apheleia-format-buffer)
    (call-interactively #'apheleia-format-buffer))
   (t
    (indent-region (point-min) (point-max))
    (message "Indented buffer (no external formatter configured)."))))

;; ============================================================================
;; Code Folding (Hideshow) & Smart Compilation
;; ============================================================================
(use-package hideshow
  :ensure nil
  :hook (prog-mode . hs-minor-mode))

(use-package compile
  :ensure nil
  :config
  (setq compilation-scroll-output 'first-error
        compilation-ask-about-save nil
        compilation-always-kill t)
  (add-hook 'compilation-filter-hook #'ansi-color-compilation-filter))

(defun ember/smart-compile ()
  "Choose a sensible default compile command based on project/file context."
  (interactive)
  (let* ((root (or (when-let* ((proj (project-current)))
                     (project-root proj))
                   default-directory))
         (file (buffer-file-name))
         (default-directory root)
         (cmd
          (cond
           ((file-exists-p (expand-file-name "Makefile" root)) "make -j4")
           ((file-exists-p (expand-file-name "CMakeLists.txt" root))
            "cmake -B build && cmake --build build -j4")
           ((file-exists-p (expand-file-name "Cargo.toml" root)) "cargo build")
           ((file-exists-p (expand-file-name "go.mod" root)) "go build ./...")
           ((file-exists-p (expand-file-name "package.json" root)) "npm run build")
           ((and file (derived-mode-p 'c-mode 'c-ts-mode))
            (format "gcc -Wall -Wextra -g %s -o %s && ./%s"
                    (shell-quote-argument (file-name-nondirectory file))
                    (shell-quote-argument (file-name-base file))
                    (shell-quote-argument (file-name-base file))))
           ((and file (derived-mode-p 'c++-mode 'c++-ts-mode))
            (format "g++ -Wall -Wextra -std=c++20 -g %s -o %s && ./%s"
                    (shell-quote-argument (file-name-nondirectory file))
                    (shell-quote-argument (file-name-base file))
                    (shell-quote-argument (file-name-base file))))
           ((and file (derived-mode-p 'python-mode 'python-ts-mode))
            (format "python3 %s" (shell-quote-argument (file-name-nondirectory file))))
           ((and file (derived-mode-p 'sh-mode 'bash-ts-mode))
            (format "bash %s" (shell-quote-argument (file-name-nondirectory file))))
           (t compile-command))))
    (setq compile-command cmd)
    (call-interactively #'compile)))

(provide 'ember-development)
;;; ember-development.el ends here
