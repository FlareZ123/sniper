import Std

namespace ExactThreeSlack6

-- Integer, denominator-cleared core. The signed cap geometry is proved in the note.
theorem rightDeficitZero (d C D h u v B : Int)
    (hd : 0 < d) (hh : 1 ≤ h) (hC : 4*h < C) (hD : C < D)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hv2 : 2*v < d)
    (hB : 0 ≤ B)
    (hs : 2*h*D < (2*h+1)*C)
    (hn : (2*h+1)*v > 2*h*u+d*B)
    (hb : D*v-C*u ≤ d*B) : B = 0 := by
  by_cases hne : B = 0
  · exact hne
  · have hBp : 1 ≤ B := by omega
    have t1 := Int.mul_lt_mul_of_pos_left hn (show 0 < C by omega)
    have t2 := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ 2*h by omega)
    have t3 : (2*h*D-(2*h+1)*C)*v + C*d*B < 2*h*d*B := by grind
    have t4 := Int.mul_lt_mul_of_neg_left hv2 (show 2*h*D-(2*h+1)*C < 0 by omega)
    have t5 : (2*h*D-(2*h+1)*C)*d < 2*((2*h*D-(2*h+1)*C)*v) := by grind
    have t6 := Int.mul_lt_mul_of_pos_right hC hd
    have t7 := Int.mul_nonneg (show 0 ≤ B-1 by omega) (show 0 ≤ C-4*h by omega)
    have t8 := Int.mul_nonneg (show 0 ≤ B-1 by omega) (show 0 ≤ C by omega)
    have t9 : 4*h*B < C*(2*B-1) := by grind
    have t10 := Int.mul_lt_mul_of_pos_right t9 hd
    have t11 := Int.mul_nonneg (show 0 ≤ 2*h by omega) (show 0 ≤ D-C by omega)
    have t12 := Int.mul_nonneg t11 (show 0 ≤ d by omega)
    grind

theorem firstLeftDeficitZero (d u v B : Int)
    (hd : 0 < d) (hv : 0 ≤ v) (hu : 2*u < d)
    (hB : 0 ≤ B) (hnd : 2*u > 2*v+d*B) : B = 0 := by
  by_cases h : B = 0
  · exact h
  · have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ B by omega) (show 0 ≤ d by omega)
    omega

theorem tightLeftConsumesDeficit (d C D u v B : Int)
    (hd : 0 < d) (hC : 0 < C) (hD : D < 2*C)
    (hv : 0 ≤ v) (hu : 2*v < u) (hB : 0 ≤ B)
    (hbd : C*u-D*v ≤ d*B) : 1 ≤ B := by
  have t1 := Int.mul_lt_mul_of_pos_left hu hC
  have t2 := Int.mul_le_mul_of_nonneg_right (show D ≤ 2*C by omega) hv
  have t3 : 0 < C*u-D*v := by grind
  by_cases h : 1 ≤ B
  · exact h
  · have hz : B = 0 := by omega
    simp [hz] at hbd
    omega

theorem tightRightImpossible (C D u v : Int)
    (hC : 0 < C) (hD : C < D) (hu : 0 ≤ u) (hv : 2*u < v)
    (hb : D*v-C*u ≤ 0) : False := by
  have t1 := Int.mul_lt_mul_of_pos_left hv (show 0 < D by omega)
  have t2 := Int.mul_le_mul_of_nonneg_right (show C ≤ 2*D by omega) hu
  grind

theorem rightMass (d C D u v : Int)
    (hd : 0 < d) (hC : 0 < C) (hD : C < D) (hs : 2*D < 3*C)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hnd : 2*u < 3*v) (hsmall : 3*u < d) :
    9*(C*u-D*v) < C*d := by
  have t1 := Int.mul_lt_mul_of_pos_left hnd (show 0 < D by omega)
  have t2 := Int.mul_lt_mul_of_pos_left hsmall (show 0 < 3*C-2*D by omega)
  have t3 := Int.mul_lt_mul_of_pos_right hD hd
  grind

theorem rightMassHalf (d C D u v : Int)
    (hd : 0 < d) (hC : 0 < C) (hD : C < D) (hs : 2*D < 3*C)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hnd : 2*u < 3*v) (hsmall : 2*u < d) :
    6*(C*u-D*v) < C*d := by
  have t1 := Int.mul_lt_mul_of_pos_left hnd (show 0 < D by omega)
  have t2 := Int.mul_lt_mul_of_pos_left hsmall (show 0 < 3*C-2*D by omega)
  have t3 := Int.mul_lt_mul_of_pos_right hD hd
  grind

theorem lastMassSmall (d C D u v : Int)
    (hC : 0 < C) (hD : 0 ≤ D) (hv : 0 ≤ v) (hu : 3*u < d) :
    3*(C*u-D*v) < C*d := by
  have t := Int.mul_lt_mul_of_pos_left hu hC
  have t2 := Int.mul_nonneg hD hv
  grind

theorem lastMassExtra (d C D u v : Int)
    (hC : 0 < C) (hD : C < D) (hv : 0 ≤ v)
    (hnd : 4*u < 2*d+2*v) : 2*(C*u-D*v) < C*d := by
  have t := Int.mul_lt_mul_of_pos_left hnd hC
  have t2 := Int.mul_le_mul_of_nonneg_right (show C ≤ 2*D by omega) hv
  grind

theorem fourRowsNoExtra (d C A B : Int)
    (hd : 0 < d) (hC : 14 ≤ C) (hm : A+B=d*(C-5))
    (hA : 6*A < C*d) (hB : 3*B < C*d) : False := by
  have t := Int.mul_le_mul_of_nonneg_right (show 10 ≤ C by omega) (show 0 ≤ d by omega)
  grind

theorem fourRowsExtra (d C A B : Int)
    (hd : 0 < d) (hC : 14 ≤ C) (hm : A+B=d*(C-5))
    (hA : 9*A < C*d) (hB : 2*B < C*d) : False := by
  have t := Int.mul_le_mul_of_nonneg_right (show 90 ≤ 7*C by omega) (show 0 ≤ d by omega)
  grind

theorem fiveRows (d C A B : Int)
    (hd : 0 < d) (hC : 18 ≤ C) (hm : A+B=d*(C-8))
    (hA : 9*A < C*d) (hB : 3*B < C*d) : False := by
  have t := Int.mul_le_mul_of_nonneg_right (show 72 ≤ 5*C by omega) (show 0 ≤ d by omega)
  grind

#print axioms rightDeficitZero
#print axioms firstLeftDeficitZero
#print axioms tightLeftConsumesDeficit
#print axioms tightRightImpossible
#print axioms rightMass
#print axioms rightMassHalf
#print axioms lastMassSmall
#print axioms lastMassExtra
#print axioms fourRowsNoExtra
#print axioms fourRowsExtra
#print axioms fiveRows
end ExactThreeSlack6
