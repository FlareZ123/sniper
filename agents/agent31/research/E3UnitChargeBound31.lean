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

theorem e3_unit_effective_special_budget_by_p
    (R P p Sbare Sunpaid : Nat)
    (hR : R <= 3)
    (hP : P = 3)
    (hp : 1 <= p)
    (hbare : Sbare <= 2 + R)
    (hunpaid : Sunpaid <= P - p) :
    Sbare + Sunpaid <= 8 - p := by
  omega

theorem e3_unit_principal_Q_bound_by_p
    (Q Seff p : Nat)
    (hp : 1 <= p)
    (hS : Seff <= 8 - p)
    (hbad : 3 + Q - 4 <= 5 + 6 + 9 + Seff) :
    Q <= 29 - p := by
  omega

theorem e3_unit_seed_order_bound_by_p
    (nseed Q S p : Nat)
    (hp : 1 <= p)
    (hQ : Q <= 29 - p)
    (hS : S <= 8)
    (hseed : nseed <= 46 * Q + 30 * 3 + 82 * 3 + 40 * 3 + 14 * S + 42) :
    nseed <= 1944 - 46 * p := by
  omega

theorem e3_unit_Q_bound_no_special_connector
    (Q : Nat)
    (hbad : 3 + Q - 4 <= 5 + 6 + 9) :
    Q <= 21 := by
  omega

theorem e3_unit_seed_order_no_special_connector
    (nseed Q S : Nat)
    (hQ : Q <= 21)
    (hS : S <= 8)
    (hseed : nseed <= 46 * Q + 30 * 3 + 82 * 3 + 40 * 3 + 14 * S + 42) :
    nseed <= 1576 := by
  omega
