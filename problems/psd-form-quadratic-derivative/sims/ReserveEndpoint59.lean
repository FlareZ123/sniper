import Std

namespace ReserveEndpoint59

-- The binary sextic after the two projective double roots are removed.
theorem binary_pair (a b c x y : Rat) :
    (x*x-y*y)*(x*x-y*y)*(a*x*x+b*x*y+c*y*y) =
      a*x^6+b*x^5*y+(c-2*a)*x^4*y^2-2*b*x^3*y^3+
      (a-2*c)*x^2*y^4+b*x*y^5+c*y^6 := by grind

-- The restricted fourth derivative on axis i; S is total atom value.
theorem axis_action (a S : Rat) :
    360*a+24*(15*a-2*(S-a)) = 48*(16*a-S) := by grind

-- Frobenius bound for the normalized 16 by 16 gradient matrix.
theorem trace_ratio : (16*6 : Nat)^2 = 6*(16*6^2+16*15*2^2) := by decide

-- Cubic derivative relation on the kernel of the pullback.
theorem cubic_relation (a S : Rat) : 3*a-(S-a)=4*a-S := by grind

theorem cubic_sum (S : Rat) (h : 4*S=16*S) : S=0 := by grind

-- In the invariant parity-sign sextic, vanishing on supports 2 and 4
-- and nonnegativity on supports 1 and 3 force the even coefficients zero.
theorem invariant_zero (a b c : Rat) (h2 : 2*a+2*b=0)
    (h4 : 4*a+12*b+4*c=0) (h1 : a>=0) (h3 : 3*a+6*b+c>=0) :
    a=0 /\ b=0 /\ c=0 := by grind

#print axioms binary_pair
#print axioms axis_action
#print axioms trace_ratio
#print axioms cubic_relation
#print axioms cubic_sum
#print axioms invariant_zero

end ReserveEndpoint59
