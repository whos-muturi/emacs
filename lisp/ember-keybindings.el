;;; ember-keybindings.el --- Which-key and General SPC leader hierarchy -*- lexical-binding: t; -*-

;;; Commentary:
;; Unified keyboard-first command architecture for Project EMBER Emacs.
;; Uses built-in `which-key' (Emacs 31.1) and `general.el' with SPC as the
;; primary leader in Normal/Visual/Motion states and M-SPC everywhere.

;;; Code:

;; ============================================================================
;; Which-Key (Built-in in Emacs 31.1)
;; ============================================================================
(use-package which-key
  :ensure nil
  :demand t
  :init
  (setq which-key-idle-delay 0.35
        which-key-idle-secondary-delay 0.05
        which-key-sort-order 'which-key-key-order-alpha
        which-key-side-window-location 'bottom
        which-key-side-window-max-height 0.28
        which-key-separator " -> "
        which-key-prefix-prefix "+"
        which-key-add-column-padding 2)
  :config
  (which-key-mode 1))

;; ============================================================================
;; General.el Leader Architecture
;; ============================================================================
(use-package general
  :demand t
  :config
  (general-evil-setup t)

  (general-create-definer ember/leader-def
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "M-SPC")

  ;; Top-level immediate actions
  (ember/leader-def
    "SPC" '(project-find-file :which-key "Find project file")
    "."   '(find-file :which-key "Find file")
    ","   '(consult-buffer :which-key "Switch buffer")
    ":"   '(execute-extended-command :which-key "M-x command")
    ";"   '(eval-expression :which-key "Eval expression")
    "/"   '(consult-ripgrep :which-key "Ripgrep search")
    "u"   '(universal-argument :which-key "Universal arg")
    "TAB" '(ember/switch-to-previous-buffer :which-key "Previous buffer"))

  ;; SPC f — Files
  (ember/leader-def
    "f"   '(:ignore t :which-key "Files")
    "f f" '(find-file :which-key "Find file")
    "f F" '(ember/consult-find-files-in-dir :which-key "Find file (fd)")
    "f r" '(consult-recent-file :which-key "Recent files")
    "f s" '(save-buffer :which-key "Save file")
    "f S" '(save-some-buffers :which-key "Save all files")
    "f d" '(dired-jump :which-key "Dired here")
    "f y" '(ember/copy-file-path :which-key "Copy file path")
    "f R" '(ember/rename-current-file :which-key "Rename file")
    "f D" '(ember/delete-current-file :which-key "Delete file"))

  ;; SPC p — Projects
  (ember/leader-def
    "p"   '(:ignore t :which-key "Projects")
    "p p" '(project-switch-project :which-key "Switch project")
    "p f" '(project-find-file :which-key "Project file")
    "p s" '(consult-ripgrep :which-key "Project ripgrep")
    "p b" '(consult-project-buffer :which-key "Project buffers")
    "p d" '(project-dired :which-key "Project Dired")
    "p c" '(ember/smart-compile :which-key "Compile project")
    "p t" '(ember/vterm-project :which-key "Project terminal")
    "p g" '(magit-project-status :which-key "Project Magit")
    "p k" '(project-kill-buffers :which-key "Kill project buffers"))

  ;; SPC b — Buffers
  (ember/leader-def
    "b"   '(:ignore t :which-key "Buffers")
    "b b" '(consult-buffer :which-key "Switch buffer")
    "b B" '(ibuffer :which-key "Ibuffer list")
    "b p" '(previous-buffer :which-key "Previous buffer")
    "b n" '(next-buffer :which-key "Next buffer")
    "b l" '(ember/switch-to-previous-buffer :which-key "Last buffer")
    "b k" '(ember/kill-this-buffer :which-key "Kill buffer")
    "b K" '(ember/kill-other-buffers :which-key "Kill other buffers")
    "b r" '(revert-buffer :which-key "Revert buffer")
    "b s" '(save-buffer :which-key "Save buffer")
    "b m" '(consult-bookmark :which-key "Bookmarks")
    "b d" '(ember-dashboard-open :which-key "EMBER dashboard"))

  ;; SPC w — Windows
  (ember/leader-def
    "w"   '(:ignore t :which-key "Windows")
    "w w" '(ace-window :which-key "Ace window")
    "w h" '(evil-window-left :which-key "Focus left")
    "w j" '(evil-window-down :which-key "Focus down")
    "w k" '(evil-window-up :which-key "Focus up")
    "w l" '(evil-window-right :which-key "Focus right")
    "w v" '(ember/split-vertical :which-key "Split vertical")
    "w /" '(ember/split-vertical :which-key "Split vertical")
    "w s" '(ember/split-horizontal :which-key "Split horizontal")
    "w -" '(ember/split-horizontal :which-key "Split horizontal")
    "w d" '(delete-window :which-key "Delete window")
    "w c" '(delete-window :which-key "Close window")
    "w o" '(delete-other-windows :which-key "Only this window")
    "w m" '(ember/toggle-maximize-window :which-key "Maximize toggle")
    "w =" '(balance-windows :which-key "Balance windows"))

  ;; SPC s — Search & Jump
  (ember/leader-def
    "s"   '(:ignore t :which-key "Search")
    "s s" '(consult-line :which-key "Search buffer lines")
    "s S" '(consult-line-multi :which-key "Search all buffers")
    "s g" '(consult-ripgrep :which-key "Ripgrep")
    "s f" '(consult-fd :which-key "Find files (fd)")
    "s i" '(consult-imenu :which-key "Buffer symbols (imenu)")
    "s I" '(consult-imenu-multi :which-key "All buffer symbols")
    "s o" '(consult-outline :which-key "Outline headings")
    "s j" '(avy-goto-char-timer :which-key "Avy jump")
    "s l" '(avy-goto-line :which-key "Avy line")
    "s c" '(evil-ex-nohighlight :which-key "Clear highlights"))

  ;; SPC g — Git
  (ember/leader-def
    "g"   '(:ignore t :which-key "Git")
    "g g" '(magit-status :which-key "Magit status")
    "g d" '(magit-dispatch :which-key "Magit dispatch")
    "g f" '(magit-file-dispatch :which-key "Magit file actions")
    "g b" '(magit-blame-addition :which-key "Git blame")
    "g l" '(magit-log-buffer-file :which-key "File log")
    "g L" '(magit-log-current :which-key "Branch log")
    "g t" '(git-timemachine :which-key "Git timemachine")
    "g n" '(diff-hl-next-hunk :which-key "Next hunk")
    "g p" '(diff-hl-previous-hunk :which-key "Prev hunk")
    "g r" '(diff-hl-revert-hunk :which-key "Revert hunk")
    "g s" '(diff-hl-stage-current-hunk :which-key "Stage hunk"))

  ;; SPC c — Code & LSP
  (ember/leader-def
    "c"   '(:ignore t :which-key "Code")
    "c d" '(xref-find-definitions :which-key "Go to definition")
    "c r" '(xref-find-references :which-key "Find references")
    "c R" '(eglot-rename :which-key "LSP rename")
    "c a" '(eglot-code-actions :which-key "Code actions")
    "c f" '(ember/format-buffer :which-key "Format buffer")
    "c F" '(apheleia-mode :which-key "Toggle format-on-save")
    "c s" '(consult-eglot-symbols :which-key "Workspace symbols")
    "c k" '(eldoc-doc-buffer :which-key "Hover documentation")
    "c x" '(consult-flymake :which-key "Diagnostics list")
    "c n" '(flymake-goto-next-error :which-key "Next diagnostic")
    "c p" '(flymake-goto-prev-error :which-key "Prev diagnostic")
    "c c" '(ember/smart-compile :which-key "Smart compile")
    "c C" '(recompile :which-key "Recompile")
    "c l" '(eglot :which-key "Start Eglot LSP")
    "c h" '(eglot-inlay-hints-mode :which-key "Toggle inlay hints")
    "c o" '(ff-find-other-file :which-key "Header/Source toggle"))

  ;; SPC d — Development & SysAdmin Tools
  (ember/leader-def
    "d"   '(:ignore t :which-key "DevTools")
    "d p" '(proced :which-key "Process manager")
    "d l" '(ember/view-log-file :which-key "Inspect log file")
    "d t" '(ember/treesit-install-missing-grammars :which-key "Install TS grammars")
    "d s" '(yas-insert-snippet :which-key "Insert snippet")
    "d e" '(flymake-show-buffer-diagnostics :which-key "Buffer diagnostics")
    "d E" '(flymake-show-project-diagnostics :which-key "Project diagnostics")
    "d m" '(ember/man-at-point :which-key "Man page at point"))

  ;; SPC t — Terminal & View Toggles
  (ember/leader-def
    "t"   '(:ignore t :which-key "Terminal/Toggle")
    "t t" '(ember/vterm-toggle :which-key "Toggle Vterm")
    "t p" '(ember/vterm-project :which-key "Project Vterm")
    "t h" '(ember/vterm-here :which-key "New Vterm here")
    "t e" '(eshell :which-key "Eshell")
    "t x" '(ember/open-external-terminal :which-key "External Foot/Alacritty")
    "t l" '(display-line-numbers-mode :which-key "Toggle line numbers")
    "t w" '(toggle-truncate-lines :which-key "Toggle line wrap")
    "t z" '(ember/toggle-zen-writing :which-key "Toggle Zen prose"))

  ;; SPC o — Open / Org / Productivity
  (ember/leader-def
    "o"   '(:ignore t :which-key "Org/Open")
    "o a" '(org-agenda :which-key "Org Agenda")
    "o c" '(org-capture :which-key "Org Capture")
    "o i" '(ember/open-org-inbox :which-key "Open inbox.org")
    "o n" '(ember/open-org-notes :which-key "Open notes.org")
    "o d" '(dired-jump :which-key "Dired here")
    "o r" '(consult-register :which-key "Registers")
    "o R" '(consult-register-store :which-key "Store register")
    "o b" '(consult-bookmark :which-key "Bookmarks")
    "o B" '(bookmark-set :which-key "Set bookmark")
    "o s" '(ember/session-save :which-key "Save session")
    "o L" '(ember/session-restore :which-key "Restore session"))

  ;; SPC e — Emacs Configuration
  (ember/leader-def
    "e"   '(:ignore t :which-key "Emacs")
    "e c" '(ember/open-config :which-key "Browse ~/.emacs.d")
    "e i" '(ember/open-init :which-key "Open init.el")
    "e r" '(ember/reload-config :which-key "Reload config")
    "e k" '(ember/open-keybindings-manual :which-key "Keybindings manual")
    "e l" '(ember/open-learning-roadmap :which-key "Learning roadmap")
    "e p" '(list-packages :which-key "Packages")
    "e t" '(consult-theme :which-key "Switch theme")
    "e q" '(save-buffers-kill-terminal :which-key "Quit Emacs"))

  ;; SPC h — Help & Documentation
  (ember/leader-def
    "h"   '(:ignore t :which-key "Help")
    "h f" '(helpful-callable :which-key "Describe function")
    "h v" '(helpful-variable :which-key "Describe variable")
    "h k" '(helpful-key :which-key "Describe key")
    "h c" '(helpful-command :which-key "Describe command")
    "h s" '(helpful-symbol :which-key "Describe symbol")
    "h b" '(embark-bindings :which-key "Keybindings (Embark)")
    "h m" '(man :which-key "Man page")
    "h i" '(info :which-key "Info manual")
    "h w" '(which-key-show-top-level :which-key "Show SPC bindings"))

  ;; ==========================================================================
  ;; Direct Evil Motion / Normal Shortcuts
  ;; ==========================================================================
  (general-define-key
   :states '(normal motion)
   "g d" #'xref-find-definitions
   "g r" #'xref-find-references
   "g s" #'avy-goto-char-timer
   "[ d" #'flymake-goto-prev-error
   "] d" #'flymake-goto-next-error
   "[ h" #'diff-hl-previous-hunk
   "] h" #'diff-hl-next-hunk)

  (general-define-key
   :states 'normal
   :keymaps 'prog-mode-map
   "K" #'eldoc-doc-buffer))

;; ============================================================================
;; Programmatic Binding Introspection Helper
;; ============================================================================
(defun ember/verify-leader-bindings ()
  "Return a deduplicated list of (KEY . COMMAND) for active `SPC' leader bindings."
  (with-temp-buffer
    (evil-local-mode 1)
    (evil-normal-state)
    (let ((results nil)
          (prefixes '("" "f " "p " "b " "w " "s " "g " "c " "d " "t " "o " "e " "h ")))
      (dolist (pfx prefixes)
        (let* ((keyseq (kbd (string-trim-right (concat "SPC " pfx))))
               (map (key-binding keyseq)))
          (when (keymapp map)
            (map-keymap
             (lambda (ev def)
               (let ((key-str (concat "SPC " pfx (single-key-description ev))))
                 (when (and def (not (keymapp def))
                            (not (assoc key-str results)))
                   (push (cons key-str def) results))))
             map))))
      (nreverse results))))

(provide 'ember-keybindings)
;;; ember-keybindings.el ends here
