import Std

theorem paid_gap_strict (a x y z : Int) (ha : 0 < a) (hm : x+z=2*y) :
    1 <= 2*(y/a)-x/a-z/a+2 := by
  have hl := Int.ediv_mul_le x (by omega : a ≠ 0)
  have hr := Int.ediv_mul_le z (by omega : a ≠ 0)
  have hy : y < (y/a+1)*a := (Int.ediv_lt_iff_lt_mul ha).mp (by omega)
  rw [Int.add_mul, Int.one_mul] at hy
  by_cases h : 1 <= 2*(y/a)-x/a-z/a+2
  · exact h
  · exfalso
    have hs : (2*(y/a)+2)*a <= (x/a+z/a)*a :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    simp only [Int.add_mul, Int.mul_assoc] at hs
    omega

theorem weighted_forced_second_cap (d A h p tV V : Int)
    (hp : d-2*A <= p) (ht : h+2*A-V < tV) :
    d < p+tV-h+V := by omega

theorem pay_by_larger (U V x y X Y : Int) (_hU : 0 < U) (hV : U <= V)
    (hx : X <= x) (hy : Y <= y) :
    0 < x+(y+2*V)-X-Y-U-V+2 := by omega

theorem pay_by_both (U V x y X Y : Int) (hx : X <= x) (hy : Y <= y) :
    0 < (x+U)+(y+V)-X-Y-U-V+2 := by omega

theorem tall_vertical (M U A Y : Int) (_hU : 0 < U)
    (hm : 6*U <= M) (ha : 2*A < M) (hy : 2*M < 3*Y) :
    A+U < Y := by omega

#print axioms paid_gap_strict
#print axioms weighted_forced_second_cap
#print axioms pay_by_larger
#print axioms pay_by_both
#print axioms tall_vertical
