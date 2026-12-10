(defpackage #:aoc.2026.02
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

(in-package #:aoc.2026.02)

(define-aoc-day 2)

(setf *print-circle* t)

(deftype waypoint ()
  '(member
	:red
	:orange
	:yellow
	:green
	:blue
	:violet))

(defparameter +waypoint-tape+ '#1=(:red :orange :yellow :green :blue :violet . #1#))

(defun parse-waypoint (waitpoint-char)
  (case waitpoint-char
	(#\r :red)
	(#\o :orange)
	(#\y :yellow)
	(#\g :green)
	(#\b :blue)
	(#\v :violet)))

(defun find-next-waypoint (position waypoint)
  (loop for pos from (1+ position)
		for tape-waypoint = (nth pos +waypoint-tape+)

		if (eq waypoint tape-waypoint)
		  return pos))

(defun program-distance (program)
  (loop with position = 0
		
        for char across program
        for waypoint = (parse-waypoint char)
		
        for new-position = (find-next-waypoint position waypoint)
        sum (- new-position position) into distance
        do 
		   (setf position new-position)

		finally (return distance)))


(defmethod run-1 ((day day-2) input)
  (program-distance input))

;; (defmethod run-2 ((day day-1) input)
;;   (apply #'* (mapcar #'parse-integer (mapcar #'car (bag-bottom (parse-input input) 3)))))

