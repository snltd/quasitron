(local registry (require :util.phase-registry))
(local draw (require :city.draw))
(local update (require :city.update))
(local player-helpers (require :city.player-helpers))
(local state (require :city.state))

(local self {:draw draw.level :update update.update})
(set state.player.params (player-helpers.calculate-params state.player))

(registry.register! :grapple self)
self
