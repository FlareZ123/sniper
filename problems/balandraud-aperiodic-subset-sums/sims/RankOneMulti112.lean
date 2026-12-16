import Lean

/- Scalar parts of the multilevel character and virtual-bin reduction. -/

theorem twoPathAverage (t a w : Int) (ht : 1 ≤ t) :
    (4*t-2)*a ≤ t * max (4*a-w) (2*a+(t-1)*w) := by
  by_cases h : t*w ≤ 2*a
  · have hm : 4*a-w ≤ max (4*a-w) (2*a+(t-1)*w) := Int.le_max_left ..
    have hp := Int.mul_nonneg (show 0 ≤ t by omega) (show 0 ≤ max (4*a-w) (2*a+(t-1)*w)-(4*a-w) by omega)
    grind
  · have hm : 2*a+(t-1)*w ≤ max (4*a-w) (2*a+(t-1)*w) := Int.le_max_right ..
    have hp := Int.mul_nonneg (show 0 ≤ t by omega) (show 0 ≤ max (4*a-w) (2*a+(t-1)*w)-(2*a+(t-1)*w) by omega)
    have hq := Int.mul_nonneg (show 0 ≤ t-1 by omega) (show 0 ≤ t*w-2*a by omega)
    grind

theorem manyBinCap (k h n : Int) (hk : 2 ≤ k) (hn : h+1 ≤ 2*n) :
    2*(n+(k-1)*(h-n)) ≤ k*(h-1)+2 := by
  have hp := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ 2*n-h-1 by omega)
  grind

theorem denseStepLeft (d z : Int) (hz : z ≤ d-1) :
    (d-1)*z+z*(d-z) ≤ (d-1)*(z+1)+(z+1)*(d-z-1) := by grind

theorem denseStepRight (d b : Int) (hb : 1 ≤ b) :
    b*(d-b) ≤ (d-1)+(b-1)*(d-b+1) := by grind

theorem denseDifferenceCountMonotone (b d e : Int) (hb : 1 ≤ b) (hd : d ≤ e) :
    b*(d-b)*(e-1) ≤ b*(e-b)*(d-1) := by
  have hp := Int.mul_nonneg (show 0 ≤ b-1 by omega) (show 0 ≤ e-d by omega)
  have hq := Int.mul_nonneg (show 0 ≤ b by omega) hp
  grind

#print axioms twoPathAverage
#print axioms manyBinCap
#print axioms denseStepLeft
#print axioms denseStepRight
#print axioms denseDifferenceCountMonotone
