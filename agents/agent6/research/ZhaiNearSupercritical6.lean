import Lean

set_option autoImplicit false

theorem zhai_near_supercritical_margin (q : Nat) (hq : 5 <= q) :
    0 < 3*q*q - 16*q + 10 := by
  have hq' : q = 5 + (q - 5) := by omega
  rw [hq']
  omega
