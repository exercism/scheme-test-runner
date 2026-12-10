(load "test-util.ss")

;; The test_code in the results should be code that a student could run,
;; with a quote mark on each list, symbol or vector.

(define task-1
  `((test-success "1. top-level empty list" equal? new-list '() '())))

(define task-2
  `((test-success "2. string and empty list" equal? add-language '("Elm" ()) '("Elm"))
    (test-success "2. symbol and list of symbols" equal? add-language '(elm (scheme)) '(elm scheme))
    (test-success "2. vector and nested list" equal? add-language '(#(1 2) ((3 4))) '(#(1 2) (3 4)))
    (test-success "2. number and list" equal? add-language '(1 (2)) '(1 2))
    (test-success "2. unquoted expressions" equal? add-language `(,(+ 1 1) (3 ,(+ 2 2))) `(2 3 ,(+ 2 2)))
    (test-success "2. spliced elements" equal? add-language `(1 ,@(list '(2))) '(1 2))
    (test-success "2. call to list" equal? add-language (list 1 '(2)) '(1 2))))

(define task-3
  `((test-success "3. quoted number" = count-languages '((scheme elm)) '2)
    (test-error "3. not a list" count-languages '(scheme))))

(run-tasks-with-cli "quoted-arguments.scm" (list task-1 task-2 task-3))
