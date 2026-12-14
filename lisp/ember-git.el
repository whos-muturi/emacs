;;; ember-git.el --- Magit, Diff-hl gutter, and Git workflow tools -*- lexical-binding: t; -*-

;;; Commentary:
;; Complete keyboard-driven Git workflow inside Emacs:
;; Magit for staging/commits/branches/rebasing, Diff-hl for live gutter hunks,
;; and Git-timemachine for file history inspection.

;;; Code:

(use-package magit
  :commands (magit-status magit-dispatch magit-file-dispatch magit-blame-addition magit-log-current)
  :config
  (setq magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1
        magit-save-repository-buffers 'dontask
        magit-diff-refine-hunk 'all
        magit-revision-show-gravatars nil))

(use-package diff-hl
  :demand t
  :config
  (global-diff-hl-mode 1)
  (diff-hl-flydiff-mode 1)
  (unless (display-graphic-p)
    (diff-hl-margin-mode 1))
  (add-hook 'dired-mode-hook #'diff-hl-dired-mode)
  (with-eval-after-load 'magit
    (add-hook 'magit-pre-refresh-hook #'diff-hl-magit-pre-refresh)
    (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh)))

(use-package git-timemachine
  :commands (git-timemachine git-timemachine-toggle))

(provide 'ember-git)
;;; ember-git.el ends here
