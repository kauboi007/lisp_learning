
;;(+ (* 2 x) 1)

(defun expr(x) `(+ x 1)) ;;doesnt return with the arg

(defun exprc(x) (cons '+ (cons (cons '* (cons 2 (cons x nil))) (cons 1 nil)))) ;;way 1

(defun exprl(x) (list '+ (list '* 2 x) 1)) ;;way 2

(defun exprb(x) `(+ (* 2 ,x) 1));;way 3

(defun exprbis(&rest xs) `(+ (* 2 ,@xs) 1))



