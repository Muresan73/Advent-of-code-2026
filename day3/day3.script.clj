#!/usr/bin/env bb
(ns aoc
  (:require [clojure.string :as str]))

(defn load-grid [path]
  (->> (slurp path)
       str/split-lines
       (remove str/blank?)
       vec))

(defn squares [n]
  (for [w (range 1 n)
        x (range (- n w))
        y (range (- n w))
        o (range w)]
    [[x (+ y o)]
     [(+ x (- w o)) y]
     [(+ x o) (+ y w)]
     [(+ x w) (+ y (- w o))]]))

(let [grid    (load-grid "input")
      filled? (fn [[x y]] (= \# (get-in grid [x y])))]
  (->>
   grid
   count
   squares
   (filter #(every? filled? %))
   count))
