;;;; aoc.asd

(asdf:defsystem #:aoc
  :description "Describe aoc here"
  :author "Your Name <your.name@example.com>"
  :license  "Specify license here"
  :version "0.0.1"
  :serial t
  :depends-on (:fset)
  :components ((:file "package")
			   (:module "lib"
				:serial t
				:components ((:file "package")
							 (:module "fset"
							  :serial t
							  :components ((:file "package")
										   (:file "bag")))))
               (:file "aoc")))
