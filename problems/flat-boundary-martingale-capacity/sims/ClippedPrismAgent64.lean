import Std

/- Exact scalar algebra used in the clipped-prism capacity theorem.
   Analytic geometry, convexity, calculus, and transport are not formalized. -/

theorem axialPhaseCross (a d s : Rat) :
  (4-a*a)*(8-d/2+s) - (4-2*a*a/3)*(8-d+d/3+2*s) =
  -8*a*a/3 + d*(2/3+a*a/18) - s*(4-a*a/3) := by
  grind

theorem quarticDerivative (A b c B e q x : Rat) :
  (A+2*b*x-3*c*x*x)*(B*x+e*x*x+q) -
  (A*x+b*x*x-c*x*x*x)*(B+2*e*x) =
  A*q+2*b*q*x+(b*B-e*A-3*c*q)*x*x-2*c*B*x*x*x-c*e*x*x*x*x := by
  grind

theorem hingeEndDerivative (a d s : Rat) :
  let A := 4-2*a*a
  let b := 4*a*a/3
  let c := a*a/3
  let B := 8-d
  let e := d/3
  let q := 2*s
  (b-2*c)*(B+e+q)-(A+b-c)*(e-q) =
   -2*(-8*a*a/3+d*(2/3+a*a/18)-s*(4-a*a/3)) := by
  grind

theorem transverseMargin (a : Rat) :
  (4-2*a*a/3)-(10/21)*(8-8*a/7+(4-2*a*a)/16) =
  (1-a)/14+5*a/588+(17/28)*a*(1-a) := by
  grind

theorem phaseAtSixteenSquare (a : Rat) :
  -8*a*a/3+(26/15)*a = 169/600-(8/3)*(a-13/40)*(a-13/40) := by
  grind

theorem limitDerivative (a k : Rat) :
  (4-2*a*a)*(k*a/3) - (4*a*a/3)*(8-k*a) =
  (a/3)*(k*(4+2*a*a)-32*a) := by
  grind

theorem criticalSeparation (a k : Rat) (h : k*(4+2*a*a)=32*a) :
  k*(12+a*a)-48*a = k*(6-2*a*a) := by
  grind

theorem sqrtBracket68 :
  (7071/5000 : Rat)*(7071/5000) < 2 ∧
  2+1/(16*68*68 : Rat) < (14143/10000 : Rat)*(14143/10000) := by
  grind

theorem transitionBracket68 :
  (-1/6 : Rat)+(193/288)*(2929/5000)-(191/48)*(31/8)/68 < 0 := by
  grind

theorem transitionBracket69 :
  0 < (-1/6 : Rat)+(193/288)*(5857/10000)-(191/48)*(31/8)/69 := by
  grind

theorem transverseSqrt : (2 : Rat) < (10/7)*(10/7) := by grind

theorem slopeBound : (2 : Rat)+1/256 < (10/7)*(10/7) := by grind

#print axioms axialPhaseCross
#print axioms quarticDerivative
#print axioms hingeEndDerivative
#print axioms transverseMargin
#print axioms phaseAtSixteenSquare
#print axioms limitDerivative
#print axioms criticalSeparation
#print axioms sqrtBracket68
#print axioms transitionBracket68
#print axioms transitionBracket69
#print axioms transverseSqrt
#print axioms slopeBound
