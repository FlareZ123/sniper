import Lean
import Lean.Elab.Tactic.Omega

namespace ScherbakA7A9Finite39

/-- Number of admissible c values for a fixed (a,b), with
    b < c < 5(a+b-1). -/
def cChoices (a b : Nat) : Nat :=
  5 * (a + b - 1) - (b + 1)

/-- Sum over every b in [a+1,7a-1], represented by its zero-based index. -/
def pairCount (a : Nat) : Nat :=
  (List.range (6 * a - 1)).foldl
    (fun total i => total + cChoices a (a + 1 + i)) 0

def maxC (a : Nat) : Nat := 40 * a - 11

theorem c_is_bounded (a b c : Nat)
    (hba : a < b) (hb : b < 7 * a)
    (hc : c < 5 * (a + b - 1)) : c ≤ maxC a := by
  simp [maxC]
  omega

theorem max_c_is_attained (a : Nat) (ha : 7 ≤ a) :
    ∃ b c, a < b ∧ b < 7 * a ∧ b < c ∧
      c < 5 * (a + b - 1) ∧ c = maxC a := by
  refine ⟨7 * a - 1, 40 * a - 11, ?_⟩
  simp [maxC]
  omega

theorem a7_pair_count : pairCount 7 = 5781 := by decide
theorem a8_pair_count : pairCount 8 = 7614 := by decide
theorem a9_pair_count : pairCount 9 = 9699 := by decide
theorem total_pair_count :
    pairCount 7 + pairCount 8 + pairCount 9 = 23094 := by
  rw [a7_pair_count, a8_pair_count, a9_pair_count]

theorem a7_max_c : maxC 7 = 269 := by decide
theorem a8_max_c : maxC 8 = 309 := by decide
theorem a9_max_c : maxC 9 = 349 := by decide


/-- Coefficients of the geometric polynomial G_m(z)=1+z+...+z^m. -/
def geomCoeff (m k : Nat) : Int := if k ≤ m then 1 else 0

/-- Coefficients of its formal derivative G'_m(z). -/
def geomDerivCoeff (m k : Nat) : Int :=
  if k < m then (k + 1 : Int) else 0

/-- Coefficientwise form of (1-z)G'_m(z)=G_m(z)-(m+1)z^m.
    This is the integer-polynomial identity used at the d=-1 root-of-unity
    specialization; it is checked for every coefficient index. -/
theorem geom_deriv_coeff_identity (m k : Nat) :
    geomDerivCoeff m k -
      (if k = 0 then 0 else geomDerivCoeff m (k - 1)) =
    geomCoeff m k - (if k = m then (m + 1 : Int) else 0) := by
  by_cases hk0 : k = 0
  · subst k
    simp [geomCoeff, geomDerivCoeff]
  · by_cases hkm : k = m
    · subst k
      simp [geomCoeff, geomDerivCoeff, hk0]
    · by_cases hkle : k ≤ m
      · have hklt : k < m := by omega
        have hprev : k - 1 < m := by omega
        simp [geomCoeff, geomDerivCoeff, hk0, hkm, hklt, hprev]
        all_goals omega
      · have hgt : m < k := by omega
        have hprev : ¬ k - 1 < m := by omega
        simp [geomCoeff, geomDerivCoeff, hk0, hkm, hgt, hprev]
        all_goals omega


theorem a10_pair_count : pairCount 10 = 12036 := by decide
theorem a11_pair_count : pairCount 11 = 14625 := by decide
theorem a12_pair_count : pairCount 12 = 17466 := by decide

theorem total_a10_a12_pair_count :
    pairCount 10 + pairCount 11 + pairCount 12 = 44127 := by
  rw [a10_pair_count, a11_pair_count, a12_pair_count]

theorem total_a7_a12_pair_count :
    pairCount 7 + pairCount 8 + pairCount 9 +
      pairCount 10 + pairCount 11 + pairCount 12 = 67221 := by
  rw [a7_pair_count, a8_pair_count, a9_pair_count,
    a10_pair_count, a11_pair_count, a12_pair_count]

theorem a10_max_c : maxC 10 = 389 := by decide
theorem a11_max_c : maxC 11 = 429 := by decide
theorem a12_max_c : maxC 12 = 469 := by decide

end ScherbakA7A9Finite39
