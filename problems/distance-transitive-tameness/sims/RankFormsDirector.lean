import Std

/-! Scalar arithmetic behind the exact coupling theorem. Matrix rank, finite
field counts and Hall's theorem are established analytically, not in Lean. -/

theorem radialSlope (v g m b : Int) (h : v = g + m + b) :
    2*g + m = v + g - b := by omega

theorem sourceSaving (g m b : Int) :
    2*(g-b) + m + 2*b = 2*g+m := by omega

theorem couplingAtScale (p e d g m b : Int) :
    (p-g*e)*d + 2*g*e*(d-1) + m*e*(d-1) + b*e*d =
      (p+(g+m+b)*e)*d - e*(2*g+m) := by
  grind

theorem dualAtDoubleScale (p e d g m b : Int) :
    2*p*d + e*(g*(2*d-4)+m*(2*d-2)+b*2*d) =
      2*((p+(g+m+b)*e)*d - e*(2*g+m)) := by
  grind

theorem thresholdClears (g p e : Int) (h : p >= g*e) :
    p-g*e >= 0 := by omega

theorem twoUpdateDet (a b : Int) :
    1*1 - (-a)*(-b) = 1-a*b := by grind

theorem nonzeroPairComplement (c : Int) (h : c ≠ 0) (h1 : c ≠ 1) :
    1-c ≠ 0 ∧ 1-c ≠ 1 ∧ 1-(1-c)=c := by omega

#print axioms radialSlope
#print axioms sourceSaving
#print axioms couplingAtScale
#print axioms dualAtDoubleScale
#print axioms thresholdClears
#print axioms twoUpdateDet
#print axioms nonzeroPairComplement
