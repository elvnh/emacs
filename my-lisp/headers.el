;;; headers.el --- Functions for creating headers/implementation files  -*- lexical-binding: t -*-

(require 'helpers)

(defvar keh/use-old-school-header-guards t)
(defvar keh/use-hpp-extension nil)

(defun keh/get-header-guard-string (filename)
  (if keh/use-old-school-header-guards
      (let ((define (concat (upcase (file-name-base filename))
                            "_" (upcase (file-name-extension filename)))))
        (cons (format "#ifndef %s\n#define %s\n\n" define define)
              (format "\n\n#endif // %s" define)))
    (cons "#pragma once\n\n" nil)))

(defun keh/get-include-directive-string (filename)
  (cons (format "#include \"%s.%s\"\n\n"
                (file-name-base filename)
                (keh/get-header-file-extension))
        nil))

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

(defun keh/is-header-file (ext)
  (or (string= ext "h")
      (string= ext "hpp")))

(defun keh/is-implementation-file (ext)
  (or (string= ext "c")
      (string= ext "cpp")))

(defun keh/insert-missing-header-guard-or-include-directive (to-insert)
  (cl-destructuring-bind (head . tail) to-insert
    (when (and head
               (not (keh/buffer-starts-with (string-trim head) t)))
      (keh/insert-head-in-buffer head))
    (when (and tail
               (not (keh/buffer-ends-with (string-trim tail) t)))
      (keh/insert-tail-in-buffer tail))))

;; TODO: this doesn't work when on first line in buffer
(defun keh/insert-header-guard-or-include-directive ()
  (let* ((file (buffer-file-name))
         (base (file-name-base file))
         (ext (file-name-extension file))
         to-insert)
    (cond
     ((keh/is-header-file ext)
      (setq to-insert (keh/get-header-guard-string file)))
     ((keh/is-implementation-file ext)
      (setq to-insert (keh/get-include-directive-string file))))
    (keh/insert-missing-header-guard-or-include-directive to-insert)
    to-insert))

(defun keh/initialize-header-or-implementation-file ()
  (interactive)
  ;; (unless (keh/buffer-blank-p)
  ;;   (error "initialize-other-file called on non-blank buffer"))
  ;; (erase-buffer)
  (let* ((inserted (keh/insert-header-guard-or-include-directive))
         (head-line-count (keh/count-lines-in-string (car inserted))))
    (goto-line (1+ head-line-count))))

(provide 'headers)
