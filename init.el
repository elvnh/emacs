;;; -*- lexical-binding: t -*-

;; TODO:
;; - Put char pair around region

(unless (>= emacs-major-version 30)
  (error "At least Emacs 30 is required to use this config file."))

(setq custom-file (make-temp-file "emacs-custom-"))
(add-to-list 'load-path "~/.emacs.d/my-lisp/")
(setq custom-theme-directory "~/.emacs.d/my-lisp/themes")

;; use-package and packaging setup
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        '("melpa-stable" . "https://stable.melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")))

(package-initialize)
(unless package-archive-contents (package-refresh-contents))

(require 'use-package)

(use-package use-package-ensure
  :ensure nil
  :after use-package
  :custom
  (use-package-always-ensure t)
  (use-package-verbose t))

;; enable/disable commands and bindings
(dolist (cmd '(upcase-region
               downcase-region))
  (put cmd 'disabled nil))

(when (display-graphic-p)
  (put 'suspend-frame 'disabled t)
  (keymap-global-unset "C-z" t)
  (keymap-global-unset "C-x C-c" t))

(keymap-global-unset "C-h h" t)
(keymap-global-unset "C-v" t)
(keymap-global-unset "M-v" t)
(keymap-global-unset "M-)" t)
(keymap-global-unset "M-k" t)

;; GUI
(setopt
 inhibit-startup-screen t
 menu-bar-mode nil
 tool-bar-mode nil
 scroll-bar-mode nil
 line-number-mode t
 column-number-mode t
 ring-bell-function #'ignore
 global-hl-line-mode t
 global-display-line-numbers-mode t)

(set-frame-font "Iosevka NFM 10")
(split-window-horizontally)
(toggle-frame-maximized)

;; general
(setopt
 ;;delete-selection-mode t
 enable-recursive-minibuffers t
 read-extended-command-predicate #'command-completion-default-include-p
 minibuffer-prompt-properties '(read-only t cursor-intangible t face minibuffer-prompt)
 auto-save-file-name-transforms `((".*" ,temporary-file-directory t))
 backup-directory-alist '(("." . "~/.emacs.d/saves/"))
 custom-theme-directory "~/.emacs.d/my-lisp/themes/"
 global-auto-revert-non-file-buffers t
 confirm-nonexistent-file-or-buffer t)

;; formatting
(setopt
 tab-width 4
 fill-column 90
 )

;; packages
(use-package org
  :ensure nil

  :config
  (keymap-unset org-mode-map "C-j" t))

(use-package auto-fill
  :ensure nil
  :hook
  (org-mode text-mode latex-mode))

(use-package cc-mode
  :ensure nil

  :custom
  ;(c-default-style "storm")
  (c-default-style "elvnh")

  :config
  (defun keh/set-cc-buffer-locals ()
    (setq-local fill-column 100))
  ;;(keymap-set c-mode-map "<remap> <c-fill-paragraph>" 'ignore)

  :hook
  ((c-mode c++-mode) . keh/set-cc-buffer-locals)
  ;;((c-mode c++-mode) . c-toggle-auto-newline)

  )

(use-package tex-mode
  :ensure nil
  :config
  (keymap-unset latex-mode-map "C-c C-c" t))

;;(use-package electric-pair
;;  :ensure nil
;;
;;  :preface
;;  ;; TODO: multiple inhibited chars
;;  (defun keh/make-electric-pair-inhibit-predicate (char-to-skip)
;;    (lambda (inserted-char)
;;      (char-equal char-to-skip inserted-char)))
;;
;;  (defun keh/make-electric-pair-inhibit-hook (char-to-skip)
;;    (setq-local electric-pair-inhibit-predicate
;;                (keh/make-electric-pair-inhibit-predicate char-to-skip)))
;;
;;  :hook
;;  ((org-mode) . (lambda () (keh/make-electric-pair-inhibit-hook ?<)))
;;  ((text-mode prog-mode) . electric-pair-local-mode))

(use-package dired
  :ensure nil
  :bind
  (:map dired-mode-map
        ("C-c r" . dired-toggle-read-only)))

(use-package text-mode
  :ensure nil
  :hook
  (text-mode . (lambda () (indent-tabs-mode -1)))

  :bind
  ("C-S-v" . scroll-up-command)
  ("C-S-M-v" . scroll-down-command)
  ("C-c C-w" . subword-mode))

(use-package prog-mode
  :ensure nil
  :hook
  ;; TODO: find out what activates indent-tabs-mode and fix this properly
  (prog-mode . (lambda () (indent-tabs-mode -1)))

  :config
  (keymap-set prog-mode-map "<remap> <fill-paragraph>" 'ignore)
  )

(use-package find-file
  :ensure nil
  :config
  (push "../include" cc-search-directories)
  (push "../src" cc-search-directories)
  (push "../include/linux" cc-search-directories)
  (push "../src/linux" cc-search-directories)
  (push "../../include" cc-search-directories)

  :bind
  (:map prog-mode-map
        (("M-h" . (lambda () (interactive) (ff-find-other-file nil t)))
		 ;; TODO: call with ignore-include too
         ("M-H" . ff-find-other-file-other-window))))

(use-package recentf
  :ensure nil
  :custom
  recentf-max-menu-items 100
  recentf-max-saved-items 100
  :init
  (recentf-mode t))

(use-package savehist
  :ensure nil
  :init
  (savehist-mode))

(use-package vertico
  :init
  (vertico-mode))

(use-package vertico-directory
  :after vertico
  :ensure nil
  :bind (:map vertico-map
              ("RET" . vertico-directory-enter)
              ("M-DEL" . vertico-directory-delete-word)))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil)
  (completion-pcm-leading-wildcard t)

  :config
  (defun keh/orderless-match-prefix ()
    (interactive)
    (setq-local orderless-matching-styles '(orderless-literal-prefix)
                orderless-style-dispatchers nil)
    (consult--vertico-refresh))

  (define-key minibuffer-local-map (kbd "C-l")
              #'keh/orderless-match-prefix))

(use-package consult
  :bind
  ("M-g" . consult-goto-line)
  ("C-x C-r" . consult-recent-file)
  ("C-s" . consult-line)
  ("M-y" . consult-yank-from-kill-ring)

  :config
  (consult-customize
   consult-buffer :preview-key "M-."
   consult-recent-file :preview-key "M-."))

(use-package marginalia
 :bind
 (:map minibuffer-local-map
       ("M-A" . marginalia-cycle))
 :init
 (marginalia-mode))

(use-package corfu
 :custom
 (corfu-auto t)

 :init
 (global-corfu-mode))

(use-package magit
 :config
 (defun keh/commit-setup ()
   (auto-fill-mode 1)
   (setq-local fill-column 80))

 :hook
 (git-commit-mode . keh/commit-setup))

(use-package autothemer)

;;(use-package eglot
;;  :ensure nil
;;
;;  :hook
;;  ((c-mode c++-mode) . eglot-ensure)
;;
;;  :custom
;;  (eglot-ignored-server-capabilities '(:documentHighlightProvider :documentOnTypeFormattingProvider))
;;  (eglot-events-buffer-size 0)
;;  (eglot-sync-connect nil)
;;  (eglot-connect-timeout nil)
;;
;;  :config
;;  (fset #'jsonrpc--log-event #'ignore)
;;  (add-to-list 'eglot-server-programs
;;			   '((c++-mode c-mode)
;;				 . ("clangd"
;;					"--header-insertion=never"
;;					"-j=8")))
;;  (add-hook 'eglot-managed-mode-hook
;;            (lambda ()
;;              (eglot-inlay-hints-mode -1)
;;              (setq-local eldoc-echo-area-use-multiline-p nil)))
;;  (add-to-list 'eglot-stay-out-of 'flymake))

;;(use-package slime
;;  :bind
;;  (:map slime-mode-indirect-map
;;        ("C-c f" . slime-compile-defun))
;;
;;  :config
;;  (keymap-unset slime-mode-indirect-map "M-p" t)
;;  (keymap-unset slime-mode-indirect-map "M-n" t)
;;  (setq inferior-lisp-program "sbcl"))

(use-package yasnippet
  :init
  (yas-global-mode 1))

(use-package move-text
  :bind
  ("M-C-p" . move-text-up)
  ("M-C-n" . move-text-down))

(use-package repeat
  :ensure nil
  :config
  (repeat-mode)

  ;; https://karthinks.com/software/it-bears-repeating/
  (defun keh/add-repeat-support-to-keymap (keymap)
    "Add `repeat-mode' support to a KEYMAP."
    (map-keymap
     (lambda (_key cmd)
       (when (symbolp cmd)
         (put cmd 'repeat-map keymap)))
     (symbol-value keymap)))

  (defun keh/add-repeat-support-for-cmd (keymap &rest cmds)
    "Add `repeat-mode' support for commands."
    (mapcar
     (lambda (cmd)
       (put cmd 'repeat-map keymap))
     cmds))

  :init
  ;; Disable repeat for certain commands
  (put 'other-window 'repeat-map nil)
  (put 'undo 'repeat-map nil))

;; TODO: remove mc prompting for confirmation when doing some commands while
;; multiple cursors are active
(use-package multiple-cursors
  :after repeat
  :custom
  (mc/list-file (make-temp-file "multiple-cursors-"))

  :config
  (bind-keys
   :map global-map
   :prefix-map multiple-cursors-prefix-map
   :prefix "C-c m"
   ("l" . mc/edit-lines)
   ("a" . mc/edit-beginnings-of-lines)
   ("e" . mc/edit-ends-of-lines)
   ("n" . mc/mark-next-like-this-word)
   ("N" . mc/unmark-next-like-this)
   ("p" . mc/mark-previous-like-this-word)
   ("P" . mc/unmark-previous-like-this)
   ("s" . mc/skip-to-next-like-this)
   ("S" . mc/skip-to-previous-like-this))

  (keh/add-repeat-support-for-cmd 'multiple-cursors-prefix-map 'mc/mark-next-like-this-word)
  (keh/add-repeat-support-for-cmd 'multiple-cursors-prefix-map 'mc/unmark-next-like-this)
  (keh/add-repeat-support-for-cmd 'multiple-cursors-prefix-map 'mc/mark-previous-like-this-word)
  (keh/add-repeat-support-for-cmd 'multiple-cursors-prefix-map 'mc/unmark-previous-like-this)
  (keh/add-repeat-support-for-cmd 'multiple-cursors-prefix-map 'mc/skip-to-next-like-this)
  (keh/add-repeat-support-for-cmd 'multiple-cursors-prefix-map 'mc/skip-to-previous-like-this))

(use-package undo-fu
  :bind
  ("M-r" . undo-fu-only-redo))

(use-package clean-kill-ring
  :config
  (clean-kill-ring-mode))

;;(use-package rainbow-mode)

(use-package hl-todo
 :init
 (global-hl-todo-mode)

 :config
 (defun keh/hl-todo-use-face-color-for-keyword (kw face)
   (setcdr (assoc kw hl-todo-keyword-faces) (face-attribute face :foreground)))

 ;; TODO: make the face used vary per theme?
 (keh/hl-todo-use-face-color-for-keyword "TODO" 'ansi-color-bright-red)
 (keh/hl-todo-use-face-color-for-keyword "NOTE" 'ansi-color-bright-green))

(use-package project
  :ensure nil
  :after compile-project
  :config
  (setq-default compile-command nil)
  :bind (:map project-prefix-map
              ("c" . keh/compile-project)))

(use-package ansi-color
  :hook (compilation-filter . ansi-color-compilation-filter))

(use-package ws-butler
  :init
  (ws-butler-global-mode)
  :custom
  (ws-butler-keep-whitespace-before-point nil))

;; custom packages
;; NOTE: ':demand t' seems to be necessary to always load docstrings?
(use-package elvnh-c-style
  :demand t
  :ensure nil)

(use-package storm-c-style
  :demand t
  :ensure nil)

(use-package utils
  :demand t
  :ensure nil)

(use-package text-utils
  :demand t
  :ensure nil

  :bind
  ("M-C-d" . keh/duplicate-line)
  ("C-o" . keh/insert-newline-above)
  ("C-M-o" . keh/insert-newline-above-and-stay)
  ("C-j" . keh/insert-newline-below)
  ("C-M-j" . keh/insert-newline-below-and-stay)
  ("C-S-q" . keh/mark-word-backward)
  ("M-w" . keh/copy-region-or-line)
  ("C-w" . keh/kill-region-or-line)
  ("C-c w" . keh/copy-word-at-point)
  ("C-q" . keh/select-current-word)
  ("C-x C-u" . keh/upcase-word-or-region)
  ("C-x C-l" . keh/downcase-word-or-region))

(use-package prog-utils
  :demand t
  :ensure nil
  :bind (:map prog-mode-map
              ("C-c C-c" . keh/toggle-comment))
  :config
  (keymap-set prog-mode-map "<remap> <comment-region>" 'keh/toggle-comment))

(use-package headers
  :demand t
  :ensure nil

  :config
  (defun keh/add-other-file-hook ()
    (add-hook 'ff-file-created-hook #'keh/initialize-header-or-implementation-file))

  ;; TODO: use :custom here instead
  (setq keh/use-old-school-header-guards nil
        keh/use-hpp-extension nil)

  :after cc-mode
  :bind
  (:map prog-mode-map
        ("C-c h" . keh/initialize-header-or-implementation-file))

  :hook
  ((c-mode c++-mode) . keh/add-other-file-hook))

(use-package smart-deletion
  :demand t
  :ensure nil
  ;; TODO: create a prefix map
  :bind
  ("C-c DEL" . keh/hungry-delete-backward)
  ("C-c d" . keh/hungry-delete-forward)
  ("C-c e" . keh/just-one-empty-line)
  ("C-c E" . keh/delete-empty-lines))

(use-package compile-project
  :demand t
  :ensure nil)

(use-package run-command
  :demand t
  :ensure nil

  :bind
  ("C-x w e" . keh/run-command)
  ("C-x w w" . keh/run-command-rerun)
  ("C-x w t" . keh/run-command-toggle-no-display)
  (:map project-prefix-map
        ("w e" . keh/run-command-in-project))) ;; TODO: should this be here or in use-package project?

(use-package devtheme
  :demand t
  :ensure nil)

;; keybindings
(bind-keys
 ("M-u" . undo)
 ("C-x k" . kill-current-buffer)
 ("C-x f" . find-file-other-window)
 ("C-M-f" . keh/same-file-other-window)
 ("M-o" . other-window)
 ("C-x C-p" . previous-buffer)
 ("C-x C-n" . next-buffer)
 ("C-x j" . mark-paragraph)
 ("M-p" . backward-paragraph)
 ("M-n" . forward-paragraph)
 ("C-q" . mark-word)
 ("C-c k" . compile)
 ("C-c c" . recompile)
 ("C-c n" . next-error)
 ("C-c p" . previous-error)
 ("C-c g" . beginning-of-buffer)
 ("C-c G" . end-of-buffer))

;; TODO: Make ocaml integration work using only use-package on the packages
;; actually needed, not including the entire file
;;(use-package opam-user-setup
;;  :demand t
;;  :ensure nil)
;;
;;(use-package tuareg
;;  :after opam-user-setup
;;  :config
;;  (keymap-unset tuareg-mode-map "C-c C-c" t)
;;  (keymap-unset tuareg-mode-map "C-c C-w" t))

;;(use-package utop
;;  :demand t
;;  :ensure nil
;;  :after opam-user-setup
;;  :config
;;  (keymap-unset utop-minor-mode-map "C-x C-r"))

(use-package make-mode
  :ensure nil
  :hook
  ((makefile-mode) . (lambda () (indent-tabs-mode t))))

;;(use-package dune)

(load-theme 'runite t)
