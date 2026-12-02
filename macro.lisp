;;(format  t "~a" (macroexpand-1 '(cond ((< n 0) "negative")((> n 0) "positive"))))


(defmacro if-let(binding tx fx) `(let(,binding)(if ,(first binding ) ,tx ,fx)))

(defmacro chk(binding con tx fx) `(let (,binding)(if ,con ,tx ,fx)))

(defmacro inv-chk(binding con tx fx) `(let (,binding)(if ,con ,fx ,tx)))


(format t "~a" (inv-chk (x 42) (< x 0) "true" "false"))