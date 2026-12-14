;;; ember-languages.el --- Language-specific major modes and indentation -*- lexical-binding: t; -*-

;;; Commentary:
;; Tailored support for Project EMBER's primary languages:
;; C, C++, Python, JavaScript, TypeScript, Lua, Bash, Go, Rust, Java, SQL, HTML, CSS.

;;; Code:

;; ============================================================================
;; C and C++ (4-space Linux/systems defaults + header/source switching)
;; ============================================================================
(setq-default c-basic-offset 4)
(setq c-default-style "linux"
      c-ts-mode-indent-style 'linux
      c-ts-mode-indent-offset 4)

(add-to-list 'auto-mode-alist '("\\.h\\'" . c-or-c++-mode))

;; ============================================================================
;; Python
;; ============================================================================
(setq python-indent-offset 4
      python-shell-interpreter "python3")

;; ============================================================================
;; JavaScript & TypeScript
;; ============================================================================
(setq js-indent-level 2
      typescript-ts-mode-indent-offset 2)

(add-to-list 'auto-mode-alist '("\\.mjs\\'" . js-mode))
(add-to-list 'auto-mode-alist '("\\.cjs\\'" . js-mode))
(add-to-list 'auto-mode-alist '("\\.ts\\'"  . typescript-ts-mode))

;; ============================================================================
;; Lua
;; ============================================================================
(use-package lua-mode
  :mode "\\.lua\\'"
  :config
  (setq lua-indent-level 2))

(setq lua-ts-indent-offset 2)

;; ============================================================================
;; Bash / Shell Scripting
;; ============================================================================
(setq sh-basic-offset 2
      sh-indentation 2)

;; Automatically mark scripts with a #! shebang executable on save
(add-hook 'after-save-hook #'executable-make-buffer-file-executable-if-script-p)

;; ============================================================================
;; Go (tabs width 4 per gofmt convention)
;; ============================================================================
(use-package go-mode
  :mode "\\.go\\'")

(defun ember--go-setup ()
  "Configure Go buffer indentation."
  (setq-local indent-tabs-mode t
              tab-width 4))

(dolist (hook '(go-mode-hook go-ts-mode-hook))
  (add-hook hook #'ember--go-setup))

;; ============================================================================
;; Rust
;; ============================================================================
(use-package rust-mode
  :mode "\\.rs\\'"
  :config
  (setq rust-indent-offset 4))

;; ============================================================================
;; Java
;; ============================================================================
(setq java-ts-mode-indent-offset 4)

;; ============================================================================
;; SQL
;; ============================================================================
(with-eval-after-load 'sql
  (setq sql-product 'postgres))

;; ============================================================================
;; HTML, CSS & Config Data Formats
;; ============================================================================
(setq css-indent-offset 2
      sgml-basic-offset 2)

(use-package markdown-mode
  :mode (("README\\.md\\'" . gfm-mode)
         ("\\.md\\'"       . markdown-mode)
         ("\\.markdown\\'" . markdown-mode))
  :config
  (setq markdown-fontify-code-blocks-natively t
        markdown-enable-wiki-links t))

(use-package yaml-mode
  :mode ("\\.ya?ml\\'" . yaml-mode))

(use-package toml-mode
  :mode ("\\.toml\\'" . toml-mode))

(provide 'ember-languages)
;;; ember-languages.el ends here
