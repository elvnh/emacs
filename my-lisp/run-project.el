;;; run-project.el --- Running commands  -*- lexical-binding: t -*-

;; TODO:
;; - Rerun command
;; - Make buffer readonly
;; - Rename file to run-command

;;;###autoload
(defvar keh/run-command-last-command-string nil)
(defvar keh/run-command-last-directory nil)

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
    (read-shell-command "Command: " keh/run-command-last-command-string)))
  (let ((buf (keh/run-command--create-buffer command)))
    (async-shell-command command buf buf)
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

(provide 'run-project)
