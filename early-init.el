;;; early-init.el --- Project EMBER Emacs Early Initialization -*- lexical-binding: t; -*-

;;; Commentary:
;; Runs before package initialization and GUI frame creation.
;; Optimized for GNU Emacs 31.1 on Arch Linux / Sway / Intel Core i3-2100.
;; Design inspired by Doom Emacs and Purcell's emacs.d startup discipline.

;;; Code:

;; 1. Maximize GC threshold and disable file-name handlers during startup
(defvar ember--default-file-name-handler-alist file-name-handler-alist
  "Backup of `file-name-handler-alist' restored after startup.")

(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6
      file-name-handler-alist nil)

;; 2. Prevent premature package initialization (handled in ember-core.el)
(setq package-enable-at-startup nil
      load-prefer-newer t)

;; 3. Native compilation hygiene (Emacs 31.1 AOT/JIT)
(when (featurep 'native-compile)
  (setq native-comp-async-report-warning-levels 'silent
        native-comp-jit-compilation t))

;; 4. Increase process read chunk size for LSP / Eglot / Magit throughput
(setq read-process-output-max (* 1024 1024))

;; 5. Disable unnecessary GUI chrome BEFORE first frame renders (zero flicker)
(setq inhibit-startup-screen t
      inhibit-startup-echo-area-message user-login-name
      inhibit-startup-buffer-menu t
      frame-inhibit-implied-resize t
      frame-resize-pixelwise t
      use-dialog-box nil
      use-file-dialog nil)

(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)
(push '(horizontal-scroll-bars . nil) default-frame-alist)
(push '(background-color . "#120c0a") default-frame-alist)
(push '(foreground-color . "#f3e5d8") default-frame-alist)
(push '(font . "JetBrainsMono Nerd Font-10.5") default-frame-alist)

(when (fboundp 'menu-bar-mode) (menu-bar-mode -1))
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(when (fboundp 'tooltip-mode) (tooltip-mode -1))

;; 6. Restore runtime GC and file-name-handler-alist after startup
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq file-name-handler-alist ember--default-file-name-handler-alist
                  gc-cons-threshold (* 32 1024 1024)
                  gc-cons-percentage 0.1)))

;; Run GC quietly when Emacs loses window focus
(add-function :after after-focus-change-function
              (lambda ()
                (unless (frame-focus-state)
                  (garbage-collect))))

(provide 'early-init)
;;; early-init.el ends here
