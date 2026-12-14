;;; ember-productivity.el --- Bookmarks, registers, sessions, and sysadmin tools -*- lexical-binding: t; -*-

;;; Commentary:
;; Bookmarks, registers, on-demand desktop session persistence,
;; Linux process management (proced), and live log inspection.

;;; Code:

;; ============================================================================
;; Bookmarks & On-Demand Session Persistence
;; ============================================================================
(setq bookmark-default-file (expand-file-name "bookmarks" ember-var-dir)
      bookmark-save-flag 1)

(defvar ember-session-dir (expand-file-name "desktop/" ember-var-dir)
  "Directory used by manual session save/restore.")

(defun ember/session-save ()
  "Save open buffers and window layout to `~/.emacs.d/var/desktop/'."
  (interactive)
  (require 'desktop)
  (make-directory ember-session-dir t)
  (desktop-save ember-session-dir t)
  (message "EMBER session saved to %s" ember-session-dir))

(defun ember/session-restore ()
  "Restore previously saved EMBER session."
  (interactive)
  (require 'desktop)
  (if (file-exists-p (expand-file-name ".emacs.desktop" ember-session-dir))
      (progn
        (desktop-read ember-session-dir)
        (message "EMBER session restored."))
    (user-error "No saved EMBER session found in %s" ember-session-dir)))

;; ============================================================================
;; System Administration: Proced & Log Inspection
;; ============================================================================
(use-package proced
  :ensure nil
  :commands (proced)
  :config
  (setq proced-auto-update-flag t
        proced-auto-update-interval 2
        proced-enable-color-flag t))

(defun ember/view-log-file ()
  "Open a log file in read-only tail-following mode."
  (interactive)
  (let* ((default-directory "/var/log/")
         (file (read-file-name "Inspect log file: " "/var/log/")))
    (find-file-read-only file)
    (auto-revert-tail-mode 1)
    (goto-char (point-max))))

(defun ember/toggle-zen-writing ()
  "Toggle centered prose view for Org or Markdown buffers."
  (interactive)
  (if (bound-and-true-p visual-fill-column-mode)
      (progn
        (visual-fill-column-mode -1)
        (visual-line-mode -1))
    (visual-line-mode 1)
    (visual-fill-column-mode 1)))

(provide 'ember-productivity)
;;; ember-productivity.el ends here
