(defpackage #:aoc.2026.01
  (:use :cl :fset2
        :misc-extensions.gmap :misc-extensions.mvlet
		:aoc
		:aoc.lib.fset)  
  (:shadowing-import-from :fset2
						  ;; Shadowed type/constructor names
						  #:set #:map
						  ;; Shadowed set operations
						  #:union #:intersection #:set-difference #:complement
						  ;; Shadowed sequence operations
						  #:first #:last #:subseq #:reverse #:sort #:stable-sort
						  #:reduce
						  #:find #:find-if #:find-if-not
						  #:count #:count-if #:count-if-not
						  #:position #:position-if #:position-if-not
						  #:remove #:remove-if #:remove-if-not
						  #:substitute #:substitute-if #:substitute-if-not
						  #:some #:every #:notany #:notevery
						  #:search #:mismatch))

(in-package #:aoc.2026.01)

(define-aoc-day 1)

(defun parse-input (input)
  (let ((lines (uiop:split-string input :separator '(#\Newline))))
	(reduce (lambda (acc x)
			  (with acc x)) lines
			  :initial-value (bag))))


(defmethod run-1 ((day day-1) input)
  (apply #'* (mapcar #'parse-integer (mapcar #'car (bag-top (parse-input input) 3)))))

(defmethod run-2 ((day day-1) input)
  (apply #'* (mapcar #'parse-integer (mapcar #'car (bag-bottom (parse-input input) 3)))))


