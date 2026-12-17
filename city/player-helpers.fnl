(local {: get} (require :util.helpers))

(local data (require :data))

(fn calculate-params [player-state]
  "Calculates player parameters from current components, for fast and easy
   lookup. Called by city.init"
  (let [c player-state.components
        chassis (. data.components.chassis c.chassis)
        ;; you may not have a device, but iteration will break if it's nil
        device (get data.components.device c.device {})
        drive (. data.components.drive c.drive)
        power (. data.components.power c.power)
        weapon (. data.components.weapon c.weapon)
        weight (accumulate [sum 0 _ n (ipairs [chassis
                                               device
                                               drive
                                               power
                                               weapon])]
                 (+ sum (get n :weight 0)))]
    {: weight
     :weapon-recharge-time weapon.recharge-time
     :torque (/ drive.thrust weight)
     :top-speed drive.top-speed}))

{: calculate-params}
