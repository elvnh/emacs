;;; text-utils.el --- Theme development minor mode  -*- lexical-binding: t -*-

(require 'utils)

(defvar-local keh/devtheme--theme-symbol nil)

(define-minor-mode keh/devtheme-mode
  "Toggle keh/devtheme-mode."
  :global nil
  :init-value nil
  :lighter " devtheme "
  (when keh/devtheme-mode
      (unless (keh/devtheme--start)
        (setq keh/devtheme-mode nil)
        (error "File '%s' does not define a theme." (buffer-file-name)))))

(defun keh/devtheme--theme-name-from-filename (filename)
  (car (string-split (file-name-base filename) "[-]")))

(defun keh/devtheme--save-hook ()
  ;; NOTE: we print message before checking success because otherwise it
  ;; causes flickering for some reason
  (message "Reloaded theme '%s'." (symbol-name keh/devtheme--theme-symbol))
  (unless (keh/switch-theme keh/devtheme--theme-symbol)
    (error "Failed to reload theme '%s'" ((symbol-name keh/devtheme--theme-symbol)))))

(defun keh/devtheme--start()
  (let* ((name (keh/devtheme--theme-name-from-filename (buffer-file-name)))
         (theme (intern name)))
    (when (custom-theme-p theme)
      (setq-local keh/devtheme--theme-symbol theme)
      (keh/switch-theme keh/devtheme--theme-symbol) ;; Load theme when first activating mode
      (add-hook 'after-save-hook #'keh/devtheme--save-hook 0 t))))

(defun keh/devtheme--stop()
  (remove-hook 'after-save-hook #'keh/devtheme--save-hook t))

(provide 'devtheme)
