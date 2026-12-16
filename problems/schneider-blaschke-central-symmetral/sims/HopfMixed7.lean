import Std

namespace HopfMixed7
open Lean.Grind

/- Arithmetic only. The analytic continuation, factorization, curvature and
   topological arguments in the accompanying manuscript are not kernel formalized. -/

theorem parityObstruction (n q : Int) (hn : n % 2 = 1) :
    5*n*(n-2) ≠ 24*q*q := by
  intro h
  have hn2 : (n-2) % 2 = 1 := by omega
  have hp : (5*n*(n-2)) % 2 = 1 := by
    have h5 : (5*n) % 2 = 1 := by rw [Int.mul_emod]; simp [hn]
    rw [Int.mul_emod]; simp [h5, hn2]
  have hq : (24*q*q) % 2 = 0 := by
    have h24 : (24*q) % 2 = 0 := by rw [Int.mul_emod]; simp
    rw [Int.mul_emod]; simp [h24]
  omega

def F0 {R : Type u} [CommRing R] (d e : R) : R := 2*d*e+d-3*e
def F1 {R : Type u} [CommRing R] (d e : R) : R := 5*F0 d e*(d-1)^2-24*(d-e)
def P {R : Type u} [CommRing R] (s t : R) : R := 5*s^2+10*s*t-10*s-40*t-28
def Q {R : Type u} [CommRing R] (s t : R) : R := -10*s*t+18*s-20*t^2+100*t

theorem symmetricDifference {R : Type u} [CommRing R] (d e : R) :
    F1 d e-F1 e d=(d-e)*P (d+e) (d*e) := by
  unfold F1 F0 P; grind

theorem symmetricSum {R : Type u} [CommRing R] (d e : R) :
    F1 d e+F1 e d=(d+e)*P (d+e) (d*e)+Q (d+e) (d*e) := by
  unfold F1 F0 P Q; grind

theorem eliminateT {R : Type u} [CommRing R] (s t : R) :
    5*(s-4)^2*Q s t + 6*(35*s^3-170*s^2-140*s+1064) =
      P s t*(60*s+t*(40-10*s)-228) := by
  unfold P Q; grind

theorem shiftedCubic {R : Type u} [CommRing R] (x : R) :
    35*(x+4)^3-170*(x+4)^2-140*(x+4)+1064 =
      35*x^3+250*x^2+180*x+24 := by grind

theorem negativeNumerator {R : Type u} [CommRing R] (x : R) :
    8*(32*x^2-84*x+57)=(16*x-21)^2+15 := by grind

theorem hermitianBoundFactor {R : Type u} [CommRing R] (x : R) :
    3-(2-x)*(1+x+x^2)=(x-1)^2*(x+1) := by grind

theorem selfSharedAtOne {R : Type u} [CommRing R] (e : R) :
    F1 e 1=3*(e-1)*(5*e^2-10*e-3) := by
  unfold F1 F0; grind

end HopfMixed7
#print axioms HopfMixed7.parityObstruction
#print axioms HopfMixed7.symmetricDifference
#print axioms HopfMixed7.symmetricSum
#print axioms HopfMixed7.eliminateT
#print axioms HopfMixed7.shiftedCubic
#print axioms HopfMixed7.negativeNumerator
#print axioms HopfMixed7.hermitianBoundFactor
#print axioms HopfMixed7.selfSharedAtOne
