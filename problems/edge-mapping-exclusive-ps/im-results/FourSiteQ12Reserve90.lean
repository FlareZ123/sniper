import Std

namespace FourSiteQ12Reserve90

/-- Scalar consequences of the four-site charge, Hall, and support reserve.
    I counts universal mutual unit sites; m and a are the mutual degree and
    asymmetric indegree of the size-12 site.  The graph lemmas supplying
    these hypotheses are NOT formalized in this file. -/
theorem no_asymmetric_incoming
    (n B I m a p o : Nat)
    (weak : n + 2*B <= 18)
    (strong : n + p <= 9 + I + m + o)
    (m_le_B : m <= B)
    (distinct : m + a <= 3)
    (one_universal : I <= 1)
    (few_edges : B <= 2 -> I = 0)
    (star : B = 3 -> I = 1 -> m = 1)
    (odd_bit : o <= 1)
    (path : a > 0 -> 1 <= p)
    (reserve : a > 0 -> 12 <= n) : a = 0 := by
  by_cases ha : a = 0
  · exact ha
  have ha' : a > 0 := by omega
  have hp := path ha'
  have hn := reserve ha'
  have hm : m = 2 := by omega
  have hI : I = 1 := by omega
  have hB : B <= 3 := by omega
  have hB' : B = 3 := by
    by_cases h : B <= 2
    · have hz := few_edges h
      omega
    · omega
  have hz := star hB' hI
  omega

/-- B=0 leaves no zero membership by Hall in maximal rows. -/
theorem mutual_free_reduction
    (n S Du p o : Nat)
    (support : 9 <= n)
    (saturated_odd : 4 <= S)
    (unit_odd : Du <= 3)
    (special_odd : o <= 1)
    (parity_demand : 8 <= S + Du + o)
    (charge : n + 2*S + Du + p + 3 <= 24) :
    o = 1 ∧ n <= 10 ∧ p <= 1 ∧
      (p = 1 -> n = 9 ∧ S = 4 ∧ Du = 3) := by
  omega

/-- At p=1, equality in the path budget fixes all site and saturated paths.
    H is total site paths, P is total saturated paths. -/
theorem mutual_free_one_path_equality
    (H P u0 u1 u2 : Nat)
    (unit0 : 2 <= u0) (unit1 : 2 <= u1) (unit2 : 2 <= u2)
    (Hdef : H = u0 + u1 + u2 + 1)
    (sat : 17 <= P) (budget : H + P = 24) :
    H = 7 ∧ P = 17 ∧ u0 = 2 ∧ u1 = 2 ∧ u2 = 2 := by omega

end FourSiteQ12Reserve90
#print axioms FourSiteQ12Reserve90.no_asymmetric_incoming
#print axioms FourSiteQ12Reserve90.mutual_free_reduction
#print axioms FourSiteQ12Reserve90.mutual_free_one_path_equality
