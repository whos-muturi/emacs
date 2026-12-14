;;; ember-navigation.el --- Fast jumping, window/buffer/project navigation -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures Avy, Ace-window, Helpful, Project.el, and ergonomic
;; window, buffer, and file operations.

;;; Code:

;; ============================================================================
;; Avy (Jump to Visible Text)
;; ============================================================================
(use-package avy
  :config
  (setq avy-timeout-seconds 0.35
        avy-all-windows t
        avy-background t
        avy-style 'at-full))

;; ============================================================================
;; Ace-Window (Fast Window Switching)
;; ============================================================================
(use-package ace-window
  :config
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)
        aw-scope 'frame
        aw-background t
        aw-dispatch-always nil))

;; ============================================================================
;; Helpful (Enhanced Documentation Buffers)
;; ============================================================================
(use-package helpful
  :bind (([remap describe-function] . helpful-callable)
         ([remap describe-variable] . helpful-variable)
         ([remap describe-key]      . helpful-key)
         ([remap describe-command]  . helpful-command)
         ([remap describe-symbol]   . helpful-symbol)))

;; ============================================================================
;; Project Management (Built-in project.el)
;; ============================================================================
(use-package project
  :ensure nil
  :config
  (setq project-list-file (expand-file-name "projects" ember-var-dir)
        project-vc-extra-root-markers
        '(".project" "Cargo.toml" "go.mod" "pyproject.toml"
          "package.json" "CMakeLists.txt" "Makefile"))
  (setq project-switch-commands
        '((project-find-file "Find file" ?f)
          (consult-ripgrep "Ripgrep" ?g)
          (magit-project-status "Magit" ?m)
          (project-dired "Dired" ?d)
          (ember/vterm-project "Vterm" ?t))))

;; ============================================================================
;; Window, Buffer & File Helper Commands
;; ============================================================================
(defun ember/split-vertical ()
  "Split window side-by-side and move focus to the right pane."
  (interactive)
  (select-window (split-window-right)))

(defun ember/split-horizontal ()
  "Split window top/bottom and move focus to the bottom pane."
  (interactive)
  (select-window (split-window-below)))

(defun ember/toggle-maximize-window ()
  "Toggle maximizing the current window within the frame."
  (interactive)
  (if (= 1 (length (window-list)))
      (jump-to-register '_)
    (window-configuration-to-register '_)
    (delete-other-windows)))

(defun ember/switch-to-previous-buffer ()
  "Toggle between the two most recently visited buffers."
  (interactive)
  (switch-to-buffer (other-buffer (current-buffer) 1)))

(defun ember/kill-this-buffer ()
  "Kill the current buffer immediately without prompting for buffer name."
  (interactive)
  (kill-buffer (current-buffer)))

(defun ember/kill-other-buffers ()
  "Kill all buffers except the current one and `*EMBER*'."
  (interactive)
  (let ((keep (list (current-buffer) (get-buffer "*EMBER*"))))
    (dolist (buf (buffer-list))
      (unless (or (memq buf keep)
                  (string-prefix-p " " (buffer-name buf)))
        (kill-buffer buf))))
  (message "Closed all other user buffers."))

(defun ember/copy-file-path ()
  "Copy the current buffer's file path (or `default-directory') to kill-ring."
  (interactive)
  (let ((path (or (buffer-file-name) default-directory)))
    (kill-new path)
    (message "Copied path: %s" path)))

(defun ember/rename-current-file ()
  "Rename the current buffer and its visited file."
  (interactive)
  (let ((old-name (buffer-file-name)))
    (unless old-name
      (user-error "Buffer is not visiting a file"))
    (let ((new-name (read-file-name "New file name: " (file-name-directory old-name))))
      (rename-file old-name new-name 1)
      (set-visited-file-name new-name t t)
      (message "Renamed to %s" new-name))))

(defun ember/delete-current-file ()
  "Delete the file visited by the current buffer and kill the buffer."
  (interactive)
  (let ((filename (buffer-file-name)))
    (unless filename
      (user-error "Buffer is not visiting a file"))
    (when (yes-or-no-p (format "Delete file %s? " filename))
      (delete-file filename t)
      (kill-buffer (current-buffer))
      (message "Deleted %s" filename))))

(defun ember/consult-find-files-in-dir ()
  "Find files in current directory using `consult-fd' or `project-find-file'."
  (interactive)
  (if (executable-find "fd")
      (consult-fd default-directory)
    (call-interactively #'find-file)))

(provide 'ember-navigation)
;;; ember-navigation.el ends here
