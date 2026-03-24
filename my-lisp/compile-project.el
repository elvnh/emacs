;;; compile-project.el --- Project compilation  -*- lexical-binding: t -*-

(require 'helpers)

(defun keh/get-compile-command()
  (let ((dir (project-root (project-current))))
    (cond
     ((file-exists-in-directory-p "CMakeLists.txt" dir)
      "cmake --build build -j16")
     ((file-exists-in-directory-p "Makefile" dir)
      "make -j16"))))

(defun keh/compile-project ()
  "Call `project-compile' with an appropriate compile command."
  (interactive)
  (setq compile-command (keh/get-compile-command))
  (project-compile))

(provide 'compile-project)
