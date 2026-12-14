;;; ember-theme.el --- Project EMBER dark espresso & burnt-orange theme -*- lexical-binding: t; -*-

;;; Commentary:
;; Custom theme crafted to match the Project EMBER desktop ecosystem:
;; Sway, Waybar, Foot, Alacritty, Wofi, Mako, and btop.
;;
;; Core Palette:
;;   Background:           #120c0a
;;   Secondary Background: #100b09
;;   Elevated Surface:     #1c120e
;;   Orange Accent:        #e85d04
;;   Amber Highlight:      #f48c06
;;   Crimson Red:          #d62828
;;   Foreground:           #f3e5d8

;;; Code:

(deftheme ember
  "Project EMBER: Dark espresso, burnt orange, amber, and crimson theme.")

(let ((class '((class color) (min-colors 89)))
      ;; Core EMBER surfaces & foregrounds
      (bg            "#120c0a")
      (bg-alt        "#100b09")
      (bg-elevated   "#1c120e")
      (bg-surface    "#241712")
      (bg-subtle     "#2b1810")
      (bg-selection  "#5c2e14")
      (bg-hover      "#3b1d0e")
      (fg            "#f3e5d8")
      (fg-bright     "#fff3e6")
      (fg-soft       "#e6cbb8")
      (fg-dim        "#b89f8d")
      (fg-muted      "#8a7364")
      (fg-dark       "#6e5041")
      ;; EMBER accents (aligned with Foot / Alacritty / Waybar)
      (orange        "#e85d04")
      (orange-bright "#ff7b29")
      (amber         "#f48c06")
      (amber-bright  "#ffb703")
      (peach         "#d97742")
      (peach-bright  "#ff9e64")
      (red           "#d62828")
      (red-bright    "#ff4d4d")
      (red-bg        "#2a0c0c")
      (green         "#90a955")
      (green-bright  "#a7c957")
      (green-bg      "#1a2210")
      (crimson       "#ba3b46")
      (crimson-bright "#e05a67")
      (gold-bg       "#291c0b"))

  (custom-theme-set-faces
   'ember

   ;; =========================================================================
   ;; Basic & UI Faces
   ;; =========================================================================
   `(default ((,class (:background ,bg :foreground ,fg))))
   `(cursor ((,class (:background ,orange-bright :foreground ,bg))))
   `(fringe ((,class (:background ,bg :foreground ,fg-dark))))
   `(region ((,class (:background ,bg-selection :foreground ,fg-bright :extend t))))
   `(secondary-selection ((,class (:background ,bg-hover :extend t))))
   `(highlight ((,class (:background ,bg-hover :foreground ,fg-bright))))
   `(hl-line ((,class (:background ,bg-elevated :extend t))))
   `(vertical-border ((,class (:foreground ,bg-subtle))))
   `(window-divider ((,class (:foreground ,bg-subtle))))
   `(window-divider-first-pixel ((,class (:foreground ,bg-subtle))))
   `(window-divider-last-pixel ((,class (:foreground ,bg-subtle))))
   `(shadow ((,class (:foreground ,fg-muted))))
   `(minibuffer-prompt ((,class (:foreground ,orange-bright :weight bold))))
   `(link ((,class (:foreground ,amber-bright :underline t))))
   `(link-visited ((,class (:foreground ,peach :underline t))))
   `(error ((,class (:foreground ,red-bright :weight bold))))
   `(warning ((,class (:foreground ,amber-bright :weight bold))))
   `(success ((,class (:foreground ,green-bright :weight bold))))
   `(trailing-whitespace ((,class (:background ,red-bg :underline (:color ,red :style wave)))))
   `(escape-glyph ((,class (:foreground ,peach-bright))))
   `(homoglyph ((,class (:foreground ,red-bright))))

   ;; Search & Match
   `(match ((,class (:background ,bg-selection :foreground ,amber-bright :weight bold))))
   `(isearch ((,class (:background ,orange :foreground ,bg :weight bold))))
   `(isearch-fail ((,class (:background ,red-bg :foreground ,red-bright :weight bold))))
   `(lazy-highlight ((,class (:background ,bg-hover :foreground ,amber-bright))))
   `(query-replace ((,class (:inherit isearch))))

   ;; Line numbers
   `(line-number ((,class (:background ,bg :foreground ,fg-dark))))
   `(line-number-current-line ((,class (:background ,bg-elevated :foreground ,orange-bright :weight bold))))

   ;; Mode-line, Header-line & Tab-bar
   `(mode-line ((,class (:background ,bg-elevated :foreground ,fg :box (:line-width 1 :color ,bg-selection)))))
   `(mode-line-inactive ((,class (:background ,bg-alt :foreground ,fg-muted :box (:line-width 1 :color ,bg-subtle)))))
   `(mode-line-highlight ((,class (:foreground ,orange-bright :weight bold))))
   `(mode-line-emphasis ((,class (:foreground ,amber-bright :weight bold))))
   `(header-line ((,class (:background ,bg-alt :foreground ,fg-soft :box (:line-width 1 :color ,bg-subtle)))))
   `(tab-bar ((,class (:background ,bg-alt :foreground ,fg-dim))))
   `(tab-bar-tab ((,class (:background ,bg-elevated :foreground ,orange-bright :weight bold :box (:line-width 1 :color ,orange)))))
   `(tab-bar-tab-inactive ((,class (:background ,bg-alt :foreground ,fg-muted))))

   ;; Popups / Tooltips
   `(tooltip ((,class (:background ,bg-elevated :foreground ,fg))))

   ;; =========================================================================
   ;; Font-Lock (Syntax Highlighting)
   ;; =========================================================================
   `(font-lock-builtin-face ((,class (:foreground ,crimson-bright :weight semi-bold))))
   `(font-lock-comment-face ((,class (:foreground ,fg-muted :slant italic))))
   `(font-lock-comment-delimiter-face ((,class (:foreground ,fg-dark :slant italic))))
   `(font-lock-constant-face ((,class (:foreground ,amber-bright))))
   `(font-lock-doc-face ((,class (:foreground ,fg-dim :slant italic))))
   `(font-lock-function-name-face ((,class (:foreground ,amber :weight semi-bold))))
   `(font-lock-function-call-face ((,class (:foreground ,amber))))
   `(font-lock-keyword-face ((,class (:foreground ,orange :weight bold))))
   `(font-lock-negation-char-face ((,class (:foreground ,red-bright :weight bold))))
   `(font-lock-number-face ((,class (:foreground ,amber-bright))))
   `(font-lock-operator-face ((,class (:foreground ,peach-bright))))
   `(font-lock-preprocessor-face ((,class (:foreground ,crimson-bright))))
   `(font-lock-property-name-face ((,class (:foreground ,fg-soft))))
   `(font-lock-property-use-face ((,class (:foreground ,fg-soft))))
   `(font-lock-punctuation-face ((,class (:foreground ,fg-dim))))
   `(font-lock-regexp-grouping-backslash ((,class (:foreground ,orange-bright :weight bold))))
   `(font-lock-regexp-grouping-construct ((,class (:foreground ,amber-bright :weight bold))))
   `(font-lock-string-face ((,class (:foreground ,green-bright))))
   `(font-lock-type-face ((,class (:foreground ,peach :weight semi-bold))))
   `(font-lock-variable-name-face ((,class (:foreground ,fg-bright))))
   `(font-lock-variable-use-face ((,class (:foreground ,fg))))
   `(font-lock-warning-face ((,class (:foreground ,red-bright :weight bold))))

   ;; Delimiters
   `(show-paren-match ((,class (:background ,bg-selection :foreground ,amber-bright :weight bold))))
   `(show-paren-mismatch ((,class (:background ,red :foreground ,fg-bright :weight bold))))
   `(rainbow-delimiters-depth-1-face ((,class (:foreground ,orange-bright))))
   `(rainbow-delimiters-depth-2-face ((,class (:foreground ,amber-bright))))
   `(rainbow-delimiters-depth-3-face ((,class (:foreground ,green-bright))))
   `(rainbow-delimiters-depth-4-face ((,class (:foreground ,peach-bright))))
   `(rainbow-delimiters-depth-5-face ((,class (:foreground ,crimson-bright))))
   `(rainbow-delimiters-depth-6-face ((,class (:foreground ,fg-soft))))
   `(rainbow-delimiters-depth-7-face ((,class (:foreground ,orange))))
   `(rainbow-delimiters-depth-8-face ((,class (:foreground ,amber))))
   `(rainbow-delimiters-depth-9-face ((,class (:foreground ,green))))
   `(rainbow-delimiters-unmatched-face ((,class (:foreground ,red-bright :weight bold))))

   ;; =========================================================================
   ;; Completion (Vertico, Orderless, Marginalia, Consult, Corfu)
   ;; =========================================================================
   `(completions-common-part ((,class (:foreground ,orange-bright :weight bold))))
   `(completions-first-difference ((,class (:foreground ,amber-bright :weight bold))))
   `(vertico-current ((,class (:background ,bg-selection :foreground ,fg-bright :weight bold :extend t))))
   `(vertico-group-title ((,class (:foreground ,orange :weight bold :slant italic))))
   `(vertico-group-separator ((,class (:foreground ,bg-subtle :strike-through t))))
   `(orderless-match-face-0 ((,class (:foreground ,orange-bright :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,amber-bright :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,green-bright :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,crimson-bright :weight bold))))
   `(marginalia-documentation ((,class (:foreground ,fg-dim :slant italic))))
   `(marginalia-key ((,class (:foreground ,amber))))
   `(marginalia-date ((,class (:foreground ,peach))))
   `(marginalia-size ((,class (:foreground ,fg-muted))))
   `(consult-file ((,class (:foreground ,fg))))
   `(consult-grep-context ((,class (:foreground ,fg-dim))))
   `(consult-line-number ((,class (:foreground ,orange))))
   `(consult-preview-line ((,class (:background ,bg-hover :extend t))))
   `(consult-preview-match ((,class (:background ,bg-selection :foreground ,amber-bright :weight bold))))
   `(corfu-default ((,class (:background ,bg-elevated :foreground ,fg))))
   `(corfu-current ((,class (:background ,bg-selection :foreground ,fg-bright :weight bold))))
   `(corfu-bar ((,class (:background ,orange))))
   `(corfu-border ((,class (:background ,bg-selection))))
   `(corfu-annotations ((,class (:foreground ,fg-dim :slant italic))))
   `(corfu-deprecated ((,class (:foreground ,fg-muted :strike-through t))))
   `(corfu-popupinfo ((,class (:background ,bg-surface :foreground ,fg-soft))))

   ;; =========================================================================
   ;; Which-key, Avy, Ace-window, Helpful, Doom-modeline
   ;; =========================================================================
   `(which-key-key-face ((,class (:foreground ,orange-bright :weight bold))))
   `(which-key-separator-face ((,class (:foreground ,fg-dark))))
   `(which-key-group-description-face ((,class (:foreground ,amber-bright :weight bold))))
   `(which-key-command-description-face ((,class (:foreground ,fg))))
   `(which-key-local-map-description-face ((,class (:foreground ,green-bright))))
   `(avy-lead-face ((,class (:background ,orange :foreground ,bg :weight bold))))
   `(avy-lead-face-0 ((,class (:background ,amber :foreground ,bg :weight bold))))
   `(avy-lead-face-1 ((,class (:background ,crimson :foreground ,fg-bright :weight bold))))
   `(avy-lead-face-2 ((,class (:background ,green :foreground ,bg :weight bold))))
   `(aw-leading-char-face ((,class (:background ,orange :foreground ,bg :weight bold :height 1.8))))
   `(helpful-heading ((,class (:foreground ,orange-bright :weight bold :height 1.15))))

   `(doom-modeline-bar ((,class (:background ,orange))))
   `(doom-modeline-bar-inactive ((,class (:background ,bg-subtle))))
   `(doom-modeline-buffer-file ((,class (:foreground ,fg-bright :weight bold))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,amber-bright :weight bold))))
   `(doom-modeline-buffer-path ((,class (:foreground ,fg-dim))))
   `(doom-modeline-project-dir ((,class (:foreground ,orange-bright :weight bold))))
   `(doom-modeline-info ((,class (:foreground ,green-bright))))
   `(doom-modeline-warning ((,class (:foreground ,amber-bright :weight bold))))
   `(doom-modeline-urgent ((,class (:foreground ,red-bright :weight bold))))
   `(doom-modeline-evil-normal-state ((,class (:foreground ,orange-bright :weight bold))))
   `(doom-modeline-evil-insert-state ((,class (:foreground ,green-bright :weight bold))))
   `(doom-modeline-evil-visual-state ((,class (:foreground ,amber-bright :weight bold))))
   `(doom-modeline-evil-motion-state ((,class (:foreground ,peach-bright :weight bold))))
   `(doom-modeline-evil-operator-state ((,class (:foreground ,crimson-bright :weight bold))))
   `(doom-modeline-evil-replace-state ((,class (:foreground ,red-bright :weight bold))))
   `(doom-modeline-evil-emacs-state ((,class (:foreground ,fg-soft :weight bold))))

   ;; =========================================================================
   ;; Diagnostics, LSP (Eglot), Diff & Git (Magit / Diff-hl)
   ;; =========================================================================
   `(flymake-error ((,class (:underline (:style wave :color ,red-bright)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,amber-bright)))))
   `(flymake-note ((,class (:underline (:style wave :color ,green-bright)))))
   `(eglot-highlight-symbol-face ((,class (:background ,bg-hover :weight bold))))
   `(eglot-diagnostic-tag-unnecessary-face ((,class (:foreground ,fg-muted :slant italic))))

   `(diff-added ((,class (:background ,green-bg :foreground ,green-bright))))
   `(diff-removed ((,class (:background ,red-bg :foreground ,red-bright))))
   `(diff-changed ((,class (:background ,gold-bg :foreground ,amber-bright))))
   `(diff-header ((,class (:background ,bg-elevated :foreground ,orange-bright :weight bold))))
   `(diff-file-header ((,class (:background ,bg-surface :foreground ,fg-bright :weight bold))))
   `(diff-hunk-header ((,class (:background ,bg-hover :foreground ,amber))))

   `(diff-hl-insert ((,class (:background ,green :foreground ,green))))
   `(diff-hl-delete ((,class (:background ,red :foreground ,red))))
   `(diff-hl-change ((,class (:background ,amber :foreground ,amber))))

   `(magit-section-heading ((,class (:foreground ,orange-bright :weight bold))))
   `(magit-section-highlight ((,class (:background ,bg-elevated :extend t))))
   `(magit-branch-local ((,class (:foreground ,amber-bright :weight bold))))
   `(magit-branch-remote ((,class (:foreground ,green-bright :weight bold))))
   `(magit-branch-current ((,class (:foreground ,orange-bright :box 1 :weight bold))))
   `(magit-diff-added ((,class (:background ,green-bg :foreground ,green))))
   `(magit-diff-added-highlight ((,class (:background ,green-bg :foreground ,green-bright))))
   `(magit-diff-removed ((,class (:background ,red-bg :foreground ,red))))
   `(magit-diff-removed-highlight ((,class (:background ,red-bg :foreground ,red-bright))))
   `(magit-diff-context ((,class (:foreground ,fg-dim))))
   `(magit-diff-context-highlight ((,class (:background ,bg-elevated :foreground ,fg))))
   `(magit-diff-hunk-heading ((,class (:background ,bg-elevated :foreground ,fg-soft))))
   `(magit-diff-hunk-heading-highlight ((,class (:background ,bg-selection :foreground ,fg-bright :weight bold))))
   `(magit-hash ((,class (:foreground ,peach))))
   `(magit-tag ((,class (:foreground ,amber-bright))))
   `(magit-log-author ((,class (:foreground ,orange-bright))))
   `(magit-log-date ((,class (:foreground ,fg-muted))))

   ;; =========================================================================
   ;; Dired & Diredfl
   ;; =========================================================================
   `(dired-directory ((,class (:foreground ,orange-bright :weight bold))))
   `(dired-symlink ((,class (:foreground ,peach-bright :slant italic))))
   `(dired-header ((,class (:foreground ,amber-bright :weight bold))))
   `(dired-marked ((,class (:background ,bg-selection :foreground ,amber-bright :weight bold))))
   `(dired-flagged ((,class (:background ,red-bg :foreground ,red-bright :weight bold))))
   `(dired-ignored ((,class (:foreground ,fg-muted))))
   `(diredfl-dir-heading ((,class (:foreground ,amber-bright :weight bold))))
   `(diredfl-dir-name ((,class (:foreground ,orange-bright :weight bold))))
   `(diredfl-file-name ((,class (:foreground ,fg))))
   `(diredfl-file-suffix ((,class (:foreground ,fg-dim))))
   `(diredfl-exec-priv ((,class (:foreground ,green-bright))))
   `(diredfl-read-priv ((,class (:foreground ,amber))))
   `(diredfl-write-priv ((,class (:foreground ,orange-bright))))
   `(diredfl-no-priv ((,class (:foreground ,fg-dark))))
   `(diredfl-number ((,class (:foreground ,peach))))
   `(diredfl-date-time ((,class (:foreground ,fg-muted))))
   `(diredfl-symlink ((,class (:foreground ,peach-bright))))
   `(diredfl-deletion ((,class (:background ,red-bg :foreground ,red-bright :weight bold))))
   `(diredfl-flag-mark ((,class (:background ,bg-selection :foreground ,amber-bright :weight bold))))

   ;; =========================================================================
   ;; Org-Mode & Markdown
   ;; =========================================================================
   `(org-document-title ((,class (:foreground ,orange-bright :weight bold :height 1.35))))
   `(org-document-info ((,class (:foreground ,fg-soft))))
   `(org-level-1 ((,class (:foreground ,orange-bright :weight bold :height 1.18))))
   `(org-level-2 ((,class (:foreground ,amber-bright :weight bold :height 1.1))))
   `(org-level-3 ((,class (:foreground ,peach-bright :weight semi-bold))))
   `(org-level-4 ((,class (:foreground ,green-bright :weight semi-bold))))
   `(org-level-5 ((,class (:foreground ,crimson-bright))))
   `(org-level-6 ((,class (:foreground ,fg-soft))))
   `(org-block ((,class (:background ,bg-alt :foreground ,fg :extend t))))
   `(org-block-begin-line ((,class (:background ,bg-elevated :foreground ,fg-muted :slant italic :extend t))))
   `(org-block-end-line ((,class (:background ,bg-elevated :foreground ,fg-muted :slant italic :extend t))))
   `(org-code ((,class (:background ,bg-elevated :foreground ,amber-bright))))
   `(org-verbatim ((,class (:background ,bg-elevated :foreground ,green-bright))))
   `(org-todo ((,class (:foreground ,red-bright :weight bold))))
   `(org-done ((,class (:foreground ,green-bright :weight bold))))
   `(org-headline-done ((,class (:foreground ,fg-muted :strike-through t))))
   `(org-tag ((,class (:foreground ,peach :weight normal))))
   `(org-date ((,class (:foreground ,amber :underline t))))
   `(org-link ((,class (:foreground ,orange-bright :underline t))))
   `(org-table ((,class (:foreground ,fg-soft))))
   `(org-quote ((,class (:background ,bg-elevated :foreground ,fg-dim :slant italic :extend t))))
   `(org-agenda-structure ((,class (:foreground ,orange-bright :weight bold))))
   `(org-agenda-date ((,class (:foreground ,fg-soft))))
   `(org-agenda-date-today ((,class (:foreground ,amber-bright :weight bold :underline t))))
   `(org-scheduled-today ((,class (:foreground ,green-bright))))

   `(markdown-header-face-1 ((,class (:inherit org-level-1))))
   `(markdown-header-face-2 ((,class (:inherit org-level-2))))
   `(markdown-header-face-3 ((,class (:inherit org-level-3))))
   `(markdown-header-face-4 ((,class (:inherit org-level-4))))
   `(markdown-code-face ((,class (:background ,bg-alt :foreground ,fg))))
   `(markdown-inline-code-face ((,class (:background ,bg-elevated :foreground ,amber-bright))))

   ;; =========================================================================
   ;; Terminal ANSI & Vterm Colors (Exact Match to Foot / Alacritty)
   ;; =========================================================================
   `(ansi-color-black ((,class (:background ,bg-elevated :foreground ,bg-elevated))))
   `(ansi-color-red ((,class (:background ,red :foreground ,red))))
   `(ansi-color-green ((,class (:background ,green :foreground ,green))))
   `(ansi-color-yellow ((,class (:background ,amber :foreground ,amber))))
   `(ansi-color-blue ((,class (:background ,orange :foreground ,orange))))
   `(ansi-color-magenta ((,class (:background ,crimson :foreground ,crimson))))
   `(ansi-color-cyan ((,class (:background ,peach :foreground ,peach))))
   `(ansi-color-white ((,class (:background ,fg-soft :foreground ,fg-soft))))
   `(ansi-color-bright-black ((,class (:background ,fg-dark :foreground ,fg-dark))))
   `(ansi-color-bright-red ((,class (:background ,red-bright :foreground ,red-bright))))
   `(ansi-color-bright-green ((,class (:background ,green-bright :foreground ,green-bright))))
   `(ansi-color-bright-yellow ((,class (:background ,amber-bright :foreground ,amber-bright))))
   `(ansi-color-bright-blue ((,class (:background ,orange-bright :foreground ,orange-bright))))
   `(ansi-color-bright-magenta ((,class (:background ,crimson-bright :foreground ,crimson-bright))))
   `(ansi-color-bright-cyan ((,class (:background ,peach-bright :foreground ,peach-bright))))
   `(ansi-color-bright-white ((,class (:background ,fg-bright :foreground ,fg-bright))))

   `(vterm-color-black ((,class (:background ,bg-elevated :foreground ,fg-dark))))
   `(vterm-color-red ((,class (:background ,red :foreground ,red))))
   `(vterm-color-green ((,class (:background ,green :foreground ,green))))
   `(vterm-color-yellow ((,class (:background ,amber :foreground ,amber))))
   `(vterm-color-blue ((,class (:background ,orange :foreground ,orange))))
   `(vterm-color-magenta ((,class (:background ,crimson :foreground ,crimson))))
   `(vterm-color-cyan ((,class (:background ,peach :foreground ,peach))))
   `(vterm-color-white ((,class (:background ,fg-soft :foreground ,fg-soft)))))

  (custom-theme-set-variables
   'ember
   `(ansi-color-names-vector
     [,bg-elevated ,red ,green ,amber ,orange ,crimson ,peach ,fg-soft])))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'ember)
;;; ember-theme.el ends here
