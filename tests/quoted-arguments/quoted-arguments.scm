(import (rnrs))

(define new-list '())

(define (add-language language languages)
  (cons language languages))

(define (count-languages languages)
  (if (list? languages)
      (length languages)
      (error 'count-languages "not a list" languages)))
