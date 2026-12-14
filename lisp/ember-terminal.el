;;; ember-terminal.el --- Vterm, Eshell, TRAMP SSH, and Man/Info tools -*- lexical-binding: t; -*-

;;; Commentary:
;; Terminal and Linux systems administration integration:
;; libvterm-backed Vterm, Eshell, TRAMP over SSH, Man pages, and Info docs.

;;; Code:

;; ============================================================================
;; Vterm (Full Libvterm Terminal Emulator)
;; ============================================================================
(use-package vterm
  :commands (vterm vterm-other-window)
  :init
  (setq vterm-always-compile-module nil
        vterm-shell "/bin/bash"
        vterm-max-scrollback 5000
        vterm-kill-buffer-on-exit t
        vterm-timer-delay 0.02))

(defun ember/vterm-toggle ()
  "Toggle a bottom Vterm split in the current directory."
  (interactive)
  (let ((buf-name "*ember-vterm*"))
    (if-let* ((win (get-buffer-window buf-name)))
        (delete-window win)
      (let ((win (split-window-below (floor (* 0.7 (window-height))))))
        (select-window win)
        (if-let* ((buf (get-buffer buf-name)))
            (switch-to-buffer buf)
          (vterm buf-name))))))

(defun ember/vterm-project ()
  "Open Vterm in the current project root."
  (interactive)
  (let* ((proj (project-current))
         (default-directory (if proj (project-root proj) default-directory))
         (name (format "*vterm:%s*" (file-name-nondirectory
                                     (directory-file-name default-directory)))))
    (if-let* ((buf (get-buffer name)))
        (pop-to-buffer buf)
      (vterm name))))

(defun ember/vterm-here ()
  "Open a new Vterm buffer in `default-directory'."
  (interactive)
  (vterm t))

;; ============================================================================
;; Eshell (Emacs-Native Lisp Shell)
;; ============================================================================
(use-package eshell
  :ensure nil
  :commands (eshell)
  :config
  (setq eshell-history-size 1000
        eshell-hist-ignoredups t
        eshell-scroll-to-bottom-on-input t
        eshell-destroy-buffer-when-process-dies t
        eshell-directory-name (expand-file-name "eshell/" ember-var-dir)))

;; ============================================================================
;; TRAMP (Remote SSH Workflows) & Man / Info
;; ============================================================================
(use-package tramp
  :ensure nil
  :defer t
  :config
  (setq tramp-default-method "ssh"
        tramp-verbose 1
        tramp-persistency-file-name (expand-file-name "tramp" ember-var-dir)))

(use-package man
  :ensure nil
  :defer t
  :config
  (setq Man-notify-method 'aggressive))

(defun ember/man-at-point ()
  "Open the Linux manual page for the symbol at point."
  (interactive)
  (let ((word (thing-at-point 'symbol t)))
    (if word
        (man word)
      (call-interactively #'man))))

(provide 'ember-terminal)
;;; ember-terminal.el ends here
