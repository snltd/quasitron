(local {: after!} (require :city.timers))
(local bullets (require :city.bullets))
(local {: get
        : zero?
        : not-pos?
        : not-neg?
        : pp
        : neg?
        : pos?
        : nil?
        : inc
        : dec} (require :util.helpers))

(local global-defs (require :global-defs))
(local state (require :city.state))

;; units: tiles/s^2. Tune these by feel.
(local friction 4)

; (fn move! [dt]
;   "Called by the update loop: modifies the player's state"
;   (let [new-x (- state.player.x (distance-on-axis :x dt))
;         new-y (- state.player.y (distance-on-axis :y dt))
;         boundary-x (dec (length (. (. levels state.map-key) 1)))
;         boundary-y (- (length (. (. levels state.map-key) 1)) 2.5)]
;     ;; this is a horrible hack that will be replaced
;     (if (< -0.96 new-x boundary-x) (set state.player.x new-x)
;         (set state.player.velocity.x (* bounciness state.player.velocity.x)))
;     (if (< -0.46 new-y boundary-y) (set state.player.y new-y)
;         (set state.player.velocity.y (* bounciness state.player.velocity.y)))))
(fn normalized-velocity []
  (let [v state.player.velocity
        m (math.sqrt (+ (* v.x v.x) (* v.y v.y)))]
    {:x (/ v.x m) :y (/ v.y m)}))

(fn speed []
  (let [v state.player.velocity]
    (math.sqrt (+ (* v.x v.x) (* v.y v.y)))))

(fn scale-velocity! [k]
  (let [v state.player.velocity]
    (set v.x (* v.x k))
    (set v.y (* v.y k))))

(fn fire! []
  "you can only fire when you're moving"
  (when (and state.player.can-fire? (pos? (speed)))
    (let [nv (normalized-velocity)]
      (after! 1 #(set state.player.can-fire? true))
      (set state.player.can-fire? false)
      (bullets.spawn! state.player.y state.player.x nv.y nv.x :player))))

(fn keyboard [dt]
  (let [v state.player.velocity
        down? love.keyboard.isDown
        k global-defs.keys
        top-speed state.player.params.top-speed
        torque state.player.params.torque
        dx (- (if (down? k.down) 1 0) (if (down? k.up) 1 0))
        dy (- (if (down? k.right) 1 0) (if (down? k.left) 1 0))
        len (math.sqrt (+ (* dx dx) (* dy dy)))]
    (if (> len 0)
        ;; accelerate along the normalised direction
        (do
          (set v.x (+ v.x (* (/ dx len) torque dt)))
          (set v.y (+ v.y (* (/ dy len) torque dt))))
        ;; no input: reduce speed by a fixed amount, floored at zero
        (let [current-speed (speed)]
          (when (pos? current-speed)
            (scale-velocity! (/ (math.max 0 (- current-speed (* friction dt)))
                                current-speed)))))
    ;; clamp the vector length, not each axis
    (let [current-speed (speed)]
      (when (> current-speed top-speed)
        (scale-velocity! (/ top-speed current-speed))))
    (when (down? k.fire)
      (fire!))))

(fn move! [dt]
  (let [dt (math.min dt 0.05)
        v state.player.velocity]
    (set state.player.x (+ state.player.x (* v.x dt)))
    (set state.player.y (+ state.player.y (* v.y dt)))))

{: keyboard : move! : speed}
