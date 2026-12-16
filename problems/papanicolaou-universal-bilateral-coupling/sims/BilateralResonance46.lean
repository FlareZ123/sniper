import Std

namespace BilateralResonance46

/-- Two positive integer distances have product at least their sum minus one. -/
theorem positive_product (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    a + b - 1 ≤ a * b := by
  obtain ⟨x, rfl⟩ : ∃ x, a = x + 1 := ⟨a-1, by omega⟩
  obtain ⟨y, rfl⟩ : ∃ y, b = y + 1 := ⟨b-1, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- The diagonal gap at every integer site other than the two resonances.
    This is the integer part of the uniform complex diagonal estimate. -/
theorem two_resonance_gap (m n : Int) (hn : n ≠ 0) (hnm : n + m ≠ 0) :
    m.natAbs - 1 ≤ n.natAbs * (n+m).natAbs := by
  have ha : 1 ≤ n.natAbs := Int.natAbs_pos.mpr hn
  have hb : 1 ≤ (n+m).natAbs := Int.natAbs_pos.mpr hnm
  have ht := Int.natAbs_sub_le (n+m) n
  have he : n+m-n=m := by omega
  rw [he] at ht
  have hp := positive_product n.natAbs (n+m).natAbs ha hb
  omega

/-- A list of actual shifts in the recurrence, in row-to-column orientation. -/
def validWalk (w : List Int) : Prop :=
  ∀ s ∈ w, s = 2 ∨ s = -1

/-- A walk of L shifts cannot travel farther than 2L. -/
theorem displacement_bound (w : List Int) (hw : validWalk w) :
    w.sum.natAbs ≤ 2*w.length := by
  induction w with
  | nil => simp
  | cons s w ih =>
    have hs : s = 2 ∨ s = -1 := hw s (by simp)
    have htail : validWalk w := by
      intro t ht
      exact hw t (by simp [ht])
    have hsabs : s.natAbs ≤ 2 := by
      rcases hs with rfl | rfl <;> decide
    have ht := Int.natAbs_add_le s w.sum
    simp only [List.sum_cons, List.length_cons]
    have hi := ih htail
    omega

/-- Off-diagonal entries connecting the two resonance sites vanish
    in every walk term with too few shifts. -/
theorem no_short_resonance_walk (m : Int) (w : List Int)
    (hw : validWalk w) (hend : w.sum = m ∨ w.sum = -m)
    (hshort : 2*w.length < m.natAbs) : False := by
  have h := displacement_bound w hw
  rcases hend with hpos | hneg
  · rw [hpos] at h
    omega
  · rw [hneg, Int.natAbs_neg] at h
    omega

/-- Denominator-cleared return numerator at either resonant centre.
    The second resonance uses the same formula with k=-m. -/
theorem return_numerator (k : Int) :
    (k-1)*(k-2) - 2*(k*k-4) + (k+1)*(k+2) = 12 := by
  grind

/-- The leading return denominator is positive for an integer
    centre of absolute value at least three. -/
theorem centre_denom_pos (m : Int) (hm : 3 ≤ m.natAbs) :
    0 < (m*m-1)*(m*m-4) := by
  have hm' : m ≤ -3 ∨ 3 ≤ m := by omega
  have hsq : 9 ≤ m*m := by
    rcases hm' with h | h
    · have hp := Int.mul_nonneg (show 0 ≤ -m-3 by omega) (show 0 ≤ -m+3 by omega)
      grind
    · have hp := Int.mul_nonneg (show 0 ≤ m-3 by omega) (show 0 ≤ m+3 by omega)
      grind
  exact Int.mul_pos (by omega) (by omega)

/-- Exact first-order scalar displacement identity:
    solving -m*z + 6*b²/m⁴ = 0 yields the signed m^-5 coefficient.
    Written in denominator-cleared form, with no division by zero. -/
theorem displacement_identity (m t z : Int) (_hm : m ≠ 0)
    (h : m*m*m*m * (m*z) = 6*t) :
    m*m*m*m*m*z = 6*t := by grind

#print axioms positive_product
#print axioms two_resonance_gap
#print axioms displacement_bound
#print axioms no_short_resonance_walk
#print axioms return_numerator
#print axioms centre_denom_pos
#print axioms displacement_identity

end BilateralResonance46
