
(fn dec! [token opt-val]
  "Decrement token by 1, or by opt-val if given"
  `(set ,token (if (nil? ,opt-val) (- ,token 1) (- ,token ,opt-val))))

(fn inc! [place ?by]
  (if (and (= (type place) :table) (= (tostring (. place 1)) "."))
      (let [tbl (. place 2) key (. place 3)]
        `(let [t# ,tbl k# ,key]
           (tset t# k# (+ (. t# k#) ,(or ?by 1)))))
      `(set ,place (+ ,place ,(or ?by 1)))))

; (fn inc! [token opt-val]
;   "Increment token by 1, or by opt-val if given"
;   `(set ,token (if (nil? ,opt-val) (+ ,token 1) (+ ,token ,opt-val))))

(fn zero! [token]
  "set token to zero"
  `(set ,token 0))

{: dec! : inc! :  zero! }
