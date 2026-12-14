;;; ember-evil.el --- Vim modal editing with Evil and Evil Collection -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures Evil mode, Evil Collection across Emacs modes, Evil Surround,
;; and Evil Commentary for a Neovim-consistent editing experience.

;;; Code:

(use-package evil
  :demand t
  :init
  ;; Required before loading evil or evil-collection
  (setq evil-want-integration t
        evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-want-C-i-jump t
        evil-want-Y-yank-to-eol t
        evil-respect-visual-line-mode t
        evil-undo-system 'undo-redo
        evil-search-module 'evil-search
        evil-split-window-below t
        evil-vsplit-window-right t
        evil-ex-complete-emacs-commands 'in-turn)
  :config
  (evil-mode 1)

  ;; State-distinct EMBER cursor shapes and colors
  (setq evil-normal-state-cursor   '(box "#ff7b29")
        evil-insert-state-cursor   '(bar "#a7c957")
        evil-visual-state-cursor   '(box "#ffb703")
        evil-motion-state-cursor   '(box "#ff9e64")
        evil-operator-state-cursor '(hollow "#e05a67")
        evil-replace-state-cursor  '(hbar "#ff4d4d")
        evil-emacs-state-cursor    '(box "#e6cbb8"))

  ;; Keep C-g acting cleanly as abort/escape to normal state
  (define-key evil-insert-state-map (kbd "C-g") #'evil-normal-state)

  ;; Visual line movement on wrapped lines while preserving count jumps
  (evil-global-set-key 'motion "j" #'evil-next-visual-line)
  (evil-global-set-key 'motion "k" #'evil-previous-visual-line)

  ;; Keep terminal & process buffers ergonomic
  (dolist (mode '(vterm-mode term-mode comint-mode))
    (evil-set-initial-state mode 'insert))
  (dolist (mode '(messages-buffer-mode compilation-mode proced-mode))
    (evil-set-initial-state mode 'normal)))

(use-package evil-collection
  :after evil
  :demand t
  :init
  (setq evil-collection-setup-minibuffer nil
        evil-collection-calendar-want-org-bindings t)
  :config
  (evil-collection-init))

(use-package evil-surround
  :after evil
  :config
  (global-evil-surround-mode 1))

(use-package evil-commentary
  :after evil
  :config
  (evil-commentary-mode 1))

(provide 'ember-evil)
;;; ember-evil.el ends here
