;;; runite-theme.el --- Blue, gray and cyan theme  -*- lexical-binding: t -*-

(require 'autothemer)

(autothemer-deftheme runite "Blue, gray and cyan theme"
  ((((class color) (min-colors #xFFFFFF)))

   ;; PALETTE
   (bg-main "#23272a")
   (bg-border "#49545e")

   (bg-shadow0 "#2c3134")
   (bg-shadow1 "#2b353b")
   (bg-shadow2 "#333e46")
   (bg-shadow3 "#53636f")

   (bg-highlight-cyan "#597b95")
   (bg-highlight-green "#315246") ;; 375c4e
   (bg-highlight-red "#643c3c")
   (bg-highlight-green-dark "#2e483a")
   (bg-highlight-red-dark "#523434")

   ;; TODO: fg-main and fg-gray are almost same color now
   (fg-main "#bbd0d0") ;; TODO: this should stick out at bit more
   (fg-neutral "#8aa8bf")

   ;; TODO: rename prefix to highlight instead of accent
   (fg-accent-main0 "#72cbd0")
   (fg-accent-main1 "#9bd0cd")
   (fg-accent-main2 "#6fb2d0")
   (fg-accent-main3 "#96b7d0")

   (fg-accent-secondary "#c2eeec")
   (fg-accent-tertiary "#8cd9a5")

   ;; TODO: make green and magenta higher contrast
   (fg-red "#d23a3a")
   (fg-red-bright "#da4a4a")
   (fg-blue "#4367d0")
   (fg-blue-bright "#8c92f9")
   (fg-gray "#b5d0ce")
   (fg-green "#5aa673")
   (fg-green-bright "#47d270")
   (fg-cyan "#acdad8")
   (fg-cyan-bright "#8cf2ee")
   (fg-yellow "#e7d373")
   (fg-yellow-bright "#ece37a")
   (fg-magenta "#8d6daf")
   (fg-magenta-bright "#de8aff")
   (fg-black "#131317")
   (fg-black-bright "#262630")

   (fg-info fg-cyan-bright)
   (fg-error fg-red) ;; TODO: this is a bit too dark
   (fg-warning fg-yellow)

   )

  (
   (default (:background bg-main :foreground fg-main))
   (cursor (:background bg-highlight-cyan))
   (hl-line (:background bg-shadow1))
   (region (:background bg-shadow2))
   (fringe (:background bg-shadow0))
   (vertical-border (:foreground bg-shadow3))

   (mode-line (:background bg-shadow1 :foreground fg-main))
   (mode-line-buffer-id (:foreground fg-gray :weight 'bold))
   (mode-line-active (:background bg-shadow2 :foreground fg-main))
   (mode-line-inactive (:background bg-shadow1 :foreground fg-neutral))

   (minibuffer-prompt (:foreground fg-accent-main2 :weight 'bold))
   (button (:underline t :weight 'bold :foreground fg-cyan-bright))

   (error (:foreground fg-red :weight 'bold))
   (warning (:foreground fg-yellow :weight 'bold))
   (success (:foreground fg-green :weight 'bold))

   (shadow (:foreground fg-neutral :slant 'italic))

   (font-lock-comment-face (:foreground fg-neutral :slant 'italic))
   (font-lock-type-face (:foreground fg-accent-main0))
   (font-lock-variable-name-face (:foreground fg-accent-main1))
   (font-lock-keyword-face (:foreground fg-accent-main2 :weight 'bold))
   (font-lock-function-name-face (:foreground fg-main))
   (font-lock-string-face (:foreground fg-accent-tertiary))
   (font-lock-preprocessor-face (:foreground fg-cyan-bright))
   (font-lock-constant-face (:foreground fg-cyan-bright))
   (font-lock-builtin-face (:foreground fg-accent-secondary :weight 'light))

   (query-replace (:background bg-shadow3))

   ;; parens
   (show-paren-match (:background bg-shadow3))
   (show-paren-mismatch (:background bg-highlight-red))

   ;; dired
   (dired-directory (:foreground fg-accent-main0))

   ;; magit
   (magit-branch-local (:foreground fg-accent-main0))
   (magit-branch-remote (:foreground fg-accent-tertiary))
   (magit-branch-upstream (:foreground fg-accent-main1 :slant 'italic))

   (magit-section-heading (:foreground fg-accent-main2 :weight 'bold))
   (magit-section-highlight (:background bg-shadow1 :weight 'bold))

   (magit-diff-file-heading (:foreground fg-main))
   (magit-diff-file-heading-highlight (:foreground fg-main :background bg-shadow1 :weight 'bold))
   (magit-diff-added-highlight (:foreground fg-main :background bg-highlight-green))
   (magit-diff-removed-highlight (:foreground fg-main :background bg-highlight-red))
   (magit-diff-added (:foreground fg-main :background bg-highlight-green-dark))
   (magit-diff-removed (:foreground fg-main :background bg-highlight-red-dark))
   (magit-diff-context-highlight (:foreground fg-main :background bg-shadow1))
   (magit-diff-context (:foreground fg-main :background bg-shadow0))

   (magit-diff-hunk-heading-highlight (:foreground fg-main :background bg-border :weight 'bold))
   (magit-diff-hunk-heading-selection (:foreground fg-main :background bg-border :weight 'bold))
   (magit-diff-lines-heading (:foreground fg-main :background bg-shadow2 :weight 'bold))
   (magit-diff-lines-boundary (:foreground fg-accent-secondary :background fg-accent-secondary :weight 'bold))

   (magit-diff-file-heading-selection (:foreground fg-blue-bright))
   (magit-section-heading-selection (:foreground fg-blue-bright))

   ;; org
   (org-level-1 (:foreground fg-accent-main2))
   (org-level-2 (:foreground fg-accent-main1))
   (org-level-3 (:foreground fg-accent-main0))
   (org-level-4 (:foreground fg-accent-main3))
   (org-level-5 (:foreground fg-accent-secondary))
   (org-level-6 (:foreground fg-green))
   (org-level-7 (:foreground fg-accent-tertiary))
   (org-level-8 (:foreground fg-green-bright))

   ;; compilation
   (compilation-info (:foreground fg-info :weight 'bold))
   (compilation-error (:foreground fg-red-bright :weight 'bold))
   (compilation-warning (:inherit 'warning))
   (compilation-mode-line-run (:inherit 'compilation-info))
   (compilation-mode-line-fail (:inherit 'compilation-error))
   (compilation-mode-line-exit (:foreground fg-cyan :weight 'bold))

   (compilation-line-number (:foreground fg-accent-main2 :weight 'bold))
   (compilation-column-number (:foreground fg-accent-main1 :weight 'bold))
   (compilation-mode-line-run (:foreground fg-accent-main1 :weight 'bold))

   ;; vertico
   (vertico-current (:foreground fg-cyan-bright :background bg-shadow1))

   ;; marginalia
   (marginalia-documentation (:foreground fg-neutral :slant 'italic))
   (marginalia-installed (:foreground fg-green :weight 'bold))

   ;; ansi colors
   (ansi-color-bold (:weight 'bold))
   (ansi-color-italic (:slant 'italic))
   (ansi-color-faint (:weight 'light))
   (ansi-color-inverse (:foreground bg-main :background fg-main))
   (ansi-color-underline (:underline t))
   ;; (ansi-color-fast-blink (:foreground bg-main :background fg-main))
   ;; (ansi-color-slow-blink (:foreground bg-main :background fg-main))

   (ansi-color-red (:foreground fg-red))
   (ansi-color-bright-red (:foreground fg-red-bright))
   (ansi-color-blue (:foreground fg-blue))
   (ansi-color-bright-blue (:foreground fg-blue-bright))
   (ansi-color-cyan (:foreground fg-cyan))
   (ansi-color-bright-cyan (:foreground fg-cyan-bright))
   ;;(ansi-color-black (:foreground fg-black))
   (ansi-color-bright-black (:foreground fg-black-bright))
   (ansi-color-green (:foreground fg-green))
   (ansi-color-bright-green (:foreground fg-green-bright))
   (ansi-color-white (:foreground fg-main))
   (ansi-color-bright-white (:foreground fg-accent-secondary))
   (ansi-color-yellow (:foreground fg-yellow))
   (ansi-color-bright-yellow (:foreground fg-yellow-bright))
   (ansi-color-magenta (:foreground fg-magenta))
   (ansi-color-bright-magenta (:foreground fg-magenta-bright))


     )
    )

;;; runite-theme.el ends here
