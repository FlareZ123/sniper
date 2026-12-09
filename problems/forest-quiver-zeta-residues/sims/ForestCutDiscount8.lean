import Std

namespace ForestCutDiscount8

/-- The extra hull-cut charge pays for every ineffective outside block. -/
theorem cut_charge (D g e h bad c active : Int)
    (hd : D ≤ g - 1 - e) (he : e ≥ g - h + bad)
    (hh : h ≤ c + active + bad) : D ≤ c - 1 + active := by
  omega

/-- With one private sink, the selected bad singleton consumes two cuts. -/
theorem double_charge (D h k bad N B : Int)
    (hd : D ≤ h - 1 - 2*bad) (hh : h ≤ 1+k)
    (hn : k - bad ≤ N-B) (hb : 0 ≤ bad) : D ≤ N-B := by
  omega

/-- A raw saturation loss of one scale is unaffordable in the residual budget. -/
theorem saturation_slack (L s d b eps : Int)
    (hL : 2*L ≤ 2*b-eps) (hb : 2*b < d)
    (he : 0 < eps) (hs : d ≤ s) (hd : 0 < d) : 3*L < 2*s := by
  omega

/-- Coarse eligible outward cost cannot reach its full required total. -/
theorem repeated_coarse (A d b eps O : Int)
    (h : d + (A+2*d) + 2*O + (2*d-2*b+eps) ≤ 3*A)
    (hb : 2*b < d) (he : 0 < eps) : O < A-2*d := by
  omega

/-- Once coarse cost is at most A-3d, finer cost is at least d. -/
theorem finer_budget (A d Oc Of : Int)
    (h : A-2*d ≤ Oc+Of) (hc : Oc ≤ A-3*d) : d ≤ Of := by
  omega

/-- Three or more finer arms are necessary when each costs at most d/3. -/
theorem three_finer (d n : Int) (hd : 0 < d)
    (h : 3*d ≤ n*d) : 3 ≤ n := by
  by_cases hn : 3 ≤ n
  · exact hn
  · have hn' : n ≤ 2 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hn' (Int.le_of_lt hd)
    omega

/-- Arbitrary positive masses: three private leaves and a center consume 4. -/
theorem small_b_exclusion (b eps n R : Int)
    (hr : R = 2*b-eps) (he : 0 < eps) (hn : 3 ≤ n)
    (h : n+1 ≤ R) : 3 ≤ b := by
  omega

/-- Pure ternary total: incoming odd-sink penalty plus two per outgoing arm. -/
theorem pure_ternary_b (b eps n R : Int)
    (hr : R = 2*b-eps) (he : 0 < eps) (hn : 3 ≤ n)
    (h : 2+2*n+1 ≤ R) : 5 ≤ b := by
  omega

/-- Exact lower cost and zero slack force all discounts to vanish. -/
theorem zero_slack (C O A P : Int)
    (h : 2*A ≤ C+O-P) (he : C+O=2*A) (hp : 0≤P) : P=0 := by
  omega

end ForestCutDiscount8

#print axioms ForestCutDiscount8.cut_charge
#print axioms ForestCutDiscount8.double_charge
#print axioms ForestCutDiscount8.saturation_slack
#print axioms ForestCutDiscount8.repeated_coarse
#print axioms ForestCutDiscount8.finer_budget
#print axioms ForestCutDiscount8.three_finer
#print axioms ForestCutDiscount8.small_b_exclusion
#print axioms ForestCutDiscount8.pure_ternary_b
#print axioms ForestCutDiscount8.zero_slack
