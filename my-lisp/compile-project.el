;;; compile-project.el --- Project compilation  -*- lexical-binding: t -*-

(require 'helpers)

(defun keh/get-compile-command()
  (let ((dir (project-root (project-current))))
    (cond
     ((keh/file-exists-in-directory-p "CMakeLists.txt" dir)
      "cmake --build build -j16")
     ((keh/file-exists-in-directory-p "Makefile" dir)
      "make -j16"))))

(defun keh/compile-project ()
  "Call `project-compile' with an appropriate compile command."
  (interactive)
  ;; Only get the command if it's not already set
  (unless compile-command
    (setq compile-command (keh/get-compile-command)))
  (project-compile))

(provide 'compile-project)
