import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace HomogeneousForwardBound74

-- If the root deficit is 1-1/c, its series denominator is exactly c.
theorem target_denominator (c u : Rat) (h : c*u=c-1) : 1+c*u=c := by grind

-- At the next step the denominator is 1+c-c^(1-d); write using the
-- reciprocated power R=c^(-d), avoiding negative integer powers.
theorem next_denominator (c R u : Rat) (h : u=1-R) :
  1+c*u=1+c-c*R := by grind

-- Elementary algebra behind the exact modular product conversion.
theorem cusp_transform (m a : Rat) (h : (1-m)*a=m) :
  (1-m)*(a+1)=1 := by grind

theorem cusp_implication (m X : Rat) (hm0 : 0 < m) (hm1 : m < 1)
    (hX : 1 < X) (h : (1-m)*(X-1)<m) : (1-m)*X < 1 := by grind

-- Lower bound on A_d=d^(d-1)-1-1/d; use d^(d-1)>=d^2 for d>=3.
theorem power_ge_square (d k : Nat) (hd : 1 <= d) (hk : 2 <= k) :
  d*d <= d^k := by
  obtain ⟨j,hj⟩ : ∃ j : Nat, k=2+j := ⟨k-2, by omega⟩
  rw [hj, Nat.pow_add]
  have hpos : 1 <= d^j := Nat.one_le_pow j d hd
  have h := Nat.mul_le_mul_left (d^2) hpos
  rw [Nat.mul_one] at h
  simpa [Nat.pow_succ] using h

-- If R is d^(d-1) and A=R-1-1/d, this establishes positivity and
-- A>=R/2 without requiring division in the hypotheses.
theorem tail_bound (d R A : Rat) (hd : 3 <= d) (hR : d*d <= R)
    (hA : d*A=d*R-d-1) : 1 < A /\ R <= 2*A := by
  have hdd := Rat.mul_nonneg (show 0 <= d-3 by grind) (show 0 <= d+3 by grind)
  have h3 := Rat.mul_nonneg (show 0 <= d-3 by grind) (show 0 <= R-9 by grind)
  constructor
  · by_cases hh : 1 < A
    · exact hh
    · have h := Rat.mul_le_mul_of_nonneg_left (show A <= 1 by grind) (show 0 <= d by grind)
      grind
  · by_cases hh : R <= 2*A
    · exact hh
    · have h := Rat.mul_le_mul_of_nonneg_left (show 2*A <= R by grind) (show 0 <= d by grind)
      grind

#print axioms target_denominator
#print axioms next_denominator
#print axioms cusp_transform
#print axioms cusp_implication
#print axioms power_ge_square
#print axioms tail_bound

end HomogeneousForwardBound74
