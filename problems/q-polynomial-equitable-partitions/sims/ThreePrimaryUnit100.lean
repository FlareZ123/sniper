import Std

namespace ThreePrimaryUnit100

/-- The arithmetic for a two-unit retained diagonal, omitting the smaller half-order. -/
theorem retained_two_unit (a b c r : Nat) (ha : 3 <= a) (hb : b <= c)
    (hr : r <= b*b) (hp : 0 < b) : 2*r < a*b*c := by
  have hbc : b*b <= b*c := Nat.mul_le_mul_left b hb
  have hpos : 0 < b*c := Nat.mul_pos hp (by omega)
  have h1 : 2*r <= 2*(b*c) := Nat.mul_le_mul_left 2 (Nat.le_trans hr hbc)
  have h2 : 2*(b*c) < a*(b*c) := Nat.mul_lt_mul_of_pos_right (by omega) hpos
  rw [Nat.mul_assoc]
  exact Nat.lt_of_le_of_lt h1 h2

/-- The mixed primitive grade-three case can omit the least half-order. -/
theorem retained_mixed_three (a b c r : Nat) (ha : 0 < a) (hab : a <= b)
    (hc : 4 < c) (hr : r <= a*a) : 4*r < a*b*c := by
  have h : r <= a*b := Nat.le_trans hr (Nat.mul_le_mul_left a hab)
  have hp : 0 < a*b := Nat.mul_pos ha (by omega)
  have h1 : 4*r <= 4*(a*b) := Nat.mul_le_mul_left 4 h
  have h2 : 4*(a*b) < c*(a*b) := Nat.mul_lt_mul_of_pos_right hc hp
  rw [Nat.mul_comm (a*b) c]
  exact Nat.lt_of_le_of_lt h1 h2

/-- Positive gap with a strict retained Fourier bound is impossible. -/
theorem short_gap (u r q x k : Nat) (hq : 0 < q) (h : k*r < u)
    (hx : 0 < x) (hb : x <= k*r*q) (hd : u*q ∣ x) : False := by
  have h1 := Nat.le_of_dvd hx hd
  have h2 := Nat.mul_lt_mul_of_pos_right h hq
  omega

/-- An M1 axis uses two adjacent oriented shifts to supply A2. -/
theorem adjacent_bridge (a b c m : Int) (h : m ∣ a-b) (k : m ∣ b-c) : m ∣ a-c := by
  have t := Int.dvd_add h k
  have e : a-b+(b-c)=a-c := by omega
  rwa [e] at t

/-- A scalar first lying in the absorbing subgroup cannot be the axis drop
    of a grade-three unit-bearing target. -/
theorem scalar_drop_impossible {T : Type} (degree : T → Nat) (x y : T)
    (h : degree x = 3) (inv : degree x = degree y) (axis : degree y <= 2) : False := by
  omega

/-- Once grade three is invariant under a translation and mixed grade three
    is absent on the arm, the translated shape must still be scalar. -/
inductive Shape where
  | m1 | m2 | m3 | c3
  deriving DecidableEq

def degree : Shape → Nat
  | .m1 => 1
  | .m2 => 2
  | .m3 | .c3 => 3

theorem scalar_transport (s : Shape) (h : degree s = 3) (noMixed : s ≠ .m3) : s = .c3 := by
  cases s <;> simp_all [degree]

/-- Equality of an unordered pair. -/
def PEq {R : Type} (a b c d : R) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)
theorem scalar_match {R : Type} {a b c : R} (h : PEq a b c c) : a = b := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> exact h1.trans h2.symm

#print axioms retained_two_unit
#print axioms retained_mixed_three
#print axioms short_gap
#print axioms adjacent_bridge
#print axioms scalar_drop_impossible
#print axioms scalar_transport
#print axioms scalar_match

end ThreePrimaryUnit100
