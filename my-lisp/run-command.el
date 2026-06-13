;;; run-command.el --- Running async commands  -*- lexical-binding: t -*-

;; TODO:
;; - Rename file to run-command

(defvar keh/run-command-last-command-string nil)
(defvar keh/run-command-last-directory nil)
(defvar keh/run-command-no-display nil)
(defvar keh/run-command-no-save nil)

(defun keh/run-command-toggle-no-display ()
  (interactive)
  (setq keh/run-command-no-display (not keh/run-command-no-display)))

(defun keh/run-command--output-name (dir command)
  (format "*%s -- %s output*" dir command))

(defun keh/run-command--create-buffer (command)
  (let ((buf-name (keh/run-command--output-name default-directory command)))
    (when (get-buffer buf-name)
      (with-current-buffer buf-name
        (setq-local kill-buffer-query-functions nil)
        (kill-buffer buf-name)))
    (get-buffer-create buf-name)))

(defun keh/run-command (&optional command)
  (interactive
   (list
    (read-shell-command "Command: " keh/run-command-last-command-string)))

  (unless keh/run-command-no-save
    (save-some-buffers))
  (let ((buf (keh/run-command--create-buffer command)))
    (async-shell-command command buf buf)
    (when keh/run-command-no-display
      (quit-window nil (get-buffer-window buf)))
    (setq keh/run-command-last-command-string command)
    (setq keh/run-command-last-directory default-directory)))

(defun keh/run-command-in-project (&optional command)
  (interactive)
  (let ((old-dir default-directory))
    (setq default-directory (project-root (project-current)))
    (call-interactively #'keh/run-command command)
    (setq default-directory old-dir)))

(defun keh/run-command-rerun ()
  (interactive)
  (let ((old-dir default-directory))
    (setq default-directory keh/run-command-last-directory)
    (keh/run-command keh/run-command-last-command-string)
    (setq default-directory old-dir)))

(provide 'run-command)
