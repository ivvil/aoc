;;;; aoc.lisp

(in-package #:aoc)

(defvar *aoc-days* '())

(defclass aoc-day () ())

(defgeneric run-1 (day input))

(defgeneric run-2 (day input))

(defmacro define-aoc-day (day-number)
  (let ((class-name (intern (format nil "DAY-~a" day-number))))
    `(progn
       (defclass ,class-name (aoc-day) ())
       (pushnew (cons ',day-number ',class-name)
                *aoc-days*
                :test #'equalp
                :key #'car))))

(deftype runnable ()
  '(member
	:1
	:2))

(defun input-name (runnable)
  (format nil "input-~a" (symbol-name runnable)))

(defun day-path (day-number)
  (merge-pathnames (format nil "years/2026/days/~2,'0d/" day-number)))

(defun run-day (day input &optional (runnable :1))
  (ecase runnable
	(:1 (run-1 day input))
	(:2 (run-2 day input))))

(defun input-day (day-number &optional (runnable :1))
  (merge-pathnames (day-path day-number)
				   (input-name runnable)))

(defun run (day-number &optional (runnable :1))
  (let* ((input-pathname (input-day day-number runnable))
		 (input-string (uiop:read-file-string input-pathname))

		 (day-class (cdr (assoc day-number *aoc-days*)))
		 (day-instance (make-instance day-class)))
	(run-day day-instance input-string runnable)))
