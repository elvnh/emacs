;;; text-utils.el --- Text utilities  -*- lexical-binding: t -*-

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

(defun keh/insert-single-parenthesis ()
  (interactive)
  (insert-char ?())

(defun keh/insert-single-quote ()
  (interactive)
  (insert-char ?\"))

(defun keh/fill-region-with-width (width)
  (interactive "P")
  (unless width
    (setq width (string-to-number
                 (completing-read "Column width: " nil))))
  (let ((original fill-column))
    (setq fill-column width)
    (fill-region (mark) (point))
    (setq fill-column original)))

(provide 'text-utils)
