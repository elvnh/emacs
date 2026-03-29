;;; headers.el --- Functions for creating headers/implementation files  -*- lexical-binding: t -*-

(defvar keh/old-school-header-guards t)

(defun keh/get-header-guard-string (filename)
  (if keh/old-school-header-guards
      (let ((define (concat (upcase (file-name-base filename))
                            "_" (upcase (file-name-extension filename)))))
        (cons (format "#ifndef %s\n#define %s\n\n" define define)
              (format "\n\n#endif // %s" define)))
    (cons "#pragma once\n\n" nil)))

(defun keh/buffer-contains-header-guard (guard)
  (and
   (keh/buffer-starts-with-string (car guard))
   (or (not (cadr guard)) (keh/buffer-ends-with-string guard-tail))))

(defun keh/insert-header-guard-in-file (guard)
  (cl-destructuring-bind (head . tail) guard
    (let ((line (line-number-at-pos))
          (col (current-column)))
      (beginning-of-buffer)
      (insert head)
      (end-of-buffer)
      (and tail (insert tail))
      (goto-line (+ line
                    (keh/count-lines-in-string head t)))
      (move-to-column col))))

(defun keh/insert-header-guard ()
  (interactive)
  (let* ((file (buffer-file-name))
         (ext (file-name-extension file))
         (guard (keh/get-header-guard-string file)))
    (unless (or (keh/buffer-contains-header-guard guard)
                (not (or (string= ext "h")
                         (string= ext "hpp"))))
      (keh/insert-header-guard-in-file guard))))
