;;; run-command.el --- Running async commands  -*- lexical-binding: t -*-

;; TODO:
;; - Rename file to run-command


(defvar keh/run-command-no-display nil
  "Controls whether to automatically open the buffer to which `keh/run-command' output is written.")

(defvar keh/run-command-no-save nil
  "Controls whether to prompt the user to save before running `keh/run-command'.")

(defvar keh/run-command--last-command-string nil)
(defvar keh/run-command--last-directory nil)

(defun keh/run-command-toggle-no-display ()
  "Toggle the value of `keh/run-command-no-display'."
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
  "Run COMMAND as an async shell command.

If called interactively, will prompt the user for a command. The contents
of the prompt will default to the last command that was ran.

The working directory for the command is `default-directory'.

Output will be displayed in a buffer. If `keh/run-command-no-display' is non-nil, this buffer
will automatically be made active.

If `keh/run-command-no-save' is non-nil, first prompt the user to save open buffers."
  (interactive
   (list
    (read-shell-command "Command: " keh/run-command--last-command-string)))

  (unless keh/run-command-no-save
    (save-some-buffers))
  (let ((buf (keh/run-command--create-buffer command)))
    (async-shell-command command buf buf)
    (when keh/run-command-no-display
      (quit-window nil (get-buffer-window buf)))
    (setq keh/run-command--last-command-string command)
    (setq keh/run-command--last-directory default-directory)))

(defun keh/run-command-in-project (&optional command)
  "Run `keh/run-command' in the project root."
  (interactive)
  (let ((old-dir default-directory))
    (setq default-directory (project-root (project-current)))
    (call-interactively #'keh/run-command command)
    (setq default-directory old-dir)))

(defun keh/run-command-rerun ()
  "Rerun the last command that was ran with `keh/run-command' or any variant thereof."
  (interactive)
  (let ((old-dir default-directory))
    (setq default-directory keh/run-command--last-directory)
    (keh/run-command keh/run-command--last-command-string)
    (setq default-directory old-dir)))

(provide 'run-command)
