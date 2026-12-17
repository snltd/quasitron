(local t (require :faith))
(local test-modules [:test.city.player-helpers
                     :test.util.helpers
                     :test.grapple.actions
                     :test.grapple.setup])

(t.run test-modules)
