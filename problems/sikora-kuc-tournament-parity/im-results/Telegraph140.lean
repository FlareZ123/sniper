import Std

namespace Telegraph140

-- Algebra of the two-slot parity weight and the Poissonized transfer matrix.
theorem mismatchWeight (b q : Rat) :
    (1+b)/2 + q*((1-b)/2) = 1-(1-q)*((1-b)/2) := by
  grind

theorem complementWeight (b q : Rat) :
    (1-b)/2 + q*((1+b)/2) = 1-(1-q)*((1+b)/2) := by
  grind

theorem matrixSquare00 (l t : Rat) : l*l+t*t = l^2+t^2 := by grind

theorem matrixSquare01 (l t : Rat) : l*t+t*(-l)=0 := by grind

theorem matrixSquare10 (l t : Rat) : t*l+(-l)*t=0 := by grind

theorem matrixSquare11 (l t : Rat) : t*t+(-l)*(-l)=l^2+t^2 := by grind

theorem centeredPoissonMatrix (L q v l t : Rat)
    (hq : L*(1-q)=2*l) (hv : L*v=t) :
    L*(q-1)+l = -l ∧ L*v=t := by
  constructor
  · grind
  · exact hv

-- Compatibility between the two nonnegative polynomial domains and the rates.
theorem oneTargetDomain (L q v l t : Rat)
    (hL : 0 < L) (hq : L*(1-q)=2*l) (hv : L*v=t) (ht : t<=l) :
    2*v<=1-q := by
  apply Rat.le_of_mul_le_mul_left (c := L) _ hL
  have he : L*(2*v)=2*t := by grind
  rw [he, hq]
  grind

theorem jointDomain (L q v l t : Rat)
    (hL : 0 < L) (hq : L*(1-q)=2*l) (hv : L*v=t) (ht : l+t<=L) :
    2*v<=1+q := by
  apply Rat.le_of_mul_le_mul_left (c := L) _ hL
  have he : L*(2*v)=2*t := by grind
  have hf : L*(1+q)=2*(L-l) := by grind
  rw [he, hf]
  grind

#print axioms mismatchWeight
#print axioms complementWeight
#print axioms matrixSquare00
#print axioms matrixSquare01
#print axioms matrixSquare10
#print axioms matrixSquare11
#print axioms centeredPoissonMatrix
#print axioms oneTargetDomain
#print axioms jointDomain

end Telegraph140
