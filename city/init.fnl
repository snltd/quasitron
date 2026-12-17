(local registry (require :util.phase-registry))
(local draw (require :city.draw))
(local update (require :city.update))
(local player (require :city.player))
(local state (require :city.state))

(local self {:draw draw.level :update update.update})
(set state.player.params (player.calculate-params))

(registry.register! :grapple self)
self
