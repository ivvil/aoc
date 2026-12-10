(defpackage #:aoc.lib.fset
  (:use :cl :fset2
        :misc-extensions.gmap :misc-extensions.mvlet)  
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
						  #:search #:mismatch)
  (:export :bag-top
		   :bag-bottom))
