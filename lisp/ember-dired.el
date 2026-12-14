;;; ember-dired.el --- Keyboard-driven Dired file manager configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures Dired, Dired-x, Diredfl, Nerd-icons-dired, and Wdired
;; for fast keyboard-only directory and bulk file operations.

;;; Code:

(use-package dired
  :ensure nil
  :commands (dired dired-jump)
  :config
  (setq dired-listing-switches "-alh --group-directories-first"
        dired-dwim-target t
        dired-kill-when-opening-new-dired-buffer t
        dired-recursive-copies 'always
        dired-recursive-deletes 'top
        delete-by-moving-to-trash t
        dired-auto-revert-buffer t)

  (with-eval-after-load 'evil
    (evil-define-key 'normal dired-mode-map
      (kbd "h") #'dired-up-directory
      (kbd "l") #'dired-find-file
      (kbd ".") #'dired-omit-mode
      (kbd "W") #'wdired-change-to-wdired-mode)))

(use-package dired-x
  :ensure nil
  :after dired
  :hook (dired-mode . dired-omit-mode)
  :config
  (setq dired-omit-files (concat dired-omit-files "\\|^\\..+$")))

(use-package diredfl
  :after dired
  :config
  (diredfl-global-mode 1))

(use-package nerd-icons-dired
  :after (dired nerd-icons)
  :hook (dired-mode . nerd-icons-dired-mode))

(use-package wdired
  :ensure nil
  :after dired
  :config
  (setq wdired-allow-to-change-permissions t
        wdired-create-parent-directories t))

(provide 'ember-dired)
;;; ember-dired.el ends here
