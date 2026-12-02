#!/usr/bin/env bb

;; (require '[babashka.cli :as cli])

;; (def cli-options {:map {:coerce :string}})

;; (prn (cli/parse-opts *command-line-args* {:spec cli-options}))

;; (def field (:r :o :y :g :b :v))

;; DAY ONE

(def location->number
  {\r 0
   \o 1
   \y 2
   \g 3
   \b 4
   \v 5})

(defn steps
  [location target]
  (+ 1

     (mod (+ 6 (- (get location->number target)
                  (get location->number location)
                  1))
          6)))

(steps \r \r) ; => 6
(steps \r \o) ; => 1
(steps \o \r) ; => 5
(steps \g \y) ; => 5
(steps \v \r) ; => 1V

(mod (+ 6 (- 0 0)) 7)
(mod (- 5 (+ 6 0)) 7)

(mod -6 7)

(->> (slurp "input")
     (str "r")
     clojure.string/trim
     (partition 2 1)
     (map #(apply steps %))
     (reduce +))

(->> "roygbv"
     (str "r")
     clojure.string/trim
     (partition 2 1)
     (map #(apply steps %))
     (reduce +))

(def order
  {\r 0
   \v 1
   \b 2
   \g 3
   \y 4
   \o 5})

(->> "rybryb"
     (sort-by order)
     (str "r")
     clojure.string/trim
     (partition 2 1)
     (map #(apply steps %))
     (reduce +))
