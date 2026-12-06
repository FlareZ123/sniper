import Std

namespace AcceleratedZoneAgent1

/-- The j-th backwards exponent, j=0 corresponding to the first thinning. -/
def a (j : Nat) : Nat := 2^j + j + 2

theorem a_zero : a 0 = 3 := by decide

theorem budget_identity (j : Nat) : a (j+1) + (j+1) = 2 * a j := by
  simp only [a, Nat.pow_succ]
  omega

theorem growth (j : Nat) : 2^j ≤ a j := by
  unfold a
  omega

theorem monotone_step (j : Nat) : a j < a (j+1) := by
  simp only [a, Nat.pow_succ]
  omega

theorem no_overshoot (j b : Nat) (h : 2 * a j < b) : a (j+1) < b := by
  have h' := budget_identity j
  omega

/-- Fixed-depth equalized-cost exponents with denominator 2^L. -/
def e (L i : Nat) : Nat := 2^L - 2^(L-i)

theorem e_zero (L : Nat) : e L 0 = 0 := by simp [e]

theorem equal_budget (L i : Nat) (h : i < L) :
    2 * e L (i+1) = 2^L + e L i := by
  have hsub : L - i = L - (i+1) + 1 := by omega
  have hpow : 2^(L-i) = 2^(L-(i+1)) * 2 := by rw [hsub, Nat.pow_succ]
  have hle : 2^(L-i) ≤ 2^L := Nat.pow_le_pow_right (by decide) (Nat.sub_le L i)
  unfold e
  omega

#print axioms budget_identity
#print axioms equal_budget
end AcceleratedZoneAgent1
