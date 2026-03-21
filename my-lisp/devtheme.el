;;; text-utils.el --- Theme development minor mode  -*- lexical-binding: t -*-

(require 'utils)

(defvar-local keh/devtheme--theme-symbol nil)

(define-minor-mode keh/devtheme-mode
  "Toggle keh/devtheme-mode."
  :global nil
  :init-value nil
  :lighter " devtheme "
  (unless (and keh/devtheme-mode
               (keh/devtheme--start))
    (setq-local keh/devtheme-mode nil)))

(defun keh/devtheme--theme-name-from-filename (filename)
  (car (string-split (file-name-base filename) "[-]")))

(defun keh/devtheme--save-hook ()
  (keh/switch-theme keh/devtheme--theme-symbol))

(defun keh/devtheme--start()
  (let* ((name (keh/devtheme--theme-name-from-filename (buffer-file-name)))
         (theme (intern name)))
    (when (custom-theme-p theme)
      (setq-local keh/devtheme--theme-symbol theme)
      (add-hook 'after-save-hook #'keh/devtheme--save-hook 0 t))))

(defun keh/devtheme--stop()
  (remove-hook 'after-save-hook #'keh/devtheme--save-hook t))
