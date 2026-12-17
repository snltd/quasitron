(local player (require :city.player))
(local bullets (require :city.bullets))
(local timers (require :city.timers))

(fn update [dt]
  (let [dt (math.min dt 0.05)]
    (bullets.update dt)
    (timers.update dt)
    (player.keyboard dt)
    (player.move! dt)))

{: update}
