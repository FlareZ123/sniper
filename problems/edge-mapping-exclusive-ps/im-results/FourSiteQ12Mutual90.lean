import Std

namespace FourSiteQ12Mutual90

/-- The arithmetic of the improved zero-charge inequality.  `d` is 1
    exactly when m=1, otherwise 0; `z` counts good zeros at the q12 row.
    The graph-theoretic hypotheses, including absence of a bad zero for
    mutual degree one, are separate from this scalar deduction. -/
theorem sharpened_charge
    (n S Du p o B I m z d H Zs Zt : Nat)
    (parity : 8 <= S + Du + o) (du : Du <= 3) (ob : o <= 1)
    (hall : z <= m)
    (rowcap : Zs + Zt + d <= 2*B + I + z)
    (site : 3 + Du + p <= H + Zt)
    (sat : n + 2*S + H + 2*B <= 24 + Zs) :
    n + p + d <= 8 + I + m + 2*o := by omega

/-- At p=0 each mutual neighbor contributes an unused zero membership
    at y, so m more zero credits must be charged. -/
theorem pathless_charge
    (n S Du o B I m z d H Zs Zt : Nat)
    (parity : 8 <= S + Du + o) (du : Du <= 3) (ob : o <= 1)
    (hall : z <= m)
    (rowcap : Zs + Zt + d <= 2*B + I + z)
    (site : 3 + Du + m <= H + Zt)
    (sat : n + 2*S + H + 2*B <= 24 + Zs) :
    n + d <= 8 + I + 2*o := by omega

theorem pathless_one_mutual_even_impossible (n I : Nat)
    (support : 9 <= n) (univ : I <= 1)
    (charge : n + 1 <= 8 + I) : False := by omega

/-- After the pure/mixed component obstructions, p=0 can only have
    m=2, o=1. Each of those two unit rows needs another mutual source,
    so B>=3. For m=3,B=3 all unit rows have mutual degree one and each
    supplies a positive actual tag at y; hence p>=2. -/
theorem finite_support_cover
    (n p B I m o d : Nat)
    (support : 9 <= n) (weak : n + 2*B <= 18)
    (mutual_le : m <= B) (mcap : m <= 3) (univ : I <= 1)
    (ob : o <= 1) (positive : 1 <= B)
    (d1 : m = 1 -> d = 1)
    (few : B <= 2 -> I = 0)
    (star : B = 3 -> I = 1 -> m = 1)
    (charge : n + p + d <= 8 + I + m + 2*o)
    (pathless : p = 0 -> m = 2 ∧ o = 1 ∧ 3 <= B ∧ n + d <= 8 + I + 2*o)
    (triple : B = 3 -> m = 3 -> 2 <= p) :
    (B = 1 ∧ n = 9 ∧ p = 1 ∧ o = 1) ∨
    (B = 2 ∧ n <= 11) ∨ (B = 3 ∧ n <= 11) ∨
    (B = 4 ∧ n <= 10) := by
  have bcap : B <= 4 := by omega
  by_cases b1 : B = 1
  · have j0 := few (by omega : B <= 2)
    have hp : p > 0 := by
      by_cases hp0 : p = 0
      · have hh := pathless hp0
        omega
      · omega
    by_cases hm : m = 1
    · have dd := d1 hm
      omega
    · omega
  by_cases b2 : B = 2
  · have j0 := few (by omega : B <= 2)
    have hp : p > 0 := by
      by_cases hp0 : p = 0
      · have hh := pathless hp0
        omega
      · omega
    omega
  by_cases b3 : B = 3
  · by_cases hp : p = 0
    · have h := pathless hp
      omega
    by_cases hI : I = 1
    · have hm := star b3 hI
      have dd := d1 hm
      omega
    by_cases hm : m = 3
    · have h := triple b3 hm
      omega
    · omega
  omega

/-- Exact equality for B=1: all sites odd, four odd supported saturated
    centers, and exactly two zero credits in total. -/
theorem one_mutual_equality
    (S Du H Zs Zt : Nat)
    (du : Du <= 3) (odd : 7 <= S + Du)
    (zero : Zs + Zt <= 2)
    (site : 4 + Du <= H + Zt)
    (sat : 9 + 2*S + H + 2 <= 24 + Zs) :
    S = 4 ∧ Du = 3 ∧ Zs + Zt = 2 ∧ H + Zt = 7 := by omega

end FourSiteQ12Mutual90
#print axioms FourSiteQ12Mutual90.sharpened_charge
#print axioms FourSiteQ12Mutual90.pathless_charge
#print axioms FourSiteQ12Mutual90.pathless_one_mutual_even_impossible
#print axioms FourSiteQ12Mutual90.finite_support_cover
#print axioms FourSiteQ12Mutual90.one_mutual_equality
