;;; keh-theme.el --- Custom theme  -*- lexical-binding: t -*-

(require 'autothemer)

(global-set-key (kbd "C-c t")
                (lambda ()
                  (interactive)
                (save-buffer)
                (keh/switch-theme 'keh)))

(autothemer-deftheme keh "Custom theme"

  ;; Specify the color classes used by the theme
  ((((class color) (min-colors #xFFFFFF)))

    ;; Specify the color palette, color columns correspond to each of the classes above.
    (bg-main "#23272a")
    (bg-border "#49545e")
    ;; TODO: cursor

    ;; TODO: rename these to something with highlights
    (bg-shadow-subtle "#2c3134")
    (fg-shadow-subtle "#2b353b") ;; hl line
    (fg-shadow-intense "#333e46") ;; selected region


    (fg-main "#c4dac5") ;; TODO: this still sticks out a bit too much
    (fg-neutral "#84a1b7")

    ;; TODO: remove the accent prefix
    (fg-accent-blue-1 "#76d2d7")
    (fg-accent-blue-2 "#9bd0cd")
    (fg-accent-blue-3 "#6fb2d0")

    (fg-accent-gray "#b5d0ce")

    (fg-accent-green "#8cd9a5")

    ;; TODO: unify the main colors with ansi colors
    (fg-accent-cyan-subtle "#acdad8")
    (fg-accent-cyan-intense "#8cf2ee")

    ;;(fg-accent-magenta "#7c67ab")

    ;; TODO: this should stick out a bit more
    (fg-accent-bright "#c2eeec")

    ;; TODO: define good ansi colors
    (fg-red "#e95555")
    ;; bright red fb6464
    (fg-green "#50a18d")
    (fg-yellow "#fbe164")

    (fg-blue "#60aacb")
    (fg-magenta "#af59dd")
    (fg-cyan "#c4f9f6")

    (fg-shadow-intense-green "#3e7854")
    (fg-shadow-intense-red "#783e3e")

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

    )

  ;; :slant 'italic

  (
   (default (:background bg-main :foreground fg-main))
   (hl-line (:background fg-shadow-subtle))
   (region (:background fg-shadow-intense))
   (font-lock-comment-face (:foreground fg-neutral :slant 'italic))
   (font-lock-type-face (:foreground fg-accent-blue-1))
   (font-lock-variable-name-face (:foreground fg-accent-blue-2))
   (font-lock-keyword-face (:foreground fg-accent-blue-3 :weight 'bold))
   (font-lock-function-name-face (:foreground fg-accent-gray))
   (font-lock-string-face (:foreground fg-accent-green))
   (font-lock-preprocessor-face (:foreground fg-accent-cyan-subtle))
   (font-lock-constant-face (:foreground fg-accent-cyan-intense))
   (font-lock-builtin-face (:foreground fg-accent-bright :weight 'light))

   (mode-line (:background fg-shadow-subtle :foreground fg-main))
   (mode-line-active (:background fg-shadow-intense :foreground fg-main))
   (mode-line-inactive (:background fg-shadow-subtle :foreground fg-neutral))

   (minibuffer-prompt (:foreground fg-accent-blue-3 :weight 'bold))

   ;; magit
   (magit-section-heading (:foreground fg-accent-blue-3 :weight 'bold))
   (magit-section-highlight (:background fg-shadow-subtle :foreground fg-accent-cyan-subtle))

   (magit-diff-file-heading (:foreground fg-main))
   (magit-diff-file-heading-highlight (:foreground fg-main :background fg-shadow-subtle :weight 'bold))
   (magit-diff-added-highlight (:foreground fg-main :background fg-shadow-intense-green))
   (magit-diff-removed-highlight (:foreground fg-main :background fg-shadow-intense-red))

   (magit-diff-context (:foreground fg-main :background bg-shadow-subtle))
   (magit-diff-context-highlight (:foreground fg-main :background fg-shadow-intense))

   (magit-diff-hunk-heading-highlight (:foreground fg-main :background bg-border :weight 'bold))
   (magit-diff-hunk-heading-selection (:foreground fg-main :background bg-border :weight 'bold))
   (magit-diff-lines-heading (:foreground fg-main :background fg-shadow-intense :weight 'bold))
   (magit-diff-lines-boundary (:foreground fg-accent-bright :background fg-accent-bright :weight 'bold))

   ;; compilation
   (compilation-info (:foreground fg-accent-cyan-intense :weight 'bold))
   (compilation-error (:foreground fg-red :weight 'bold))
   (compilation-warning (:foreground fg-yellow :weight 'bold))
   (compilation-line-number (:foreground fg-accent-blue-3 :weight 'bold))
   (compilation-column-number (:foreground fg-accent-blue-2 :weight 'bold))

   ;; ansi colors
   (ansi-color-bold (:weight 'bold))
   (ansi-color-italic (:slant 'italic))
   ;;(ansi-color-faint (:foreground ))
   (ansi-color-inverse (:foreground bg-main :background fg-main))
   ;; (ansi-color-underline (:foreground bg-main :background fg-main))
   ;; (ansi-color-fast-blink (:foreground bg-main :background fg-main))
   ;; (ansi-color-slow-blink (:foreground bg-main :background fg-main))

   (ansi-color-red (:foreground fg-red))
   (ansi-color-bright-red (:foreground fg-red))
   (ansi-color-blue (:foreground fg-blue))
   (ansi-color-bright-blue (:foreground fg-blue))
   (ansi-color-cyan (:foreground fg-cyan))
   (ansi-color-bright-cyan (:foreground fg-blue))
   ;;(ansi-color-black (:foreground fg-black))
   (ansi-color-bright-black (:foreground fg-blue))
   (ansi-color-green (:foreground fg-green))
   (ansi-color-bright-green (:foreground fg-green))
   (ansi-color-white (:foreground fg-main))
   (ansi-color-bright-white (:foreground fg-green))
   (ansi-color-yellow (:foreground fg-yellow))
   (ansi-color-bright-yellow (:foreground fg-green))
   (ansi-color-magenta (:foreground fg-magenta))
   (ansi-color-bright-magenta (:foreground fg-magenta))

   ;;(button (:underline t :weight 'bold :foreground example-yellow))
   ;;(error  (:foreground example-red))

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
