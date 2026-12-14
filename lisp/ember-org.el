;;; ember-org.el --- Org mode, Agenda, Capture, Babel, and reading tools -*- lexical-binding: t; -*-

;;; Commentary:
;; Technical knowledge management with Org mode, Org-modern styling,
;; Agenda workflows, Capture templates, Babel code execution, and PDF reading.

;;; Code:

(defvar ember-org-dir (expand-file-name "~/Documents/org/")
  "Root directory for Project EMBER Org notes and tasks.")

(defun ember--ensure-org-dir ()
  "Ensure `ember-org-dir' exists when accessing Org files."
  (unless (file-directory-p ember-org-dir)
    (make-directory ember-org-dir t)))

(defun ember/open-org-inbox ()
  "Open the EMBER Org inbox file."
  (interactive)
  (ember--ensure-org-dir)
  (find-file (expand-file-name "inbox.org" ember-org-dir)))

(defun ember/open-org-notes ()
  "Open the EMBER Org notes file."
  (interactive)
  (ember--ensure-org-dir)
  (find-file (expand-file-name "notes.org" ember-org-dir)))

(use-package org
  :ensure nil
  :commands (org-mode org-agenda org-capture)
  :init
  (advice-add 'org-agenda :before (lambda (&rest _) (ember--ensure-org-dir)))
  (advice-add 'org-capture :before (lambda (&rest _) (ember--ensure-org-dir)))
  :config
  (ignore-errors (ember--ensure-org-dir))
  (setq org-directory ember-org-dir
        org-default-notes-file (expand-file-name "inbox.org" ember-org-dir)
        org-agenda-files (list ember-org-dir)
        org-startup-indented t
        org-startup-folded 'content
        org-hide-emphasis-markers t
        org-pretty-entities t
        org-ellipsis " ▾"
        org-log-done 'time
        org-log-into-drawer t
        org-src-fontify-natively t
        org-src-tab-acts-natively t
        org-edit-src-content-indentation 0
        org-return-follows-link t)

  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "PROG(p)" "WAIT(w@/!)"
                    "|" "DONE(d!)" "CANCELLED(c@)")))

  (setq org-capture-templates
        `(("t" "Task / Engineering TODO" entry
           (file+headline ,(expand-file-name "inbox.org" ember-org-dir) "Tasks")
           "* TODO %?\n  :PROPERTIES:\n  :CREATED: %U\n  :END:\n  %a\n")
          ("n" "Technical Note" entry
           (file+headline ,(expand-file-name "notes.org" ember-org-dir) "Notes")
           "* %? :note:\n  %U\n\n")
          ("p" "Project Milestone" entry
           (file+headline ,(expand-file-name "projects.org" ember-org-dir) "Projects")
           "* PROG %?\n  :CREATED: %U\n")
          ("l" "Linux / SysAdmin Log" entry
           (file+datetree ,(expand-file-name "sysadmin.org" ember-org-dir))
           "* %?\n  %U\n")))

  (org-babel-do-load-languages
   'org-babel-load-languages
   '((emacs-lisp . t)
     (python     . t)
     (shell      . t)
     (C          . t)
     (sql        . t))))

(use-package org-modern
  :after org
  :hook ((org-mode . org-modern-mode)
         (org-agenda-finalize . org-modern-agenda))
  :config
  (setq org-modern-star 'replace
        org-modern-table nil))

;; Prose centering when desired (SPC o z)
(use-package visual-fill-column
  :commands (visual-fill-column-mode)
  :config
  (setq visual-fill-column-width 100
        visual-fill-column-center-text t))

;; Built-in DocView for PDF inspection
(use-package doc-view
  :ensure nil
  :defer t
  :config
  (setq doc-view-resolution 200
        doc-view-continuous t))

(provide 'ember-org)
;;; ember-org.el ends here
