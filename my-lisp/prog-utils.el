;;; prog-utils.el --- Programming utilities  -*- lexical-binding: t -*-

(require 'helpers)

(defun keh/toggle-comment ()
  "Toggle comment in region or current line.
If region is active, toggle comments in it. Otherwise, toggle comment on current line."
  (interactive)
  (if (region-active-p)
      (comment-dwim nil)
    (save-mark-and-excursion
      (comment-line 1))))

(provide 'prog-utils)
