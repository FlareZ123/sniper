import Lean

theorem e3_unit_effective_special_budget
    (R P p Sbare Sunpaid : Nat)
    (hR : R <= 3)
    (hP : P = 3)
    (hp : 1 <= p)
    (hbare : Sbare <= 2 + R)
    (hunpaid : Sunpaid <= P - p) :
    Sbare + Sunpaid <= 7 := by
  omega

theorem e3_unit_principal_Q_bound
    (Q Seff : Nat)
    (hS : Seff <= 7)
    (hbad : 3 + Q - 4 <= 5 + 6 + 9 + Seff) :
    Q <= 28 := by
  omega

theorem e3_unit_seed_order_bound
    (nseed Q S : Nat)
    (hQ : Q <= 28)
    (hS : S <= 8)
    (hseed : nseed <= 46 * Q + 30 * 3 + 82 * 3 + 40 * 3 + 14 * S + 42) :
    nseed <= 1898 := by
  omega
