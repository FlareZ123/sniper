import Std
namespace DesaiTwoMovingAgent71

-- Exact cubic reduction after first coefficient cancellation, and at Z2=0.
theorem cubicReduction (r v S1 S2 S3 D B Z2 Z3 : Rat)
    (hb : B = -2 + 9*r) (hs : S3 = (1-v)*S2+v*S1)
    (hz2 : Z2 = -(v+v^2)*D+B*S2-9*r^2*S1^2)
    (hz3 : Z3 = (v-v^3)*D-2*B*S3+45*r^2*S1*S2-6*r*S3-27*r^3*S1^3) :
    Z3 + (1-v)*Z2 = (1-v)*(2-15*r)*S2+(4-24*r)*v*S1
      +r^2*S1*(-9*(1-v)*S1+45*S2-27*r*S1^2) := by
  grind

theorem mixedCubic (gamma beta alphaN chi p V D : Rat)
    (h1 : D = -V) (h2 : V = -beta-p*alphaN) :
    gamma-2*beta+D+p*chi-p*V = gamma-beta-p*(-beta-alphaN-chi)+p^2*alphaN := by
  grind

def P (r : Rat) : Rat := 1806777*r^2-2507553*r+384866
def Q (r : Rat) : Rat := 1593577314*r^5-1398445398*r^4-2554727112*r^3+6627762651*r^2-2223867532*r+201424908

def U (r : Rat) : Rat := 976061726450424425372046591468510*r^4
     -685112259255912346658323968052182*r^3
     -1685193550847550933506640097915644*r^2
     +3763454637317691749859252746037021*r
     -701003631378829002343590428450102

def V (r : Rat) : Rat := -1106645948356490278199599310055*r+1341502310752072596393191858661

theorem bezout (r : Rat) : U r * P r + V r * Q r = 419515930779230721851528121263971856 := by
  unfold U V P Q
  grind

theorem noCommonRoot (r : Rat) (hP : P r = 0) (hQ : Q r = 0) : False := by
  have h := bezout r
  rw [hP, hQ] at h
  grind

def z2 (r x y v : Rat) : Rat :=
    (4+3*r)*x*y*v*(1+v)*(1+v^3)/(x+y*v^4)+(-2+9*r)*(x+y*v^2)-9*r^2*(x-y*v)^2

theorem signs : z2 (1/6) 2 1 (1/2) = 351/176 ∧
    z2 (1/6) 1 2 (1/8) = 13359/21856 ∧
    z2 (1/6) 2 1 (1/8) = -875841/699136 := by unfold z2; grind

#print axioms cubicReduction
#print axioms mixedCubic
#print axioms bezout
#print axioms noCommonRoot
#print axioms signs
end DesaiTwoMovingAgent71
