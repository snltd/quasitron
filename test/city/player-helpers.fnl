(local t (require :faith))
(local p (require :city.player-helpers))
(var state {:player {}})

(local example-state {:x 3
                      :y 3
                      :velocity {:x 0 :y 0 :z 0}
                      :can-fire? true
                      :params {}
                      :components {:drive :linear-mk-1
                                   :power :chemifax-mk-2
                                   :weapon :pulse-laser
                                   :chassis :trialium-mk-1
                                   :devices nil}})

(fn test-calculate-params []
  (t.= {:weight 31 :weapon-recharge-time 1 :top-speed 1}
       (p.calculate-params example-state)))

{: test-calculate-params}
