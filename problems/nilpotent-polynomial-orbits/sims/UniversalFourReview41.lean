import Std

namespace UniversalFourReview41

theorem base_bound (x : Int) (hx : 9 ≤ x) :
    81 * (x * (x - 1)^2 - 3*x + 2) ≥ 61*x^3 := by
  have hfactor : 81 * (x * (x - 1)^2 - 3*x + 2) - 61*x^3 =
      2 * ((x - 9) * (10*x^2 + 9*x) + 81) := by grind
  have hx0 : 0 ≤ x := by omega
  have hlinEq : 10*x^2 + 9*x = x*(10*x+9) := by grind
  have hlin : 0 ≤ 10*x^2 + 9*x := by
    rw [hlinEq]
    exact Int.mul_nonneg hx0 (by omega)
  have hprod : 0 ≤ (x - 9) * (10*x^2 + 9*x) :=
    Int.mul_nonneg (by omega) hlin
  omega

theorem q_bound (x Q : Int) (hx : 9 ≤ x) (hQ : x - 1 ≤ Q) :
    81 * (Q * (x*Q - 3) - 1) ≥ 61*x^3 := by
  have hfactor : Q*(x*Q-3) - (x-1)*(x*(x-1)-3) =
      (Q-(x-1))*(x*(Q+x-1)-3) := by grind
  have hx0 : 0 ≤ x := by omega
  have ht9 : 9 ≤ Q+x-1 := by omega
  have hmul : 81 ≤ x*(Q+x-1) :=
    Int.mul_le_mul hx ht9 (by omega) hx0
  have hsecond : 0 ≤ x*(Q+x-1)-3 := by omega
  have hprod : 0 ≤ (Q-(x-1))*(x*(Q+x-1)-3) :=
    Int.mul_nonneg (by omega) hsecond
  have hbase := base_bound x hx
  have hrewrite : (x-1)*(x*(x-1)-3)-1 = x*(x-1)^2-3*x+2 := by grind
  omega

theorem big_lower (x Q y : Int) (hx : 9 ≤ x) (hQ : x - 1 ≤ Q) (hy : 1 ≤ y) :
    729*(x-1)*(Q*(x*Q-3)-1)*y^3 ≥ 488*x^4*y^3 := by
  have hA : 8*x ≤ 9*(x-1) := by omega
  have hB := q_bound x Q hx hQ
  have hA0 : 0 ≤ 9*(x-1) := by omega
  have hB0 : 0 ≤ 61*x^3 := Int.mul_nonneg (by omega) (Int.pow_nonneg (by omega))
  have hprod := Int.mul_le_mul hA hB hB0 hA0
  have hy0 : 0 ≤ y^3 := by
    rw [Int.pow_succ]
    exact Int.mul_nonneg (Int.pow_nonneg (by omega)) (by omega)
  have hprod2 := Int.mul_le_mul_of_nonneg_right hprod hy0
  grind

theorem exceptional_c_not_integer (c : Int) : 20880*c ≠ 76560 := by
  omega

#print axioms base_bound
#print axioms q_bound
#print axioms big_lower
#print axioms exceptional_c_not_integer

end UniversalFourReview41
