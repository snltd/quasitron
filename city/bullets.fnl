(local {: grid->screen} (require :city.maths))
(local state (require :city.state))

(fn hit-wall? [_])
(fn hit-target? [_])

(fn draw []
  (for [i (length state.bullets) 1 -1] ; backwards so removal is safe
    (let [b (. state.bullets i)]
      (let [[x y] (grid->screen b.x b.y)]
        (love.graphics.circle :fill x y 10)))))

(fn spawn! [x y dx dy owner]
  (table.insert state.bullets {: x : y : dx : dy : owner :speed 8 :life 2}))

(fn update [dt]
  (for [i (length state.bullets) 1 -1] ; backwards so removal is safe
    (let [b (. state.bullets i)]
      (set b.x (+ b.x (* b.dx b.speed dt)))
      (set b.y (+ b.y (* b.dy b.speed dt)))
      (set b.life (- b.life dt))
      (when (or (<= b.life 0) (hit-wall? b) (hit-target? b))
        (table.remove state.bullets i)))))

{: update : spawn! : draw}
