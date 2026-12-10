(in-package #:aoc.lib.fset)

(defun bag-top (bag n)
  (let* ((pairs (convert 'alist bag))
		 (sorted (sort pairs #'> :key #'cdr)))
	(subseq sorted 0 (min n (length sorted)))))

(defun bag-bottom (bag n)
  (let* ((pairs (convert 'alist bag))
		 (sorted (sort pairs #'< :key #'cdr)))
	(subseq sorted 0 (min n (length sorted)))))
