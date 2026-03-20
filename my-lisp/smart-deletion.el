;;; smart-deletion.el --- Smart deletion  -*- lexical-binding: t -*-

;; TODO: this file is pretty much only dealing with whitespace, rename it

(require 'helpers)

(defun keh/skip-ws-backward (&optional limit)
  "Skip whitespace backwards.
If LIMIT is non-nil, only skip up to LIMIT characters."
  (skip-chars-backward " \t\n\r" limit))

(defun keh/skip-ws-forward (&optional limit)
  "Skip whitespace forwards.
If LIMIT is non-nil, only skip up to LIMIT characters."
  (skip-chars-forward " \t\n\r" limit))

(defun keh/hungry-delete-backward (&optional limit)
  "Delete whitespace backwards, potentially across multiple lines.
If LIMIT is non-nil, only delete up to LIMIT characters."
  (interactive)
  (let ((here (point)))
    (keh/skip-ws-backward limit)
    (kill-region here (point))))

(defun keh/hungry-delete-forward (&optional limit)
  "Delete whitespace forwards, potentially across multiple lines.
If LIMIT is non-nil, only delete up to LIMIT characters."
  (interactive)
  (let ((here (point)))
    (keh/skip-ws-forward limit)
    (kill-region here (point))))

(defun keh/hungry-delete-forward-same-line ()
  "Delete whitespace forwards, but not after the current line."
  (interactive)
  (keh/hungry-delete-forward (line-end-position)))

(defun keh/hungry-delete-backward-same-line ()
  "Delete whitespace backwards, but not after the current line."
  (interactive)
  (keh/hungry-delete-backward (line-beginning-position)))

(defun keh/get-empty-line-section-start ()
  (save-mark-and-excursion
    (keh/skip-ws-backward)
      (when (keh/empty-line-p (1+ (line-number-at-pos)))
        (next-line)
        (beginning-of-line)
        (point))))

(defun keh/get-empty-line-section-end ()
  (save-mark-and-excursion
    (keh/skip-ws-forward)
    (when (keh/empty-line-p (1- (line-number-at-pos)))
      (previous-line)
      (end-of-line)
      (point))))

;; TODO: clean up this function
(defun keh/just-one-empty-line ()
  "Removes all but one empty line before and after point.
Returns the number of the empty line that was left."
  (interactive)
  (unless (keh/inside-line-p)
    (let ((begin (keh/get-empty-line-section-start))
           (end (keh/get-empty-line-section-end)))
      (cond ((and begin end)
             (kill-region begin end)
             (line-number-at-pos begin))
            ((= (point) (keh/first-non-ws-in-line))
             (keh/insert-newline-above-and-stay)
             (1- (line-number-at-pos)))
            ((= (point) (keh/last-non-ws-in-line))
             (keh/insert-newline-below-and-stay)
             (1+ (line-number-at-pos)))))))

(defun keh/delete-empty-lines ()
  "Removes all empty lines before and after point."
  (interactive)
  (save-mark-and-excursion
    (let ((empty-line-pos (keh/just-one-empty-line)))
      (when empty-line-pos
        (goto-line empty-line-pos)
        (kill-line)))))

(provide 'smart-deletion)
