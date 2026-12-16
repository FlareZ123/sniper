import Std

/-- The correct high-nonroot incidence cap is three times the low cap:
    |C_T(x')|/6 <= 3^(2k+1)/6 = (3/2) * 3^(2k-1). -/
theorem highClassIncidence37 (N m l h n nh : Nat)
    (partition : m + l + h + n = N)
    (smallCentralizers : 81 * (h + nh) <= 7 * N)
    (edges : 4 * m <= 9 * n + 27 * nh) :
    117 * (3 * n + 2 * l) >= 702 * h + 38 * N := by
  omega

/-- Equivalent weighted-coefficient bound, with the original 313/351 margin. -/
theorem highClassCoefficient37 (N m l h n nh : Nat)
    (partition : m + l + h + n = N)
    (smallCentralizers : 81 * (h + nh) <= 7 * N)
    (edges : 4 * m <= 9 * n + 27 * nh) :
    351 * (3 * m + l + 9 * h) <= 939 * N := by
  omega

/-- Strictly below the target when the population is nonempty. -/
theorem highClassCoefficientStrict37 (N m l h n nh : Nat)
    (positive : 0 < N)
    (partition : m + l + h + n = N)
    (smallCentralizers : 81 * (h + nh) <= 7 * N)
    (edges : 4 * m <= 9 * n + 27 * nh) :
    3 * m + l + 9 * h < 3 * N := by
  have bound := highClassCoefficient37 N m l h n nh partition smallCentralizers edges
  omega

#print axioms highClassIncidence37
#print axioms highClassCoefficient37
#print axioms highClassCoefficientStrict37
