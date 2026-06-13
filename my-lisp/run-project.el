;;; run-project.el --- Running commands  -*- lexical-binding: t -*-

;;;###autoload
(defvar keh/run-command-last)

(defun keh/run-command--create-buffer (command)
  (let ((buf-name (format "*%s -- %s output*" default-directory command)))
    (when (get-buffer buf-name)
      (with-current-buffer buf-name
        (setq-local kill-buffer-query-functions nil)
        (kill-buffer buf-name)))
    (get-buffer-create buf-name)))

(defun keh/run-command (&optional command)
  (interactive
   (list
    (read-shell-command "Command: " keh/run-command-last)))

    (setq buf (keh/run-command--create-buffer command))
    (async-shell-command command buf buf)
    (setq keh/run-command-last command))

(defun keh/run-command-in-project (&optional command)
  (interactive)
  (let ((old-dir default-directory))
    (setq default-directory (project-root (project-current)))
    (call-interactively #'keh/run-command command)
    (setq default-directory old-dir))
