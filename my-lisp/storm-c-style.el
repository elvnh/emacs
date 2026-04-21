(c-add-style "storm"
			 '("linux"
			   (c-basic-offset . 4)     ; Guessed value
			   (c-offsets-alist (block-close . 0) (case-label . 0) (defun-block-intro . +) ;   Guessed valueGuessed valueGuessed value
								(defun-close . 0) (defun-open . --) (else-clause . 0) ;   Guessed valueGuessed valueGuessed value
								(innamespace . +) (member-init-intro . +) (namespace-close . 0) ;   Guessed valueGuessed valueGuessed value
								(statement . 0) (statement-block-intro . +) ;  Guessed valueGuessed value
								(statement-case-intro . +) (stream-op . 5) (substatement . +) ;   Guessed valueGuessed valueGuessed value
								(topmost-intro . 0) (topmost-intro-cont . 0) (access-label . -) ;  Guessed valueGuessed value
								(annotation-top-cont . 0) (annotation-var-cont . +)
								(arglist-close . c-lineup-close-paren)
								(arglist-cont c-lineup-gcc-asm-reg 0)
								(arglist-cont-nonempty . c-lineup-arglist) (arglist-intro . +)
								(block-open . 0) (brace-entry-open . 0) (brace-list-close . 0)
								(brace-list-entry . 0) (brace-list-intro . +) (brace-list-open . 0)
								(c . c-lineup-C-comments) (catch-clause . 0) (class-close . 0)
								(class-open . 0) (comment-intro . c-lineup-comment)
								(composition-close . 0) (composition-open . 0) (constraint-cont . +)
								(cpp-define-intro c-lineup-cpp-define +) (cpp-macro . -1000)
								(cpp-macro-cont . +) (do-while-closure . 0) (extern-lang-close . 0)
								(extern-lang-open . 0) (friend . 0) (func-decl-cont . +)
								(inclass . +) (incomposition . +) (inexpr-class . +)
								(inexpr-statement . +) (inextern-lang . +)
								(inher-cont . c-lineup-multi-inher) (inher-intro . +) (inlambda . 0)
								(inline-close . 0) (inline-open . +) (inmodule . +)
								(knr-argdecl . 0) (knr-argdecl-intro . +) (label . 2)
								(lambda-intro-cont . +) (member-init-cont . c-lineup-multi-inher)
								(module-close . 0) (module-open . 0) (namespace-open . 0)
								(objc-method-args-cont . c-lineup-ObjC-method-args)
								(objc-method-call-cont c-lineup-ObjC-method-call-colons
													   c-lineup-ObjC-method-call +)
								(objc-method-intro . [0]) (statement-case-open . 0)
								(statement-cont . +) (string . -1000) (substatement-label . 2)
								(substatement-open . +)
								(template-args-cont c-lineup-template-args
													c-lineup-template-args-indented-from-margin))))

(provide 'storm-c-style)
