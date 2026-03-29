;;; headers.el --- Functions for creating headers/implementation files  -*- lexical-binding: t -*-

(defvar keh/old-school-header-guards t)
(defvar keh/use-hpp-extension nil)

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
  (let* ((file (buffer-file-name))
         (ext (file-name-extension file))
         (guard (keh/get-header-guard-string file)))
    (unless (or (keh/buffer-contains-header-guard guard)
                (not (or (string= ext "h") ;; TODO c-buffer-is-cc-mode
                         (string= ext "hpp"))))
      (keh/insert-header-guard-in-buffer guard))))

(defun keh/get-header-file-extension ()
  (cl-case c-buffer-is-cc-mode
   ('c-mode
    "h")
   ('c++-mode
    (if keh/use-hpp-extension
        "hpp"
      "h"))
   (t (error "Can only get header file extension when in c-mode or c++-mode."))))

(defun keh/get-implementation-file-extension ()
  (cl-case c-buffer-is-cc-mode
   ('c-mode
    "c")
   ('c++-mode
      "cpp")
   (t (error "Can only get implementation file extension when in c-mode or c++-mode."))))

;; TODO: don't create header file if it exists, even if it doesn't match with extension preference
(defun keh/maybe-create-header-file (name)
  (let* ((ext (keh/get-header-file-extension))
        (file (concat name "." ext)))
    (unless (file-exists-p file)
      (find-file file)
      (keh/insert-header-guard)
      (save-buffer))))

(defun keh/maybe-create-implementation-file (name)
  (let* ((ext (keh/get-implementation-file-extension))
         (file (concat name "." ext)))
    (unless (file-exists-p file)
      (find-file file)
      (insert (format "#include \"%s.%s\""
                      name
                      (keh/get-header-file-extension)))
      (save-buffer))))

(defun keh/maybe-create-implementation-or-header-file (&rest _)
  (save-window-excursion
    (let* ((file (buffer-file-name))
           (base (file-name-base file))
           (ext (file-name-extension file)))
      (cond
       ((or (string= ext "c")
            (string= ext "cpp"))
        (keh/maybe-create-header-file base))
       ((or (string= ext "h")
            (string= ext "hpp"))
        (keh/maybe-create-implementation-file base))))))

(provide 'headers)
