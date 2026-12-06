import Std

namespace AspectCrossoverAgent14

/-- A nonzero integer sample rounded down loses at most a factor two. -/
theorem floor_factor_two (a b : Nat) (hb : 0 < b) (h : b ≤ a) :
    a ≤ 2 * (a / b) * b := by
  have hd : 1 ≤ a / b := (Nat.le_div_iff_mul_le hb).2 (by simpa using h)
  have hx := Nat.lt_mul_div_succ a hb
  have hy : a / b + 1 ≤ 2 * (a / b) := by omega
  have hz := Nat.mul_le_mul_left b hy
  have h' : a ≤ b * (2 * (a / b)) := by omega
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'

/-- Exact first-stage membership budget, with t the rounded cube root
of q^2/p and g the integer hierarchy scale. -/
theorem first_membership (p q t g r : Nat)
    (ht : 0 < t) (h : q*q ≤ p*t*t*t)
    (hr : r*t*t*g ≤ q) : q*r*g ≤ p*t := by
  have h1 := Nat.mul_le_mul_left q hr
  have h2 : (q*r*g)*(t*t) ≤ (p*t)*(t*t) := by
    calc
      (q*r*g)*(t*t) = q*(r*t*t*g) := by ac_rfl
      _ ≤ q*q := h1
      _ ≤ p*t*t*t := h
      _ = (p*t)*(t*t) := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h2 (Nat.mul_pos ht ht)

/-- First-stage point cap after rounding. -/
theorem first_point_cap (p q t g r : Nat)
    (ht : 0 < t) (h : p*t*t*t ≤ 8*(q*q))
    (hr : q ≤ 2*r*t*t*g) : p ≤ r*r*(32*t*g*g) := by
  have hs := Nat.mul_le_mul hr hr
  have h2 : p*(t*t*t) ≤ (r*r*(32*t*g*g))*(t*t*t) := by
    calc
      p*(t*t*t) = p*t*t*t := by ac_rfl
      _ ≤ 8*(q*q) := h
      _ ≤ 8*((2*r*t*t*g)*(2*r*t*t*g)) := Nat.mul_le_mul_left 8 hs
      _ = (r*r*(32*t*g*g))*(t*t*t) := by
        simp only [show (32 : Nat) = 8*2*2 by decide]
        ac_rfl
  exact Nat.le_of_mul_le_mul_right h2 (Nat.mul_pos (Nat.mul_pos ht ht) ht)

/-- A ceil-divided block is bounded by an integer cap whenever the
original count is bounded by divisor times cap. -/
def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

theorem ceilDiv_cap (a b c : Nat) (hb : 0 < b) (h : a ≤ b*c) :
    ceilDiv a b ≤ c := by
  unfold ceilDiv
  apply (Nat.div_le_iff_le_mul hb).2
  rw [Nat.mul_comm b c] at h
  omega

/-- Both second-stage side caps are O(g^3), independently of the
original aspect ratio. P and Q are first-stage block side sizes. -/
theorem second_caps (P Q t g s : Nat)
    (hs : 0 < s) (hP : P ≤ 32*t*g*g) (hQ : Q ≤ 2*t*t*g)
    (ht : t ≤ 2*s*g) :
    ceilDiv P s ≤ 64*g*g*g ∧ ceilDiv Q (s*s) ≤ 8*g*g*g := by
  constructor
  · apply ceilDiv_cap P s _ hs
    calc
      P ≤ 32*t*g*g := hP
      _ ≤ 32*(2*s*g)*g*g := Nat.mul_le_mul_right g (Nat.mul_le_mul_right g (Nat.mul_le_mul_left 32 ht))
      _ = s*(64*g*g*g) := by
        simp only [show (64 : Nat) = 32*2 by decide]
        ac_rfl
  · apply ceilDiv_cap Q (s*s) _ (Nat.mul_pos hs hs)
    calc
      Q ≤ 2*t*t*g := hQ
      _ ≤ 2*(2*s*g)*(2*s*g)*g := Nat.mul_le_mul_right g (Nat.mul_le_mul (Nat.mul_le_mul_left 2 ht) ht)
      _ = (s*s)*(8*g*g*g) := by
        simp only [show (8 : Nat) = 2*2*2 by decide]
        ac_rfl

/-- Integer-scaled final energy: cap times membership controls the
sum of size times a rounded cube-root factor. -/
theorem bounded_weighted_sum (xs : List (Nat × Nat)) (c : Nat)
    (h : ∀ x ∈ xs, x.2 ≤ c) :
    (xs.map (fun x => x.1*x.2)).sum ≤ c * (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := Nat.mul_le_mul_left a.1 (h a (by simp))
    have hx := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    rw [Nat.mul_comm c a.1]
    omega

#print axioms floor_factor_two
#print axioms first_membership
#print axioms first_point_cap
#print axioms ceilDiv_cap
#print axioms second_caps
#print axioms bounded_weighted_sum

end AspectCrossoverAgent14
