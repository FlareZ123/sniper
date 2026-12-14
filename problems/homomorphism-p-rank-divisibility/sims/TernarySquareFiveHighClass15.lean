import Std

/-- Exact cleared-denominator form of the weighted signed-incidence bound. -/
theorem highClassIncidence (N m l h n nh : Nat)
    (partition : m + l + h + n = N)
    (mid : 81 * (h + nh) <= 7 * N)
    (edges : 4 * m <= 9 * n + 18 * nh) :
    351 * (3 * m + l + 9 * h) <= 939 * N := by
  omega

/-- In particular, the magnitude is strictly below the target if N is nonzero. -/
theorem highClassIncidenceStrict (N m l h n nh : Nat)
    (positive : 0 < N)
    (partition : m + l + h + n = N)
    (mid : 81 * (h + nh) <= 7 * N)
    (edges : 4 * m <= 9 * n + 18 * nh) :
    3 * m + l + 9 * h < 3 * N := by
  have bound := highClassIncidence N m l h n nh partition mid edges
  omega

#print axioms highClassIncidence
#print axioms highClassIncidenceStrict
