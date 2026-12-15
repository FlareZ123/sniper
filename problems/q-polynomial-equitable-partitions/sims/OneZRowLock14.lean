import Std

theorem count_lock (a b : Int) (ha : 0 ≤ a ∧ a ≤ 2)
    (hb : 0 ≤ b ∧ b ≤ 2) (hm : (35 * (a-b)) % 3 = 0) : a = b := by
  omega

theorem five_gate (x z r : Int)
    (hx : x = 21 + z) (hr : r = 21 + 3*z)
    (hb : x ≤ 16) (hl : 0 ≤ r) (hu : r ≤ 21)
    (hm : z % 7 = 0) : x = 14 ∧ z = -7 ∧ r = 0 := by
  omega

theorem seven_gate (x z r h : Int)
    (hh : h = 1 ∨ h = 2)
    (hx : x = 15*h + z) (hr : r = 15*h + 3*z)
    (hb : x ≤ 16) (hl : 0 ≤ r) (hu : r ≤ 15)
    (hm : z % 5 = 0) :
    h = 1 ∧ ((x = 10 ∧ z = -5 ∧ r = 0) ∨ (x = 15 ∧ z = 0 ∧ r = 15)) := by
  omega

theorem tail_gate (s t z : Int) (ht : -16 ≤ t) (hd : s-t = 35)
    (hb : s+z ≤ 16) (hz : z = -7 ∨ z = -5 ∨ z = 0) :
    19 ≤ s ∧ s ≤ 23 ∧ z ≠ 0 ∧ (z = -5 → s ≤ 21) := by
  omega

#print axioms count_lock
#print axioms five_gate
#print axioms seven_gate
#print axioms tail_gate
