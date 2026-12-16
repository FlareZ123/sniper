import Lean

/-! Arithmetic consequence of the 7-deletion incidence identity for an
order-11 rotation system, assuming the order-10 cap 150. -/

set_option autoImplicit false

theorem archdeacon_second_deletion_ge147
    (a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 : Nat)
    (hcap : a1 <= 150)
    (horder : a2 <= a1 ∧ a3 <= a2 ∧ a4 <= a3 ∧ a5 <= a4 ∧
      a6 <= a5 ∧ a7 <= a6 ∧ a8 <= a7 ∧ a9 <= a8 ∧
      a10 <= a9 ∧ a11 <= a10)
    (hsum : 1617 <= a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11) :
    147 <= a2 := by
  omega

theorem archdeacon_uniform_147_forces_all
    (a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 : Nat)
    (hcap : a1 <= 150)
    (horder : a2 <= a1 ∧ a3 <= a2 ∧ a4 <= a3 ∧ a5 <= a4 ∧
      a6 <= a5 ∧ a7 <= a6 ∧ a8 <= a7 ∧ a9 <= a8 ∧
      a10 <= a9 ∧ a11 <= a10)
    (hsum : 1617 <= a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11)
    (hfirst : a1 = 147) :
    a1 = 147 ∧ a2 = 147 ∧ a3 = 147 ∧ a4 = 147 ∧ a5 = 147 ∧
    a6 = 147 ∧ a7 = 147 ∧ a8 = 147 ∧ a9 = 147 ∧ a10 = 147 ∧ a11 = 147 := by
  omega
