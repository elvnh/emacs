;;; compile-project.el --- Project compilation  -*- lexical-binding: t -*-

(defun keh/get-compile-command ()
  "Guess compile command based on which build system seems to be used."
  (cond ((locate-dominating-file "." "CMakeLists.txt") "cmake --build build -j16 ")
        ((locate-dominating-file "." "Makefile") "make -j16 ")
        (t "")))

(defun keh/compile-project ()
  "Call `project-compile' with an appropriate compile command."
  (interactive)
  (setq-local compile-command (keh/get-compile-command))
  (project-compile))

(provide 'compile-project)
