import Std

namespace HopfAlgebraicDescent5
open Lean.Grind

theorem normalHessianDet {R : Type u} [CommRing R]
    (A B C D q q1 : R) :
    (A+2*q*B+q^2*C+q1*D)*C-(B+q*C)^2
      = (A+q1*D)*C-B^2 := by grind

theorem mixedHessianCancellation {R : Type u} [CommRing R]
    (A B C D A1 B1 C1 D1 q q1 : R) :
    (A+2*q*B+q^2*C+q1*D)*C1
      +(A1+2*q*B1+q^2*C1+q1*D1)*C
      -2*(B+q*C)*(B1+q*C1)
    = (A+q1*D)*C1+(A1+q1*D1)*C-2*B*B1 := by grind

theorem gradientCubicSplit {R : Type u} [CommRing R]
    (A B C D E q q1 : R) :
    (E+q*D)^2*C+D^2*(A+2*q*B+q^2*C+q1*D)
      +2*(E+q*D)*D*(B+q*C)
    = 4*q^2*D^2*C+4*q*E*D*C+E^2*C+D^2*A
      +4*q*D^2*B+q1*D^3+2*E*D*B := by grind

theorem derivativeIndicial {R : Type u} [CommRing R]
    (q p c a k : R) :
    4*q^2*p^2*c*k*(k-1)+8*q^2*p^2*c*a*k
      = 4*q^2*p^2*c*k*(k+2*a-1) := by grind

theorem negativeOrderDominance (r k : Int) (hr : 0 < r) (hk : k < 0) :
    3*k-4*r < k-2*r := by omega

theorem lowPositiveSourceOrders (r k a b : Int)
    (hr : 0 < r) (hk : 0 < k) (hk' : k < r)
    (ha : 2*a = r-k ∨ a = r) (hb : 2*b = r-k ∨ b = r) :
    0 < a ∧ 0 < b ∧ a ≤ r ∧ b ≤ r ∧ k+a+b-2*r ≥ -r := by omega

theorem fractionalUnitSourceOrders (r k a b : Int)
    (_hr : 0 < r) (hk : 0 < k) (hk' : k < r)
    (ha : 2*a = r-k ∨ a = r-k) (hb : 2*b = r-k ∨ b = r-k) :
    0 < a ∧ 0 < b ∧ a < r ∧ b < r ∧ k+a+b-2*r ≥ -r := by omega

theorem subunitDensityDominance (r k : Int) (_hr : 0 < r) (hk : k < r) :
    3*k-4*r < -r ∧ 3*k-4*r < 2*k-3*r := by omega

end HopfAlgebraicDescent5
#print axioms HopfAlgebraicDescent5.normalHessianDet
#print axioms HopfAlgebraicDescent5.mixedHessianCancellation
#print axioms HopfAlgebraicDescent5.gradientCubicSplit
#print axioms HopfAlgebraicDescent5.derivativeIndicial
#print axioms HopfAlgebraicDescent5.negativeOrderDominance
#print axioms HopfAlgebraicDescent5.lowPositiveSourceOrders
#print axioms HopfAlgebraicDescent5.fractionalUnitSourceOrders
#print axioms HopfAlgebraicDescent5.subunitDensityDominance
