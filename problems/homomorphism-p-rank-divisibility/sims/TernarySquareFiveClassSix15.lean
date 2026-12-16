import Std

/-- The nonnormal/normal breadth estimate suffices for the incidence gap. -/
theorem classSixIncidence (N m l h n nh : Nat)
    (partition : m + l + h + n = N)
    (mid : 9 * (h + nh) <= N)
    (edges : 4 * m <= 9 * n + 18 * nh) :
    39 * (3 * m + l + 9 * h) <= 111 * N := by
  omega

/-- Strict gap for any nonempty normalized set. -/
theorem classSixIncidenceStrict (N m l h n nh : Nat)
    (positive : 0 < N)
    (partition : m + l + h + n = N)
    (mid : 9 * (h + nh) <= N)
    (edges : 4 * m <= 9 * n + 18 * nh) :
    3 * m + l + 9 * h < 3 * N := by
  have b := classSixIncidence N m l h n nh partition mid edges
  omega

/-- After writing the extraspecial half-rank as s=5+t, the
    correction exponent is t²+4t+21 and the target t²+8t+21. -/
theorem classSixProjectionGap (t : Nat) (positive : 0 < t) :
    t*t + 4*t + 21 < t*t + 8*t + 21 := by
  omega

#print axioms classSixIncidence
#print axioms classSixIncidenceStrict
#print axioms classSixProjectionGap
