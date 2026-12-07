(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; Decimal results are compared with a tolerance.
(define (approx? actual expected)
  (and (number? actual)
       (< (abs (- actual expected)) 1e-6)))

;; Results that must be exact: 3 passes, but 3.0 fails.
(define (exact=? actual expected)
  (and (number? actual)
       (exact? actual)
       (= actual expected)))

(define task-1
  `((test-success "1. success rate for speed 0" approx? success-rate '(0) 0.0)
    (test-success "1. success rate for speed 1" approx? success-rate '(1) 1.0)
    (test-success "1. success rate for speed 4" approx? success-rate '(4) 1.0)
    (test-success "1. success rate for speed 5" approx? success-rate '(5) 0.9)
    (test-success "1. success rate for speed 8" approx? success-rate '(8) 0.9)
    (test-success "1. success rate for speed 9" approx? success-rate '(9) 0.8)
    (test-success "1. success rate for speed 10" approx? success-rate '(10) 0.77)))

(define task-2
  `((test-success "2. production rate per hour for speed 0" approx? production-rate-per-hour '(0) 0.0)
    (test-success "2. production rate per hour for speed 1" approx? production-rate-per-hour '(1) 221.0)
    (test-success "2. production rate per hour for speed 4" approx? production-rate-per-hour '(4) 884.0)
    (test-success "2. production rate per hour for speed 6" approx? production-rate-per-hour '(6) 1193.4)
    (test-success "2. production rate per hour for speed 7" approx? production-rate-per-hour '(7) 1392.3)
    (test-success "2. production rate per hour for speed 9" approx? production-rate-per-hour '(9) 1591.2)
    (test-success "2. production rate per hour for speed 10" approx? production-rate-per-hour '(10) 1701.7)))

(define task-3
  `((test-success "3. working items per minute for speed 0" exact=? working-items-per-minute '(0) 0)
    (test-success "3. working items per minute for speed 1" exact=? working-items-per-minute '(1) 3)
    (test-success "3. working items per minute for speed 5" exact=? working-items-per-minute '(5) 16)
    (test-success "3. working items per minute for speed 6" exact=? working-items-per-minute '(6) 19)
    (test-success "3. working items per minute for speed 8" exact=? working-items-per-minute '(8) 26)
    (test-success "3. working items per minute for speed 9" exact=? working-items-per-minute '(9) 26)
    (test-success "3. working items per minute for speed 10" exact=? working-items-per-minute '(10) 28)))

(run-with-cli "cars-assemble.scm" (list task-1 task-2 task-3))
