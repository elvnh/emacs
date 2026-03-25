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

(defun keh/get-header-guard-string (filename pragma)
  (cond
   (pragma
    (cons "#pragma once\n\n" nil))
   (t
    (let ((define (concat (upcase (file-name-base filename))
                       "_" (upcase (file-name-extension filename)))))
      (cons (format "#ifndef %s\n#define %s\n\n" define define)
            (format "\n\n#endif // %s" define))))))

(defun keh/buffer-contains-header-guard (guard-head guard-tail)
  (and
   (keh/buffer-starts-with-string guard-head)
   (or (not guard-tail) (keh/buffer-ends-with-string guard-tail))))

;; TODO: only do this if extension is h/hpp
(defun keh/insert-header-guard (&optional pragma)
  (interactive)
  (cl-destructuring-bind (head . tail)
      (keh/get-header-guard-string (buffer-file-name) pragma)
    (unless (keh/buffer-contains-header-guard head tail)
      (let ((line (line-number-at-pos))
            (col (current-column)))
        (beginning-of-buffer)
        (insert head)
        (end-of-buffer)
        (and tail (insert tail))
        (goto-line (+ line
                      (keh/count-lines-in-string head t)))
        (move-to-column col)))))

(provide 'prog-utils)
