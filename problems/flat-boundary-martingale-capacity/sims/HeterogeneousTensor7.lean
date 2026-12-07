import Std
namespace HeterogeneousTensor7

-- Clearing denominators in two-point reciprocal Jensen.
theorem reciprocal_jensen_gap (a b t : Rat) :
    (t*b+(1-t)*a)*(t*a+(1-t)*b)-a*b = t*(1-t)*(a-b)*(a-b) := by grind

theorem reciprocal_jensen_nonnegative (a b t : Rat) (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    0 ≤ (t*b+(1-t)*a)*(t*a+(1-t)*b)-a*b := by
  rw [reciprocal_jensen_gap]
  have h1 : 0 ≤ 1-t := by grind
  have h2 := Rat.mul_nonneg ht h1
  have hsq : 0 ≤ (a-b)*(a-b) := by
    by_cases h : 0 ≤ a-b
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ b-a := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  have h3 := Rat.mul_nonneg h2 hsq
  grind

-- Coordinate marginalization only removes the old excess on that coordinate.
theorem coordinate_cap_decrease (others old beta vol : Rat) (h : beta*vol ≤ old) :
    others+beta*vol ≤ others+old := by grind

-- A pair of mass 1/2 at its two vertices contributes both weighted traces.
theorem pair_weighted_trace (p q lam Bi Bj : Rat) (hp : 2*p=lam) (hq : 2*q=lam) :
    2*(p*Bi+q*Bj)=lam*(Bi+Bj) := by grind

-- Weighted stress square identity uses no equality among the factors.
theorem heterogeneous_square (D L H ell U J : Rat) :
    D*D*H*H-2*D*L*H+2*L*L+U*H*H-J*H+(2*D+H-ell)*H*H*H =
      (D*H-L+H*H)*(D*H-L+H*H)+L*L-ell*H*H*H+2*L*H*H+U*H*H-J*H := by grind

#print axioms reciprocal_jensen_gap
#print axioms reciprocal_jensen_nonnegative
#print axioms coordinate_cap_decrease
#print axioms pair_weighted_trace
#print axioms heterogeneous_square
end HeterogeneousTensor7
