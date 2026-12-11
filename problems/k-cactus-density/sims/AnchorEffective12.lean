import Std

/-! Integer rounding and exact scalar ledger for the effective anchored comparison.
The probabilistic estimates and generating functions are proved in the manuscript;
this file does not formalize them. -/
namespace AnchorEffective12

theorem log_scale : (1940 : Nat) * 100 * 10002^2 < 2000 * 99 * 10000^2 := by decide

theorem margin : (2000 : Nat) * 40 < 9 * 10000 := by decide

theorem moment_constant : (4 : Nat) * (6 * 49 + 6 * 50) < 20 * 3 * 49 := by decide

theorem weighted_error : (49 : Nat) * (14 * 40 * 10000^2 + 5 * 14 * 10000 * 10000 + 5 * 24 * 200000) + 70 * 125 * 10000^2 < 320 * 125 * 10000^2 := by decide

-- At k=3 the arithmetic reduction is m^2 >= m+h-1.
theorem k3_reduction (h m A : Int) (ha : A = (2*h-1)*m-h+1)
    (hm : m*m >= m+h-1) : 2*m*h-m*m <= A := by grind

-- At k=4 the arithmetic reduction is 20m <= 11h.
theorem k4_reduction (h m A : Int) (hm : m >= 0)
    (ha : A = (2*h-1)*m-h+2) (h2 : h+m >= 2)
    (hb : 20*m <= 11*h) : 40*(2*m*h-m*m) >= 29*A := by
  have p := Int.mul_nonneg hm (show 0 <= 11*h-20*m by omega)
  grind

theorem interval_margin (h m : Int) (hh : h >= 100)
    (hm : 20*m > 11*h) : (2*h-3)*m >= h*h+h-4 := by
  have p := Int.mul_nonneg (show 0 <= 2*h-3 by omega) (show 0 <= 20*m-11*h by omega)
  have q := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= 2*h-53 by omega)
  grind

theorem k3_small_m (h m A : Int) (hh : h >= 100) (hm : m >= 2)
    (ha : A = (2*h-1)*m-h+1) (hb : 2*A >= h*h) : 4*m >= h := by
  by_cases ht : 4*m >= h
  · exact ht
  · have p := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= h-4*m by omega)
    grind

theorem k3_square (h m : Int) (hh : h >= 100) (hm : m >= 2)
    (hb : 4*m >= h) : m*m >= m+h-1 := by
  have p := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= m-5 by omega)
  grind

#print axioms log_scale
#print axioms margin
#print axioms moment_constant
#print axioms weighted_error
#print axioms k3_reduction
#print axioms k4_reduction
#print axioms interval_margin
#print axioms k3_small_m
#print axioms k3_square
end AnchorEffective12
