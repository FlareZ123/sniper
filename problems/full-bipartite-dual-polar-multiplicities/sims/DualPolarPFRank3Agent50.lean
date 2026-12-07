import Std
namespace DualPolarPFRank3
set_option maxHeartbeats 3000000

def f (q x : Rat) : Rat := x^3-(q^2+q+1)*x^2+(3*q^3+2*q^2+2*q-4)*x-6*q^3+2*q^2+2*q+1

theorem bracketLow (v : Rat) : 1000*f (11+v) (19/10) =
    -(300*v^3+7710*v^2+58530*v+113571) := by
  simp [f]
  grind

theorem bracketTwo (v : Rat) : f (11+v) 2 = 2*v^2+46*v+261 := by
  simp [f]
  grind

theorem bracketMid (v : Rat) : f (11+v) (3*(11+v)) = 18*v^3+593*v^2+6502*v+23728 := by
  simp [f]
  grind

theorem bracketUpper (v : Rat) : 8*f (11+v) ((9/2)*(11+v)) =
    -(54*v^4+1785*v^3+19775*v^2+74719*v+14347) := by
  simp [f]
  grind

theorem bracketTotal (v : Rat) : f (11+v) ((11+v)^2+(11+v)+1) =
    3*v^5+170*v^4+3851*v^3+43595*v^2+246642*v+557928 := by
  simp [f]
  grind

theorem smallRootEquation (q t : Rat) : f q (2-t) =
    2*q^2+2*q-3-(3*q^3-2*q^2-2*q+4)*t-(q^2+q-5)*t^2-t^3 := by
  simp [f]
  grind

theorem ratioBound (v : Rat) (hv : 0 ≤ v) :
    (3/2)*((9/2)*(11+v)) + 1 < (11+v)^2-(7/2)*(11+v)-1 := by
  have h2 : 0 ≤ v*v := Rat.mul_nonneg hv hv
  grind

theorem scalarTailBase : 16*19*3^9*10 < 4*32^9 := by decide

theorem scalarTailStep (n : Nat) : n+2 < 32*(n+1) := by omega

theorem phaseScalar : (4/31 : Rat) < 1/4 := by grind

theorem amplitudeScalar : (33/32 : Rat)^4 < 2 := by grind

theorem h3det (a b c d e : Int) :
    c*(c*c-d*b)-d*(b*c-d*a)+e*(b*b-c*a) =
      c^3+d^2*a+e*b^2-e*c*a-2*c*d*b := by grind

#print axioms bracketLow
#print axioms bracketTwo
#print axioms bracketMid
#print axioms bracketUpper
#print axioms bracketTotal
#print axioms smallRootEquation
#print axioms ratioBound
#print axioms scalarTailBase
#print axioms scalarTailStep
#print axioms phaseScalar
#print axioms amplitudeScalar
#print axioms h3det
end DualPolarPFRank3
