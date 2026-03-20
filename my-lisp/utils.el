;;; utils.el --- General utilities  -*- lexical-binding: t -*-

(defun keh/switch-theme (theme)
  "Load THEME after disabling all currently enabled themes."
  (interactive
   (list
    (intern
     (completing-read "Switch to theme: "
                      (mapcar #'symbol-name (custom-available-themes))))))
  (dolist (other custom-enabled-themes)
    (disable-theme other))
  (load-theme theme t))

(defun keh/same-file-other-window ()
  (interactive)
  (find-file-other-window (buffer-file-name)))

(defun keh/minmax (a b)
  (if (< a b)
      (list a  b)
    (list b a)))

(provide 'utils)
