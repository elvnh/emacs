;;; keh-theme.el --- Custom theme  -*- lexical-binding: t -*-

(require 'autothemer)

;; #4bb2c4
;; #f5ceb0
;; #c4f9f6
;; #84a1b7
;; #dddbc4
;; #87ceeb
;; #60aacb
;; #92c3c1
;; #b0c4de
;; #a3dad7

(autothemer-deftheme keh "Custom theme"
  ((((class color) (min-colors #xFFFFFF)))

   ;; PALETTE
   (bg-main "#23272a")
   (bg-border "#49545e")
   (bg-highlight-very-subtle "#2c3134")
   (bg-highlight-subtle "#2b353b")
   (bg-highlight-intense "#333e46")
   (bg-highlight-very-intense "#53636f")
   (bg-highlight-cyan "#597b95")
   (bg-highlight-green "#315246") ;; 375c4e
   (bg-highlight-red "#643c3c")
   (bg-highlight-green-dark "#2e483a")
   (bg-highlight-red-dark "#523434")

   ;; 81.6
   ;; #bbd0bc
   ;; original #bbd0d0
   ;; TODO: fg-main and fg-gray are almost same color now
   (fg-main "#bbd0d0") ;; TODO: this should stick out at bit more
   (fg-neutral "#8aa8bf")

   ;; TODO: rename prefix to highlight instead of accent
   (fg-highlight-steel-blue "#96b7d0")
   (fg-accent-blue-1 "#72cbd0")
   (fg-accent-blue-2 "#9bd0cd")
   (fg-accent-blue-3 "#6fb2d0")
   (fg-accent-bright "#c2eeec")
   (fg-accent-green "#8cd9a5")

   ;; TODO: make green and magenta higher contrast
   (fg-red "#d23a3a")
   (fg-red-bright "#da4a4a")
   (fg-blue "#4367d0")
   (fg-blue-bright "#7d9df9")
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
   (hl-line (:background bg-highlight-subtle))
   (region (:background bg-highlight-intense))
   (fringe (:background bg-highlight-very-subtle))
   (vertical-border (:foreground bg-highlight-very-intense))

   (mode-line (:background bg-highlight-subtle :foreground fg-main))
   (mode-line-buffer-id (:foreground fg-gray :weight 'bold))
   (mode-line-active (:background bg-highlight-intense :foreground fg-main))
   (mode-line-inactive (:background bg-highlight-subtle :foreground fg-neutral))

   (minibuffer-prompt (:foreground fg-accent-blue-3 :weight 'bold))
   (button (:underline t :weight 'bold :foreground fg-cyan-bright))

   (error (:foreground fg-red :weight 'bold))
   (warning (:foreground fg-yellow :weight 'bold))

   (shadow (:foreground fg-neutral :slant 'italic))

   (font-lock-comment-face (:foreground fg-neutral :slant 'italic))
   (font-lock-type-face (:foreground fg-accent-blue-1))
   (font-lock-variable-name-face (:foreground fg-accent-blue-2))
   (font-lock-keyword-face (:foreground fg-accent-blue-3 :weight 'bold))
   (font-lock-function-name-face (:foreground fg-highlight-steel-blue))
   (font-lock-string-face (:foreground fg-accent-green))
   (font-lock-preprocessor-face (:foreground fg-cyan-bright))
   (font-lock-constant-face (:foreground fg-cyan-bright))
   (font-lock-builtin-face (:foreground fg-accent-bright :weight 'light))

   ;; parens
   (show-paren-match (:background bg-highlight-very-intense))
   (show-paren-mismatch (:background bg-highlight-red))

   ;; magit
   (magit-branch-local (:foreground fg-accent-blue-1))
   (magit-branch-remote (:foreground fg-accent-green))
   (magit-branch-upstream (:foreground fg-accent-blue-2 :slant 'italic))

   (magit-section-heading (:foreground fg-accent-blue-3 :weight 'bold))
   (magit-section-highlight (:background bg-highlight-subtle :weight 'bold))

   (magit-diff-file-heading (:foreground fg-main))
   (magit-diff-file-heading-highlight (:foreground fg-main :background bg-highlight-subtle :weight 'bold))
   (magit-diff-added-highlight (:foreground fg-main :background bg-highlight-green))
   (magit-diff-removed-highlight (:foreground fg-main :background bg-highlight-red))
   (magit-diff-added (:foreground fg-main :background bg-highlight-green-dark))
   (magit-diff-removed (:foreground fg-main :background bg-highlight-red-dark))
   (magit-diff-context-highlight (:foreground fg-main :background bg-highlight-subtle))
   (magit-diff-context (:foreground fg-main :background bg-highlight-very-subtle))

   (magit-diff-hunk-heading-highlight (:foreground fg-main :background bg-border :weight 'bold))
   (magit-diff-hunk-heading-selection (:foreground fg-main :background bg-border :weight 'bold))
   (magit-diff-lines-heading (:foreground fg-main :background bg-highlight-intense :weight 'bold))
   (magit-diff-lines-boundary (:foreground fg-accent-bright :background fg-accent-bright :weight 'bold))

   ;; compilation
   (compilation-info (:foreground fg-info :weight 'bold))
   (compilation-error (:foreground fg-error :weight 'bold))
   (compilation-warning (:foreground fg-warning :weight 'bold))
   (compilation-mode-line-run (:foreground fg-info :weight 'bold))
   (compilation-mode-line-exit (:foreground fg-cyan :weight 'bold))
   (compilation-mode-line-fail (:foreground fg-error :weight 'bold))

   (compilation-line-number (:foreground fg-accent-blue-3 :weight 'bold))
   (compilation-column-number (:foreground fg-accent-blue-2 :weight 'bold))
   (compilation-mode-line-run (:foreground fg-accent-blue-2 :weight 'bold))

   ;; vertico
   (vertico-current (:foreground fg-cyan-bright :background bg-highlight-subtle))

   ;; marginalia
   (marginalia-documentation (:foreground fg-neutral :slant 'italic))
   (marginalia-installed (:foreground fg-green :weight 'bold))

   ;; hl-todo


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
   (ansi-color-bright-white (:foreground fg-accent-bright))
   (ansi-color-yellow (:foreground fg-yellow))
   (ansi-color-bright-yellow (:foreground fg-yellow-bright))
   (ansi-color-magenta (:foreground fg-magenta))
   (ansi-color-bright-magenta (:foreground fg-magenta-bright))


     )

    ;; Forms after the face specifications are evaluated.
    ;; (palette vars can be used, read below for details.)

    ;; (custom-theme-set-variables 'example-name
    ;;     `(ansi-color-names-vector [,example-red
    ;;                                ,example-green
    ;;                                ,example-blue
    ;;                                ,example-purple
    ;;                                ,example-yellow
    ;;                                ,example-orange
    ;;                                ,example-cyan]))

    )
