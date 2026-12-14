;;; ember-core.el --- Core settings, packages, and EMBER desktop integration -*- lexical-binding: t; -*-

;;; Commentary:
;; Foundational Emacs behavior, package management (ELPA + MELPA),
;; directory hygiene (~/.emacs.d/var), and Sway/Wayland desktop integration.

;;; Code:

(require 'package)

(setq package-quickstart t
      package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))

(setq package-archive-priorities
      '(("gnu"    . 3)
        ("nongnu" . 2)
        ("melpa"  . 1)))

(unless package--initialized
  (package-initialize))

(require 'use-package)
(setq use-package-always-ensure nil
      use-package-expand-minimally t)

;; ============================================================================
;; Directory Hygiene (~/.emacs.d/var/)
;; ============================================================================
(defvar ember-var-dir (expand-file-name "var/" user-emacs-directory)
  "Directory for volatile Emacs state, backups, auto-saves, and history.")

(make-directory ember-var-dir t)
(make-directory (expand-file-name "backup/" ember-var-dir) t)
(make-directory (expand-file-name "auto-save/" ember-var-dir) t)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file 'noerror 'nomessage))

(setq backup-directory-alist `(("." . ,(expand-file-name "backup/" ember-var-dir)))
      auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-save/" ember-var-dir) t))
      auto-save-list-file-prefix (expand-file-name "auto-save/.saves-" ember-var-dir)
      backup-by-copying t
      delete-old-versions t
      kept-new-versions 6
      kept-old-versions 2
      version-control t
      create-lockfiles nil)

;; ============================================================================
;; User Identity & Encoding
;; ============================================================================
(setq user-full-name "whos-muturi"
      user-mail-address "johnsonmuturi3@gmail.com")

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)

;; ============================================================================
;; Core Editing & Performance Defaults
;; ============================================================================
(setq-default indent-tabs-mode nil
              tab-width 4
              fill-column 88
              require-final-newline t
              sentence-end-double-space nil
              truncate-lines nil)

(setq ring-bell-function #'ignore
      use-short-answers t
      confirm-kill-emacs #'y-or-n-p
      vc-follow-symlinks t
      find-file-visit-truename t
      large-file-warning-threshold (* 20 1024 1024)
      scroll-margin 4
      scroll-conservatively 101
      scroll-preserve-screen-position t
      mouse-wheel-scroll-amount '(3 ((shift) . 1))
      mouse-wheel-progressive-speed nil
      uniquify-buffer-name-style 'forward
      uniquify-separator "/"
      save-interprogram-paste-before-kill t
      select-enable-clipboard t
      select-enable-primary nil)

;; Built-in quality-of-life global modes
(global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)
(delete-selection-mode 1)
(electric-pair-mode 1)
(show-paren-mode 1)
(setq show-paren-delay 0.05)
(repeat-mode 1)
(when (fboundp 'pixel-scroll-precision-mode)
  (pixel-scroll-precision-mode 1))

;; State persistence
(setq savehist-file (expand-file-name "savehist" ember-var-dir)
      history-length 500
      savehist-additional-variables '(search-ring regexp-search-ring kill-ring))
(savehist-mode 1)

(setq save-place-file (expand-file-name "saveplace" ember-var-dir))
(save-place-mode 1)

(setq recentf-save-file (expand-file-name "recentf" ember-var-dir)
      recentf-max-saved-items 200
      recentf-max-menu-items 25
      recentf-exclude '("/tmp/" "/ssh:" "\\.?cache" "eln-cache" "/elpa/" "COMMIT_EDITMSG"))
(recentf-mode 1)

;; ============================================================================
;; Wayland / Sway / Project EMBER Desktop Integration
;; ============================================================================
;; When running Emacs inside Foot or Alacritty (-nw) on Sway/Wayland, bridge
;; kill-ring to wl-copy/wl-paste so clipboard works seamlessly across apps.
(defvar ember--wl-copy-process nil
  "Active wl-copy background process for Wayland terminal clipboard.")

(defun ember--wl-copy (text)
  "Copy TEXT to the Wayland clipboard using wl-copy."
  (setq ember--wl-copy-process
        (make-process :name "wl-copy"
                      :buffer nil
                      :command '("wl-copy" "-f" "-n")
                      :connection-type 'pipe
                      :noquery t))
  (process-send-string ember--wl-copy-process text)
  (process-send-eof ember--wl-copy-process))

(defun ember--wl-paste ()
  "Paste text from the Wayland clipboard using wl-paste."
  (if (and ember--wl-copy-process (process-live-p ember--wl-copy-process))
      nil
    (let ((output (shell-command-to-string "wl-paste -n 2>/dev/null | tr -d '\\r'")))
      (unless (string-empty-p output) output))))

(when (and (not (display-graphic-p))
           (getenv "WAYLAND_DISPLAY")
           (executable-find "wl-copy")
           (executable-find "wl-paste"))
  (setq interprogram-cut-function #'ember--wl-copy
        interprogram-paste-function #'ember--wl-paste))

;; Desktop notifications (integrates with Mako under Sway)
(defun ember/notify (title body &optional urgency)
  "Send a desktop notification with TITLE, BODY, and URGENCY (`low', `normal', `critical')."
  (cond
   ((and (fboundp 'notifications-notify) (getenv "DBUS_SESSION_BUS_ADDRESS"))
    (ignore-errors
      (require 'notifications)
      (notifications-notify :title title
                            :body body
                            :urgency (or urgency 'normal)
                            :app-name "EMBER Emacs")))
   ((executable-find "notify-send")
    (start-process "ember-notify" nil "notify-send"
                   "-a" "EMBER Emacs"
                   "-u" (symbol-name (or urgency 'normal))
                   title body))))

;; ============================================================================
;; Core Configuration & Utility Commands
;; ============================================================================
(defun ember/open-config ()
  "Browse and open a file inside ~/.emacs.d/."
  (interactive)
  (let ((default-directory user-emacs-directory))
    (call-interactively #'find-file)))

(defun ember/open-init ()
  "Open ~/.emacs.d/init.el."
  (interactive)
  (find-file (expand-file-name "init.el" user-emacs-directory)))

(defun ember/open-keybindings-manual ()
  "Open ~/.emacs.d/EMBER-KEYBINDINGS.md."
  (interactive)
  (find-file (expand-file-name "EMBER-KEYBINDINGS.md" user-emacs-directory)))

(defun ember/open-learning-roadmap ()
  "Open ~/.emacs.d/EMBER-LEARNING-ROADMAP.md."
  (interactive)
  (find-file (expand-file-name "EMBER-LEARNING-ROADMAP.md" user-emacs-directory)))

(defun ember/reload-config ()
  "Reload ~/.emacs.d/init.el and report status."
  (interactive)
  (load-file (expand-file-name "init.el" user-emacs-directory))
  (message "EMBER configuration reloaded."))

(defun ember/open-external-terminal ()
  "Launch Foot (or Alacritty) in the current `default-directory'."
  (interactive)
  (let ((term (or (executable-find "foot")
                  (executable-find "alacritty"))))
    (if term
        (start-process "ember-term" nil term)
      (user-error "Neither foot nor alacritty found in PATH"))))

(defun ember/install-packages ()
  "Refresh package archives and install missing EMBER packages."
  (interactive)
  (package-refresh-contents)
  (dolist (pkg package-selected-packages)
    (unless (package-installed-p pkg)
      (package-install pkg)))
  (message "EMBER package sync complete."))

;; Start Emacs server when running GUI so emacsclient connects instantaneously
(require 'server)
(when (and (display-graphic-p) (not (server-running-p)))
  (server-start))

(provide 'ember-core)
;;; ember-core.el ends here
