(local {: timers } (require :city.state))

(fn after! [seconds callback]
  (table.insert timers {:left seconds : callback}))

(fn update [dt]
  (for [i (length timers) 1 -1] ; backwards, so removing is safe
    (let [t (. timers i)]
      (set t.left (- t.left dt))
      (when (<= t.left 0)
        (table.remove timers i)
        (t.callback)))))

{ : update  : after! }
