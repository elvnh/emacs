;;; text-utils.el --- Text utilities  -*- lexical-binding: t -*-

(require 'helpers)

(defun keh/insert-newline-above ()
  "Insert newline above the current line."
  (interactive)
  (beginning-of-line)
  (newline)
  (previous-line))

(defun keh/insert-newline-below ()
  "Insert newline below the current line."
  (interactive)
  (end-of-line)
  (newline))

(defun keh/insert-newline-above-and-stay ()
  "Insert newline above the current line and stay at point."
  (interactive)
  (let ((col (current-column)))
    (keh/insert-newline-above)
    (next-line)
    (move-to-column col)))

(defun keh/insert-newline-below-and-stay ()
  "Insert newline below the current line and stay at point."
  (interactive)
  (save-mark-and-excursion
    (keh/insert-newline-below)))

(defun keh/duplicate-line ()
  "Duplicate the current line.
If region is active, do nothing."
  (interactive)
  (unless (region-active-p)
    (duplicate-line)
    (next-line)))

(defun keh/copy-region-or-line ()
  "Copy the current region or line.
If region is active, copy it. Otherwise, copy the current line."
  (interactive)
  (cond
   ((bound-and-true-p rectangle-mark-mode)
    (apply #'copy-rectangle-as-kill (keh/minmax (mark) (point))))
   ((region-active-p)
    (copy-region-as-kill (mark) (point)))
   (t
    (copy-region-as-kill (line-beginning-position) (line-end-position)))))

(defun keh/kill-region-or-line ()
  "Kill the current region or line.
If region is active, kill it. Otherwise, kill the current line."
  (interactive)
  (cond
   ((bound-and-true-p rectangle-mark-mode)
    (kill-rectangle (region-beginning) (region-end)))
   ((region-active-p)
    (kill-region (mark) (point)))
   (t
    (let ((col (current-column)))
     (kill-whole-line)
     (move-to-column col)))))

(defun keh/mark-word-backward ()
  "Move beginning of region one word backwards."
  (interactive)
  (if (region-active-p)
      (progn
        (exchange-point-and-mark)
        (backward-word)
        (exchange-point-and-mark))
    (mark-word -1)))

(defun keh/copy-word-at-point ()
  (interactive)
  (if-let ((word (word-at-point)))
      (kill-new word)))

(defun keh/fill-region-with-width (width)
  (interactive "P")
  (unless width
    (setq width (string-to-number
                 (completing-read "Column width: " nil))))
  (let ((original fill-column))
    (setq fill-column width)
    (fill-region (mark) (point))
    (setq fill-column original)))

;; TODO: current-word module
(defun keh/act-on-current-word-or-region (func)
  (save-mark-and-excursion
    (unless (region-active-p)
      (keh/select-current-word))
    (keh/act-on-region func (mark) (point))))

(defun keh/select-current-word ()
  "Select the current word at point."
  (interactive)
  (cl-destructuring-bind (beg end) (keh/get-word-boundaries (point))
    (keh/set-active-region beg end)))

(defun keh/upcase-current-word ()
  "Upcase the current word at point."
  (interactive)
  (apply #'keh/act-on-region
         (cons #'upcase-region
               (keh/get-word-boundaries))))

(defun keh/downcase-current-word ()
  "Downcase the current word at point."
  (interactive)
  (apply #'keh/act-on-region
         (cons #'downcase-region
               (keh/get-word-boundaries))))

(defun keh/upcase-word-or-region ()
  "If region is active, upcases the entire region. Otherwise, upcases the current word at point."
  (interactive)
  (keh/act-on-current-word-or-region #'upcase-region))

(defun keh/downcase-word-or-region ()
  "If region is active, downcases the entire region. Otherwise, downcases the current word at point."
  (interactive)
  (keh/act-on-current-word-or-region #'downcase-region))

(provide 'text-utils)
