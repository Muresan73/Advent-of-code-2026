#!/usr/bin/env bb

;; DAY ONE
(->> (slurp "input")
     clojure.string/split-lines
     frequencies
     (sort-by val >)
     (take 3)
     (map (comp parse-long first))
     (apply *)
     println)

;; DAY TWO
(->> (slurp "input")
     clojure.string/split-lines
     frequencies
     (sort-by val )
     (take 3)
     (map (comp parse-long first))
     (apply *)
     println)
