import Std

namespace SignCPRankAgent40

-- Polynomial identity underlying pair-noise gluing, before expectations.
theorem pair_even_sixth (x y : Rat) :
    (x+y)^6+(x-y)^6 = 2*x^6+30*x^4*y^2+30*x^2*y^4+2*y^6 := by grind

-- Clearing denominators in the uniform h-subset reserve on 2h coordinates.
-- Normalized cubic moments are 15,7,3; the reserve subtracts 15 alpha
-- from all three. The first, second, third inclusion probabilities yield
-- these three integer identities.
theorem subset_pure (h : Rat) : 15*(2*h)-(16-2*h)=16*(2*h-1) := by grind
theorem subset_pair (h : Rat) : 7*(2*h)-(16-2*h)=16*(h-1) := by grind
theorem subset_triple (h : Rat) :
    (3*(2*h)-(16-2*h))*2*(h-1)=16*(h-1)*(h-2) := by grind

-- Budget after pairing: b_j^2=c_j, c_i(1+15 alpha_i)=16.
theorem budget_residue (c alpha sumc : Rat)
    (h : c*(1+15*alpha)=16) : 15*c*alpha-(sumc-c)=16-sumc := by grind

-- The three-factor dimension-six and improved two-factor dimension-seven budgets.
theorem budget6 : 4+6+6 = (16 : Nat) := by decide
theorem budget7 : 6+8+2 = (16 : Nat) := by decide

-- Grid remainder after vanishing at a positive upper level and zero.
theorem grid_remainder (a x h : Rat) :
    a*x*(x-h)^2 = a*x^3-2*a*h*x^2+a*h^2*x := by grind

#print axioms pair_even_sixth
#print axioms subset_pure
#print axioms subset_pair
#print axioms subset_triple
#print axioms budget_residue
#print axioms budget6
#print axioms budget7
#print axioms grid_remainder
end SignCPRankAgent40
