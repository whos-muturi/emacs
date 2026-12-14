;;; init.el --- Project EMBER GNU Emacs Entry Point -*- lexical-binding: t; -*-

;;; Commentary:
;; Modular GNU Emacs 31.1 configuration for Project EMBER
;; (Arch Linux x86_64 / Sway / Wayland / JetBrainsMono Nerd Font).
;;
;; Module load order:
;;   1. ember-core         Package management, hygiene, Wayland/Sway helpers
;;   2. ember-ui           EMBER theme, fonts, modeline, startup dashboard
;;   3. ember-evil         Vim modal editing (Evil + Collection + Surround + Commentary)
;;   4. ember-completion   Vertico, Orderless, Marginalia, Consult, Embark, Corfu, Cape
;;   5. ember-navigation   Avy, Ace-window, Helpful, Project.el, window/buffer helpers
;;   6. ember-development  Tree-sitter, Eglot, Flymake, Yasnippet, Apheleia, Compile
;;   7. ember-languages    Language configs (C/C++/Py/JS/TS/Lua/Bash/Go/Rust/Java/SQL/Web)
;;   8. ember-git          Magit, Diff-hl, Git-timemachine
;;   9. ember-terminal     Vterm, Eshell, TRAMP SSH, Man/Info
;;  10. ember-dired        Dired, Dired-x, Diredfl, Nerd-icons-dired, Wdired
;;  11. ember-org          Org mode, Agenda, Capture, Babel, Org-modern, PDF reading
;;  12. ember-productivity Bookmarks, registers, sessions, proced, logs
;;  13. ember-keybindings  Which-key + General SPC leader hierarchy

;;; Code:

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'ember-core)
(require 'ember-ui)
(require 'ember-evil)
(require 'ember-completion)
(require 'ember-navigation)
(require 'ember-development)
(require 'ember-languages)
(require 'ember-git)
(require 'ember-terminal)
(require 'ember-dired)
(require 'ember-org)
(require 'ember-productivity)
(require 'ember-keybindings)

(provide 'init)
;;; init.el ends here
