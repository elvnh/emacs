;;; headers.el --- Functions for creating headers/implementation files  -*- lexical-binding: t -*-

(defvar keh/use-old-school-header-guards t)
(defvar keh/use-hpp-extension nil)

(defun keh/get-header-guard-string (filename)
  (if keh/use-old-school-header-guards
      (let ((define (concat (upcase (file-name-base filename))
                            "_" (upcase (file-name-extension filename)))))
        (cons (format "#ifndef %s\n#define %s\n\n" define define)
              (format "\n\n#endif // %s" define)))
    (cons "#pragma once\n\n" nil)))

(defun keh/buffer-contains-header-guard (guard)
  (and
   (keh/buffer-starts-with-string (car guard))
   (or (not (cadr guard)) (keh/buffer-ends-with-string guard-tail))))

(defun keh/insert-header-guard-in-buffer (guard)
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
  (let ((guard (keh/get-header-guard-string (buffer-file-name))))
    (keh/insert-header-guard-in-buffer guard)))

;; TODO: make this insert at beginning, can generalize header guard inserting
;; to inserting a head an tail to buffer
(defun keh/insert-include-directive ()
  (insert (format "#include \"%s.%s\""
                  (file-name-base (buffer-file-name))
                  (keh/get-header-file-extension))))

(defun keh/get-header-file-extension ()
  (cl-case c-buffer-is-cc-mode
   (c-mode
    "h")
   (c++-mode
    (if keh/use-hpp-extension
        "hpp"
      "h"))
   (t (error "Can only get header file extension when in c-mode or c++-mode."))))

(defun keh/get-implementation-file-extension ()
  (cl-case c-buffer-is-cc-mode
   (c-mode
    "c")
   (c++-mode
      "cpp")
   (t (error "Can only get implementation file extension when in c-mode or c++-mode."))))

(defun keh/create-other-file (name extension on-create)
  (let ((file (concat name "." extension)))
    (find-file file)
    (funcall on-create)
    (save-buffer)
    (buffer-file-name)))

(defun keh/create-header-file (name)
  (keh/create-other-file name
                         (keh/get-header-file-extension)
                         #'keh/insert-header-guard))

(defun keh/create-implementation-file (name)
  (keh/create-other-file name
                         (keh/get-implementation-file-extension)
                         #'keh/insert-include-directive))

(defun keh/is-header-file (ext)
  (or (string= ext "h")
      (string= ext "hpp")))

(defun keh/is-implementation-file (ext)
  (or (string= ext "c")
      (string= ext "cpp")))

(defun keh/insert-header-guard-or-include-directive ()
  (interactive)
  (let* ((file (buffer-file-name))
         (base (file-name-base file))
         (ext (file-name-extension file)))
    (cond
     ((keh/is-header-file ext)
      (keh/insert-header-guard))
     ((keh/is-implementation-file ext)
      (keh/insert-include-directive)))))

(provide 'headers)
