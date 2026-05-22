;;; helpers.el --- Non-interactive helper functions  -*- lexical-binding: t -*-

(defun keh/regex-full-match-p (pattern str)
  "Returns t if the entire string STR matches PATTERN."
  (and (string-match pattern str)
       (string= str (match-string 0 str))))

(defun keh/get-line-as-string (&optional line-number)
  "Get the line at LINE-NUMBER as a string.
If LINE-NUMBER is nil, it defaults to the current line."
  (save-mark-and-excursion
    (or line-number (setq line-number (line-number-at-pos)))
    (goto-line line-number)
    (buffer-substring-no-properties
     (line-beginning-position)
     (line-end-position))))

(defun keh/empty-line-p (&optional line-number)
  "Returns t if the line at LINE-NUMBER is empty.
If no argument is provided, LINE-NUMBER defaults to the current line."
  (or line-number (setq line-number (line-number-at-pos)))
  (let ((line (keh/get-line-as-string line-number)))
    ;; TODO: replace with string-blank-p
    (keh/regex-full-match-p "[[:blank:]]*" line)))

(defun keh/first-non-ws-in-line (&optional line-number)
  "Returns the position of first non-whitespace character in LINE-NUMBER.
If LINE-NUMBER is nil it defaults to the current line number."
  (save-mark-and-excursion
    (or line-number (setq line-number (line-number-at-pos)))
    (goto-line line-number)
    (back-to-indentation)
    (point)))

(defun keh/last-non-ws-in-line (&optional line-number)
  "Returns the position of last non-whitespace character in LINE-NUMBER.
If LINE-NUMBER is nil it defaults to the current line number."
  (save-mark-and-excursion
    (or line-number (setq line-number (line-number-at-pos)))
    (goto-line line-number)
    (end-of-line)
    (keh/skip-ws-backward)
    (point)))

(defun keh/inside-line-p (&optional pos)
  "Returns t if POS is not at either end of a line.
The end of a line is defined as either the position of the first or last
non-whitespace character in the line.

If no argument is provided, POS defaults to the current point."
  (or pos (setq pos (point)))
  (let ((line (line-number-at-pos)))
    (and
     (> (point) (keh/first-non-ws-in-line line))
     (< (point) (keh/last-non-ws-in-line line)))))

(defun keh/column-number-at (pos)
  "Get the column number at POS."
  (save-mark-and-excursion
    (goto-char pos)
    (current-column)))

(defun keh/minmax (a b)
  (if (< a b)
      (list a  b)
    (list b a)))

(defun keh/file-exists-in-directory-p (file dir)
  (let ((path (concat dir file)))
    (file-exists-p path)))

(defun keh/count-lines-in-string (string &optional count-empty)
  (with-temp-buffer
    (insert string)
    (count-lines (point-min) (point-max) count-empty)))

;; TODO: make these more efficient
(defun keh/buffer-starts-with (str &optional ignore-leading-whitespace)
  (when (>= (buffer-size) (length str))
    (let* ((begin (point-min))
           (end (+ begin (length str)))
           (buf (buffer-string)))
      (if ignore-leading-whitespace
          (setq buf (string-trim-right buf)))
      (string-match-p str buf))))

(defun keh/buffer-ends-with (str &optional ignore-trailing-whitespace)
  (when (>= (buffer-size) (length str))
    (let* ((end (point-max))
           (begin (1- (- end (length str))))
           (buf (buffer-string)))
      (if ignore-trailing-whitespace
          (setq buf (string-trim-right buf)))
      (string-match-p (concat str "\\'") buf))))

(defun keh/insert-head-in-buffer (head)
  (save-mark-and-excursion
  (when head
      (beginning-of-buffer)
      (insert head))))

(defun keh/insert-tail-in-buffer (tail)
  (save-mark-and-excursion
  (when tail
      (end-of-buffer)
      (insert tail))))

(defun keh/insert-head-and-tail-in-buffer (head &optional tail)
  (let ((line (line-number-at-pos))
        (col (current-column)))
    (keh/insert-head-in-buffer head)
    (keh/insert-tail-in-buffer tail)
    (goto-line (+ line
                  (if head
                      (keh/count-lines-in-string head t)
                    0)))
    (move-to-column col)))

(defun keh/buffer-blank-p (&optional buffer)
  (or buffer (current-buffer))
  (with-current-buffer (buffer-name buffer)
    (when (string-blank-p (buffer-substring-no-properties (point-min)
                                                          (point-max)))
      t)))

(defun keh/set-active-region (start end)
  (set-mark start)
  (goto-char end)
  (activate-mark))

(defun keh/get-word-boundaries (&optional at)
  (setq at (or at (point)))

  (if (or (< at (point-min))
          (> at (point-max)))
      (error "Point is outside buffer bounds."))
  (save-mark-and-excursion
    (goto-char (1+ at))
    (let ((begin-word (re-search-backward "\\<" nil t))
           (end-word (re-search-forward "\\>" nil t))
          )
      (list (or begin-word at)
            (or end-word at)))))

(defun keh/act-on-region (func &optional start end)
  (save-mark-and-excursion
    (setq start (or start (mark)))
    (setq end (or end (point)))

    (keh/set-active-region start end)
    (funcall func start end)))

(provide 'helpers)
