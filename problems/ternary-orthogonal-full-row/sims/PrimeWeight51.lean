import Std

namespace PrimeWeight51

/-- The diagonal-column bound for an integral projection onto a balanced
    eigenvalue plus or minus 6 space, after the analytic L1 estimate. -/
theorem scale_ge_twelve (L d : Nat) (hd : 0 < d)
    (h : 12 * d <= L * d) : 12 <= L := by
  by_cases hn : 12 <= L
  · exact hn
  · have hL : L < 12 := by omega
    have ht := Nat.mul_lt_mul_of_pos_right hL hd
    omega

/-- At the equality scale, any positive diagonal is one if the excess
    of the squared norm over the L1 norm is zero. -/
theorem equality_diag (d : Nat) (hd : 0 < d) (h : d*d <= d) : d = 1 := by
  by_cases hn : d = 1
  · exact hn
  · have h2 : 2 <= d := by omega
    have hmul := Nat.mul_le_mul_right d h2
    omega

/-- For q >= 29, the t >= 5 full-column case exceeds the minor budget. -/
theorem large_t_contradiction (q : Nat) (hq : 29 <= q) :
    288*(q+1) < q*(16*q-24) := by
  have h : 440 <= 16*q-24 := by omega
  have hmul := Nat.mul_le_mul_left q h
  omega

/-- For q >= 29, the t = 4 refined full-column case exceeds the budget. -/
theorem t_four_contradiction (q : Nat) (hq : 29 <= q) :
    162*(q+1) < 7*q*(q-3) := by
  have h : 26 <= q-3 := by omega
  have hmul := Nat.mul_le_mul_left (7*q) h
  omega

/-- In the t=4 case, the maximal number a of type-2q rows satisfies
    9a<=q.  This bounds the number z of missing entries in any column. -/
theorem t_four_ratio (q a z ell : Nat) (he : 1 <= ell) (he3 : ell <= 3)
    (ha : 9*a <= q) (hz : q*ell <= 6*z+6*a) :
    7*q*ell <= 54*z*(4-ell) := by
  have cases : ell = 1 ∨ ell = 2 ∨ ell = 3 := by omega
  rcases cases with h | h | h
  · subst ell; simp at hz ⊢; omega
  · subst ell; omega
  · subst ell; omega

/-- Exact row-weight and prime-capacity arithmetic in the two extremal cases. -/
theorem zero_bound_329 : (329-5) / 36 = (9 : Nat) := by decide
theorem zero_bound_259 : (259-7) / 36 = (7 : Nat) := by decide
theorem capacity_259 : 12+14+18+20+24+32+34 = (154 : Nat) := by decide
theorem capacity_259_six : 12+14+18+20+24+32 = (120 : Nat) := by decide
theorem capacity_329 : 14+18+20+24+30+32+40 = (178 : Nat) := by decide

#print axioms scale_ge_twelve
#print axioms equality_diag
#print axioms large_t_contradiction
#print axioms t_four_contradiction
#print axioms t_four_ratio
#print axioms zero_bound_329
#print axioms zero_bound_259
#print axioms capacity_259
#print axioms capacity_259_six
#print axioms capacity_329

end PrimeWeight51
