import Std

namespace ForestDeficitDirector

/-- The lower mass bound and the strict upper exponent bound isolate one multiple. -/
theorem isolatedMultiple (r M w d C j : Int)
    (hr : 1 <= r) (hM : 0 < M) (hw : 0 < w) (hd : 2 <= d)
    (hC : C < M) (hcharge : d*w - ((r-1)*M+2*w) <= C)
    (hj : (r*(d-1)-1)*M+C = j*(r*M+w)) :
    j = d-2 := by
  have hK : 0 < r*M+w := by
    have := Int.mul_pos (show 0 < r by omega) hM
    omega
  have hdw : 0 < (d-1)*w := Int.mul_pos (by omega) hw
  have hlow : (d-2)*(r*M+w) <= j*(r*M+w) := by
    rw [← hj]
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc, Int.one_mul] at *
    have hcomm : d*(r*M) = r*(d*M) := by rw [← Int.mul_assoc, Int.mul_comm d r, Int.mul_assoc]
    omega
  have hupp : j*(r*M+w) < (d-1)*(r*M+w) := by
    rw [← hj]
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc, Int.one_mul] at *
    have hcomm : d*(r*M) = r*(d*M) := by rw [← Int.mul_assoc, Int.mul_comm d r, Int.mul_assoc]
    omega
  have h1 := Int.le_of_mul_le_mul_right hlow hK
  have h2 := Int.lt_of_mul_lt_mul_right hupp (Int.le_of_lt hK)
  omega

/-- At the isolated multiple the lower mass charge is saturated. -/
theorem saturatedCharge (r M w d C : Int)
    (h : (r*(d-1)-1)*M+C = (d-2)*(r*M+w)) :
    C = d*w-((r-1)*M+2*w) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc, Int.one_mul] at *
  have hcomm : d*(r*M) = r*(d*M) := by rw [← Int.mul_assoc, Int.mul_comm d r, Int.mul_assoc]
  omega

/-- At rank at least three, the maxima occupy strictly less than half
of the all-leaf multiplier. -/
theorem highRankBudget (r M w a b S : Int)
    (hr : 2 <= r) (_hM : 0 < M) (hw : 0 < w)
    (hS : S < M) (hB : b*w < S)
    (hres : S = a*w-(r-1)*M) : r*b < a := by
  have hbw : b*w < M := by omega
  have hmul := Int.mul_lt_mul_of_pos_left hbw (show 0 < r-1 by omega)
  have hprod : (r*b)*w < a*w := by
    rw [Int.mul_assoc]
    simp only [Int.sub_mul] at hmul hres
    omega
  exact Int.lt_of_mul_lt_mul_right hprod (Int.le_of_lt hw)

/-- Large lighter-leaf block implies strict isolation of its minimum order. -/
theorem highRankIsolation (r M w a b S : Int)
    (hr : 2 <= r) (hM : 0 < M) (hw : 0 < w) (hb : 0 <= b)
    (hS : S < M) (hB : b*w < S)
    (hres : S = a*w-(r-1)*M) :
    b < a-b ∧ a+1 <= 2*(a-b) := by
  have h := highRankBudget r M w a b S hr hM hw hS hB hres
  have hh := Int.mul_le_mul_of_nonneg_right hr hb
  omega

/-- The primitive order exceeds every possible singular multiplier. -/
theorem primitiveOrderBound (r a gv t : Int)
    (_hr : 1 <= r) (ha : 0 < a) (_hg : 0 < gv)
    (ht : r*gv < t) (hcharge : a*(t-r*gv) < r*gv) : a < t := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show 1 <= t-r*gv by omega) (Int.le_of_lt ha)
  omega

/-- No integer multiplier lies strictly between 1 and 2. -/
theorem noIntegerRatio (a b k : Int)
    (hb : 0 < b) (h1 : b < a) (h2 : a < 2*b) : a ≠ k*b := by
  intro h
  have hlo : 1 < k := by
    apply Int.lt_of_mul_lt_mul_right (a := b) _ (Int.le_of_lt hb)
    omega
  have hhi : k < 2 := by
    apply Int.lt_of_mul_lt_mul_right (a := b) _ (Int.le_of_lt hb)
    omega
  omega

/-- Rank >=3 excludes the order-six Zsigmondy exception at the first pole. -/
theorem noSix (r gv t : Int) (hr : 2 <= r) (hg : 2 <= gv)
    (hlo : r*gv < t) (hhi : t < (r+1)*gv) : t ≠ 6 := by
  intro h
  have h1 := Int.mul_le_mul_of_nonneg_right hr (show 0 <= gv by omega)
  have hg2 : gv = 2 := by omega
  subst gv
  omega

end ForestDeficitDirector

#print axioms ForestDeficitDirector.isolatedMultiple
#print axioms ForestDeficitDirector.saturatedCharge
#print axioms ForestDeficitDirector.highRankBudget
#print axioms ForestDeficitDirector.highRankIsolation
#print axioms ForestDeficitDirector.primitiveOrderBound
#print axioms ForestDeficitDirector.noIntegerRatio
#print axioms ForestDeficitDirector.noSix
