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
(defparameter +waypoints+ '(:red :orange :yellow :green :blue :violet))

(defun parse-waypoint (waitpoint-char)
  (case waitpoint-char
	(#\r :red)
	(#\o :orange)
	(#\y :yellow)
	(#\g :green)
	(#\b :blue)
	(#\v :violet)))

(defun position-next-waypoint (position waypoint)
  (loop for pos from (1+ position)
		for tape-waypoint = (nth pos +waypoint-tape+)

		if (eq waypoint tape-waypoint)
		  return pos))

(defun program-distance (program)
  (loop with position = 0
		
        for waypoint in program
		
        for new-position = (position-next-waypoint position waypoint)
        sum (- new-position position) into distance
        do 
		   (setf position new-position)

		finally (return distance)))

(defun waypoint-distances (waypoint options)
  (let ((waypoint-position (position waypoint +waypoints+)))
	(mapcar (lambda (option)
			  (cons option
					(position-next-waypoint waypoint-position option))) options)))

(defun maximum-distance-waypoint (waypoint options)
  (let* ((distances (waypoint-distances waypoint options))
		 (sorted (sort distances #'> :key #'cdr)))
	(values  (car (first sorted))
			 (mapcar #'car (cdr sorted)))))

(defun optimize-waypoints (waypoints)
  (loop with current = :red
        with rest = waypoints
        with result = nil
        while rest
        do (multiple-value-bind (next-current next-rest)
               (maximum-distance-waypoint current rest)
             (push next-current result)
             (setf current next-current
                   rest next-rest))
        finally (return (nreverse result))))

(defmethod run-1 ((day day-2) input)
  (program-distance (cl:map 'list #'parse-waypoint input)))

(defmethod run-2 ((day day-2) input)
  (program-distance (optimize-waypoints (cl:map 'list #'parse-waypoint input))))

