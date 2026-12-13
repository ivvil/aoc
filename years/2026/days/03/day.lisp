(defpackage #:aoc.2026.03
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

(in-package #:aoc.2026.03)

(define-aoc-day 3)


(defun input-dimensions (input-lines)
  (list (length input-lines)
		(length (first input-lines))))

(defun print-input (input)
  (loop for row below (array-dimension input 0)
		do (loop for col below (array-dimension input 1)
				 do (princ (if (aref input row col)
							   #\# #\.)))
		   (terpri)))

(defun parse-input (input-lines)
  (let ((array (make-array (input-dimensions input-lines)
						   :initial-element nil)))
	(loop for line in input-lines
		  for linenum from 0

		  do (loop for character across line
				   for characternum from 0

				   if (equal #\# character)
					 do
						(setf (aref array linenum characternum) t)))

	array))

(defun find-lines-column (position input)
  (loop for x from (1+ (first position)) to (1- (first (array-dimensions input)))
		for cell = (aref input x (second position))

		if cell
		  collect (list x (second position))))

(defun check-square-corners (point-a point-b input)
  (let* ((side (- (first point-b) (first point-a)))
         (col  (+ (second point-a) side))
         (width (array-dimension input 1)))
    (and (< col width)
         (aref input (first point-a) col)
         (aref input (first point-b) col))))

(defun find-squares (input)
  (let* ((dimensions (array-dimensions input))
		 (input-height (first dimensions))
		 (input-width (second dimensions)))
	(loop for x from 0 to (1- input-height)
		  sum
			 (loop for y from 0 to (1- input-width)

				   for cell = (aref input x y)

				   if cell
					 sum (let ((lines (find-lines-column (list x y) input)))
						   (count t (mapcar (lambda (point-b)
											  (check-square-corners (list x y) point-b input)) lines)))))))

(defun input-lines (input)
  (remove "" (uiop:split-string input :separator '(#\Newline)) :test #'string=))

(defmethod run-1 ((day day-3) input)
  (find-squares (parse-input (input-lines input))))

(defmethod run-2 ((day day-2) input)
  (program-distance (optimize-waypoints (cl:map 'list #'parse-waypoint input))))

