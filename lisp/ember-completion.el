;;; ember-completion.el --- Minibuffer and in-buffer completion stack -*- lexical-binding: t; -*-

;;; Commentary:
;; Modern native-API completion stack:
;;   Minibuffer: Vertico + Orderless + Marginalia + Consult + Embark
;;   In-Buffer:  Corfu + Cape + Nerd Icons

;;; Code:

;; ============================================================================
;; Vertico (Vertical Minibuffer Completion)
;; ============================================================================
(use-package vertico
  :demand t
  :init
  (setq vertico-count 14
        vertico-resize nil
        vertico-cycle t
        vertico-scroll-margin 2)
  :config
  (vertico-mode 1)
  ;; Allow M-RET to submit raw input when creating a new file/symbol
  (define-key vertico-map (kbd "M-RET") #'vertico-exit-input)
  (define-key vertico-map (kbd "C-j") #'vertico-next)
  (define-key vertico-map (kbd "C-k") #'vertico-previous))

;; Directory navigation convenience (backspace deletes whole path segment)
(use-package vertico-directory
  :after vertico
  :ensure nil
  :bind (:map vertico-map
              ("RET"   . vertico-directory-enter)
              ("DEL"   . vertico-directory-delete-char)
              ("M-DEL" . vertico-directory-delete-word))
  :hook (rfn-eshadow-update-overlay . vertico-directory-tidy))

;; ============================================================================
;; Orderless (Flexible Space-Separated Fuzzy/Regex Matching)
;; ============================================================================
(use-package orderless
  :demand t
  :config
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles basic partial-completion)))
        orderless-matching-styles '(orderless-literal orderless-regexp orderless-flex)))

;; ============================================================================
;; Marginalia & Nerd Icons (Rich Completion Annotations)
;; ============================================================================
(use-package marginalia
  :demand t
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle))
  :config
  (marginalia-mode 1))

(use-package nerd-icons-completion
  :after (marginalia nerd-icons)
  :config
  (nerd-icons-completion-mode 1)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

;; ============================================================================
;; Consult (Search, Preview, and Buffer/Project Navigation)
;; ============================================================================
(use-package consult
  :demand t
  :init
  (setq register-preview-delay 0.4
        register-preview-function #'consult-register-format)
  (advice-add #'register-preview :override #'consult-register-window)
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)
  :config
  (setq consult-narrow-key "<"
        consult-line-start-from-top nil
        consult-async-min-input 2
        consult-async-refresh-delay 0.15
        consult-async-input-throttle 0.2
        consult-async-input-debounce 0.1)

  ;; Use ripgrep and fd when installed
  (when (executable-find "rg")
    (setq consult-ripgrep-args
          "rg --null --line-buffered --color=never --max-columns=1000 --path-separator / --smart-case --no-heading --with-filename --line-number --search-zip"))

  (consult-customize
   consult-theme :preview-key '(:debounce 0.2 any)
   consult-ripgrep consult-git-grep consult-grep
   consult-bookmark consult-recent-file consult-xref
   :preview-key '(:debounce 0.3 any)))

;; ============================================================================
;; Embark (Contextual Actions on Anything)
;; ============================================================================
(use-package embark
  :bind (("C-."   . embark-act)
         ("C-;"   . embark-dwim)
         ("C-h B" . embark-bindings))
  :init
  (setq prefix-help-command #'embark-prefix-help-command))

(use-package embark-consult
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

;; ============================================================================
;; Corfu & Cape (Lightweight In-Buffer Completion)
;; ============================================================================
(use-package corfu
  :demand t
  :init
  (setq corfu-cycle t
        corfu-auto t
        corfu-auto-delay 0.18
        corfu-auto-prefix 2
        corfu-quit-no-match 'separator
        corfu-preselect 'prompt
        corfu-scroll-margin 3
        corfu-max-width 90
        corfu-popupinfo-delay '(0.4 . 0.2))
  :bind (:map corfu-map
              ("TAB"     . corfu-next)
              ([tab]     . corfu-next)
              ("S-TAB"   . corfu-previous)
              ([backtab] . corfu-previous)
              ("C-j"     . corfu-next)
              ("C-k"     . corfu-previous)
              ("M-d"     . corfu-popupinfo-toggle))
  :config
  (global-corfu-mode 1)
  (corfu-history-mode 1)
  (corfu-popupinfo-mode 1))

(use-package nerd-icons-corfu
  :after (corfu nerd-icons)
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package cape
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-keyword))

;; Enable indentation + completion with TAB cleanly
(setq tab-always-indent 'complete)

(provide 'ember-completion)
;;; ember-completion.el ends here
