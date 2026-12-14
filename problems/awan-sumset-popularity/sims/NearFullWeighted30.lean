import Std

namespace NearFullWeighted30

theorem rowD (s x y L : Int) : (s-x) - (s-y-L) + x-y-L = 0 := by omega

theorem rowE (t x y Y : Int) : x-y+(t-x)-(t-y-Y)-Y = 0 := by omega

theorem halfSum (s t x y : Int) : (s-x+y)+(x+t-y)=s+t := by omega

theorem halfDiff (s t x y z w Y : Int) :
    (s-x-y)+(t-z-w-Y)=s+t-(x+y+z+w+Y) := by omega

theorem parityOther (s t x3 x4 y1 y2 L Y g : Int)
    (h1 : (s-x3-y1)%2=0) (h2 : (s-t)%2=0)
    (h3 : (L-Y)%2=0) (h4 : x3+x4+y1+y2+Y=2*g) :
    (x3-(t-y1))%2=0 ∧
    ((s-x4-L)-y2)%2=0 ∧ (x4-(t-y2-Y))%2=0 := by omega

theorem largePrimeGap (p g x : Int) (hp : p%2=1) (hx : 0<x) (hxg : x<g) (hg : g<p) :
    (2*(x-g))%p ≠ 0 := by
  intro h
  have hpos : 0 < 2*(g-x) := by omega
  have hlt : 2*(g-x) < 2*p := by omega
  have hne : 2*(g-x) ≠ p := by omega
  by_cases hs : 2*(g-x) < p
  · rw [Int.emod_eq_add_self_emod] at h
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at h
    omega
  · rw [Int.emod_eq_add_self_emod, Int.emod_eq_add_self_emod] at h
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at h
    omega

theorem minorIdentity (s t x y : Int) :
    (s-x)*(t-y)-x*y=s*t-s*y-t*x := by grind

theorem quarticSquare (a : Int) :
    16*(a+1)*(a+2)*(a+3)*(a+4) = (((2*a+5)*(2*a+5)-5)*((2*a+5)*(2*a+5)-5))-16 := by grind

theorem cutoffArithmetic (h A g : Int) (hA : 100*A ≤ h) (hg : g ≤ A) (hh : 0<h) :
    2*(h-A-2*g)>h ∧ 3*(h-A)-16*g>2*h := by omega

#print axioms rowD
#print axioms rowE
#print axioms halfSum
#print axioms halfDiff
#print axioms parityOther
#print axioms largePrimeGap
#print axioms minorIdentity
#print axioms quarticSquare
#print axioms cutoffArithmetic
end NearFullWeighted30
