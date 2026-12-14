;;; ember-ui.el --- EMBER visual identity, theme, modeline, and dashboard -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures fonts (JetBrainsMono Nerd Font), custom `ember' theme,
;; doom-modeline, line numbers, delimiters, and the EMBER startup dashboard.

;;; Code:

;; ============================================================================
;; Theme & Typography
;; ============================================================================
(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))

(load-theme 'ember t)

(defvar ember-font-family "JetBrainsMono Nerd Font"
  "Primary monospace font matching Project EMBER Foot/Alacritty/Sway configs.")

(defvar ember-font-size 10.5
  "Default font size in points matching Foot and Alacritty.")

(defun ember--apply-fonts (&optional frame)
  "Apply Project EMBER fonts to FRAME (or current frame)."
  (when (display-graphic-p frame)
    (let ((font-spec (format "%s-%s" ember-font-family ember-font-size)))
      (when (find-font (font-spec :name ember-font-family) frame)
        (set-face-attribute 'default frame :font font-spec)
        (set-face-attribute 'fixed-pitch frame :font font-spec)
        (set-face-attribute 'variable-pitch frame :font font-spec)))))

(ember--apply-fonts)
(add-hook 'after-make-frame-functions #'ember--apply-fonts)

;; ============================================================================
;; Chrome, Line Numbers & Visual Guides
;; ============================================================================
(column-number-mode 1)
(global-hl-line-mode 1)

;; Disable hl-line in terminal / shell buffers where it interferes with cursor
(dolist (hook '(vterm-mode-hook term-mode-hook eshell-mode-hook shell-mode-hook))
  (add-hook hook (lambda () (setq-local global-hl-line-mode nil))))

(setq display-line-numbers-type 'relative
      display-line-numbers-width-start t)

(dolist (hook '(prog-mode-hook text-mode-hook conf-mode-hook))
  (add-hook hook #'display-line-numbers-mode))

;; Clean 1px window dividers between splits
(setq window-divider-default-places t
      window-divider-default-bottom-width 1
      window-divider-default-right-width 1)
(window-divider-mode 1)

;; ============================================================================
;; Icons, Modeline & Syntax Aids
;; ============================================================================
(use-package nerd-icons
  :demand t)

(use-package doom-modeline
  :init
  (setq doom-modeline-height 26
        doom-modeline-bar-width 3
        doom-modeline-icon t
        doom-modeline-major-mode-icon t
        doom-modeline-major-mode-color-icon t
        doom-modeline-buffer-state-icon t
        doom-modeline-buffer-modification-icon t
        doom-modeline-minor-modes nil
        doom-modeline-buffer-file-name-style 'truncate-upto-project
        doom-modeline-lsp t
        doom-modeline-modal t
        doom-modeline-modal-icon t
        doom-modeline-env-version nil)
  :config
  (doom-modeline-mode 1))

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package hl-todo
  :config
  (setq hl-todo-keyword-faces
        '(("TODO"  . "#ffb703")
          ("FIXME" . "#ff4d4d")
          ("BUG"   . "#d62828")
          ("HACK"  . "#e85d04")
          ("NOTE"  . "#a7c957")
          ("PERF"  . "#ff9e64")))
  (global-hl-todo-mode 1))

;; ============================================================================
;; Custom EMBER Startup Dashboard
;; ============================================================================
(defface ember-dashboard-logo
  '((t (:foreground "#e85d04" :weight bold)))
  "Face for the EMBER flame ASCII logo.")

(defface ember-dashboard-title
  '((t (:foreground "#ffb703" :weight bold :height 1.15)))
  "Face for EMBER dashboard title.")

(defface ember-dashboard-section
  '((t (:foreground "#ff7b29" :weight bold)))
  "Face for EMBER dashboard section headers.")

(defface ember-dashboard-key
  '((t (:foreground "#ffb703" :background "#241712" :weight bold)))
  "Face for EMBER dashboard shortcut badges.")

(defface ember-dashboard-muted
  '((t (:foreground "#8a7364")))
  "Face for muted metadata in the EMBER dashboard.")

(defvar ember-dashboard-mode-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "f") #'find-file)
    (define-key map (kbd "r") #'consult-recent-file)
    (define-key map (kbd "p") #'project-switch-project)
    (define-key map (kbd "g") #'magit-status)
    (define-key map (kbd "t") #'ember/vterm-toggle)
    (define-key map (kbd "d") #'dired-jump)
    (define-key map (kbd "a") #'org-agenda)
    (define-key map (kbd "c") #'ember/open-config)
    (define-key map (kbd "k") #'ember/open-keybindings-manual)
    (define-key map (kbd "R") #'ember-dashboard-refresh)
    (define-key map (kbd "q") #'quit-window)
    map)
  "Keymap for the EMBER dashboard buffer.")

(defun ember-dashboard-open-recent (index)
  "Open recent file at 1-based INDEX from `recentf-list'."
  (interactive "p")
  (let ((file (nth (1- index) recentf-list)))
    (if file
        (find-file file)
      (user-error "No recent file at slot %d" index))))

(dotimes (i 6)
  (let ((slot (1+ i)))
    (define-key ember-dashboard-mode-map (kbd (number-to-string slot))
      (lambda () (interactive) (ember-dashboard-open-recent slot)))))

(with-eval-after-load 'evil
  (evil-set-initial-state 'ember-dashboard-mode 'motion)
  (evil-define-key* 'motion ember-dashboard-mode-map
    (kbd "j") #'next-line
    (kbd "k") #'previous-line
    (kbd "f") #'find-file
    (kbd "r") #'consult-recent-file
    (kbd "p") #'project-switch-project
    (kbd "g") #'magit-status
    (kbd "t") #'ember/vterm-toggle
    (kbd "d") #'dired-jump
    (kbd "a") #'org-agenda
    (kbd "c") #'ember/open-config
    (kbd "K") #'ember/open-keybindings-manual
    (kbd "R") #'ember-dashboard-refresh
    (kbd "q") #'quit-window
    (kbd "1") (lambda () (interactive) (ember-dashboard-open-recent 1))
    (kbd "2") (lambda () (interactive) (ember-dashboard-open-recent 2))
    (kbd "3") (lambda () (interactive) (ember-dashboard-open-recent 3))
    (kbd "4") (lambda () (interactive) (ember-dashboard-open-recent 4))
    (kbd "5") (lambda () (interactive) (ember-dashboard-open-recent 5))
    (kbd "6") (lambda () (interactive) (ember-dashboard-open-recent 6))))

(define-derived-mode ember-dashboard-mode special-mode "EMBER"
  "Major mode for the Project EMBER startup dashboard."
  (setq-local buffer-read-only t
              cursor-type nil
              truncate-lines t)
  (display-line-numbers-mode -1)
  (hl-line-mode 1))

(defun ember--dashboard-insert-action (key label fn)
  "Insert a clickable & keyboard-accessible action button for KEY, LABEL, and FN."
  (insert "  ")
  (insert (propertize (format "[%s]" key) 'face 'ember-dashboard-key))
  (insert " ")
  (insert-text-button label
                      'action (lambda (_) (call-interactively fn))
                      'follow-link t
                      'face '(:foreground "#f3e5d8")
                      'help-echo (format "Run %s (%s)" fn key))
  (insert "\n"))

(defun ember--dashboard-git-summary ()
  "Return concise Git status line for `default-directory' if inside a repo."
  (when (and (executable-find "git")
             (locate-dominating-file default-directory ".git"))
    (let* ((branch (string-trim
                    (shell-command-to-string "git rev-parse --abbrev-ref HEAD 2>/dev/null")))
           (dirty (shell-command-to-string "git status --porcelain 2>/dev/null"))
           (changes (length (split-string dirty "\n" t))))
      (unless (string-empty-p branch)
        (format "repo: %s  |  branch: %s  |  %s"
                (file-name-nondirectory (directory-file-name
                                         (locate-dominating-file default-directory ".git")))
                branch
                (if (zerop changes)
                    "clean working tree"
                  (format "%d modified/untracked" changes)))))))

(defun ember-dashboard-render ()
  "Render the Project EMBER workstation dashboard into `*EMBER*'."
  (let ((buf (get-buffer-create "*EMBER*")))
    (with-current-buffer buf
      (let ((inhibit-read-only t))
        (erase-buffer)
        (insert "\n")
        (dolist (line '("          ▄▄               PROJECT EMBER // EMACS WORKSTATION"
                        "         ████              ────────────────────────────────────"
                        "        ██████             Operator : whos-muturi"
                        "       ████████            Host/WM  : Arch Linux x86_64 / Sway (Wayland)"
                        "      ████▀▀████           Engine   : GNU Emacs 31.1 (Native-Comp + Tree-Sitter)"
                        "     ████    ████          Font     : JetBrainsMono Nerd Font 10.5"
                        "    ██████  ██████         Leader   : SPC (Evil Normal/Visual/Motion)"
                        "   ████▀      ▀████"
                        "  ▀▀▀            ▀▀▀"))
          (insert "  " (propertize line 'face 'ember-dashboard-logo) "\n"))
        (insert "\n")
        (insert (propertize
                 (format "  // %s  |  Boot: %s  |  Packages: %d loaded\n"
                         (format-time-string "%A, %Y-%m-%d %H:%M")
                         (emacs-init-time "%.2fs")
                         (length package-activated-list))
                 'face 'ember-dashboard-muted))
        (when-let* ((git-info (ember--dashboard-git-summary)))
          (insert (propertize (format "  // Git: %s\n" git-info)
                              'face '(:foreground "#a7c957"))))
        (insert "\n")

        ;; Quick Actions
        (insert (propertize "  [ QUICK COMMANDS ]\n" 'face 'ember-dashboard-section))
        (ember--dashboard-insert-action "f" "Find File                (SPC f f)" #'find-file)
        (ember--dashboard-insert-action "r" "Recent Files             (SPC f r)" #'consult-recent-file)
        (ember--dashboard-insert-action "p" "Switch Project           (SPC p p)" #'project-switch-project)
        (ember--dashboard-insert-action "g" "Magit Git Status         (SPC g g)" #'magit-status)
        (ember--dashboard-insert-action "t" "Toggle Vterm Terminal    (SPC t t)" #'ember/vterm-toggle)
        (ember--dashboard-insert-action "d" "Dired File Manager       (SPC f d)" #'dired-jump)
        (ember--dashboard-insert-action "a" "Org Agenda               (SPC o a)" #'org-agenda)
        (ember--dashboard-insert-action "c" "Open EMBER Config        (SPC e c)" #'ember/open-config)
        (ember--dashboard-insert-action "k" "Keybindings Manual       (SPC e k)" #'ember/open-keybindings-manual)
        (insert "\n")

        ;; Recent Files
        (insert (propertize "  [ RECENT FILES ]\n" 'face 'ember-dashboard-section))
        (let ((files (seq-take recentf-list 6))
              (idx 1))
          (if (null files)
              (insert (propertize "  (No recent files recorded yet)\n" 'face 'ember-dashboard-muted))
            (dolist (file files)
              (insert "  ")
              (insert (propertize (format "[%d]" idx) 'face 'ember-dashboard-key))
              (insert " ")
              (let ((target file))
                (insert-text-button (abbreviate-file-name target)
                                    'action (lambda (_) (find-file target))
                                    'follow-link t
                                    'face '(:foreground "#e6cbb8")))
              (insert "\n")
              (setq idx (1+ idx)))))
        (insert "\n")

        ;; Known Projects
        (insert (propertize "  [ PROJECTS ]\n" 'face 'ember-dashboard-section))
        (require 'project)
        (let ((projects (seq-take (project-known-project-roots) 5)))
          (if (null projects)
              (insert (propertize "  (Open any Git repo with SPC p p to register projects)\n"
                                  'face 'ember-dashboard-muted))
            (dolist (proj projects)
              (insert "   -> ")
              (let ((target proj))
                (insert-text-button (abbreviate-file-name target)
                                    'action (lambda (_) (project-switch-project target))
                                    'follow-link t
                                    'face '(:foreground "#ff9e64")))
              (insert "\n"))))
        (insert "\n")

        ;; Shortcut Footer
        (insert (propertize
                 "  ─────────────────────────────────────────────────────────────────────────\n"
                 'face 'ember-dashboard-muted))
        (insert (propertize
                 "  SPC: Leader | SPC s g: Ripgrep | SPC b b: Buffers | SPC w /: Split | R: Refresh\n"
                 'face 'ember-dashboard-muted))
        (ember-dashboard-mode)
        (goto-char (point-min))
        (forward-line 14)))
    buf))

(defun ember-dashboard-open ()
  "Render and switch to the Project EMBER dashboard."
  (interactive)
  (switch-to-buffer (ember-dashboard-render)))

(defun ember-dashboard-refresh ()
  "Refresh the Project EMBER dashboard."
  (interactive)
  (ember-dashboard-render))

;; Show dashboard on startup only when Emacs starts without file arguments
(add-hook 'emacs-startup-hook
          (lambda ()
            (when (< (length command-line-args) 2)
              (ember-dashboard-open))))

(provide 'ember-ui)
;;; ember-ui.el ends here
