;; asks for user name
;; asks user for number
;; checks if its positive or negative
;; checks if its even or odd
;;  -> if even divide by 2 , if odd mul by 3 and add 1
;; greets the user  and prints the final number in the greeting

(
    defun input_name ()

        (princ "enter name:")
        (finish-output)
        (read-line)

)

(
    defun input_number ()

        (princ "enter number:")
        (finish-output)
        (read)

)

(
    defun even_odd_checker(n)
        (if (= (mod n 2) 0) (progn(format t "~a is even " n) (format t "dividing ~a by 2~%" n) (/ n 2)) (progn(format t "~a is odd " n) (format t "multiplying ~a by 3 then adding 1~%" n) (+ 1 (* n 3))))

)

(
    defun checker(n)
        (if (< n 0 ) (format t "~a is negative~%" n) (format t "~a is positive~%" n))n
)

(
    defun greet(name n)
        (setf name (concatenate 'string "hello " name "!"))
        (format t "~a~%" name)
        (format t "your number :~a~%" n)
)


(
    defun main()
        (let ((n (input_number))(name (input_name)))
        (checker n)
        (let((res (even_odd_checker n)))
        (greet name res))
        )
)

(main )


