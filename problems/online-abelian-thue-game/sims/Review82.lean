import Horizon80

namespace Frozen80Review82

-- Direct specialization of the uniform game-level survival transfer.
theorem seven_to_eight (h : Nat)
    (hs : Frozen80.Survive (Frozen80.Palette 7) h []) :
    Frozen80.Survive (Frozen80.Palette 8) (h + 4) [] := by
  exact Frozen80.additive_four 7 h (by omega) hs

-- The first-loss formulation gives the exact +4 inequality, not merely
-- a bound conditional on a loss time being attained by a finite search.
theorem first_loss_seven_to_eight {t u : Nat}
    (ht : Frozen80.FirstLoss 7 t)
    (hu : Frozen80.FirstLoss 8 u) :
    t + 4 <= u := by
  exact Frozen80.first_loss_additive_four (q := 7) (by omega) ht hu

-- The certified T(7) >= 20 survival lower bound transfers to T(8) >= 24.
theorem horizon_eight_from_seven
    (hs : Frozen80.Survive (Frozen80.Palette 7) 19 []) :
    Frozen80.Survive (Frozen80.Palette 8) 23 [] := by
  exact Frozen80.additive_four 7 19 (by omega) hs

#print axioms seven_to_eight
#print axioms first_loss_seven_to_eight
#print axioms horizon_eight_from_seven

end Frozen80Review82
