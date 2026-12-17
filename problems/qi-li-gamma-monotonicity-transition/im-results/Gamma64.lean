import Std

namespace Gamma64

-- Cross-multiplied rational arithmetic margins in the large-x proof.
theorem tail_constants :
    5*128 < 7*95 ∧ 2*63*64 > 65^2 ∧
    4*4 > 9 ∧ 7*7 < 5*10 ∧ 64^2 > 8*64 := by decide

-- Exact threshold brackets, with no floating point conversion.
theorem contact_brackets :
    212*10^12 < 212437324847311 ∧
    212437324847311 < 212437324847312 ∧
    212437324847312 < 213*10^12 ∧
    8*10^10 < 88914104051 ∧
    88914104051 < 88914104052 ∧
    88914104052 < 10*10^10 := by decide

-- Numerator identity used to certify strict parameter monotonicity of E.
theorem parameter_identity (A B x : Rat) :
    (A^2 - 2*x*B^2) + (2*x*B-A)*B = A*(A-B) := by grind

-- Identity in the numerator of D_x.
theorem dx_identity (x t : Rat) :
    2*x*(x+t) - (x^2+t) = x^2+(2*x-1)*t := by grind

-- Completion of the square in the strictly convex contact proof.
theorem square_identity (m a b s : Rat) :
    2*m*(a+b*s+m*s^2/2) = 2*m*a-b^2+(b+m*s)^2 := by grind

-- Normalized log-difference quadratic expansion at u=0.
theorem asymptotic_identity (x L P : Rat) :
    (-P*(x^4-x^2) + L*(4*x^3-2*x))/2 =
    -(x^2+x)*((x^2-x)*P-(2*x-1)*L)/2 +
      L*(x^2-x)*(2*x+1)/2 := by grind

#print axioms tail_constants
#print axioms contact_brackets
#print axioms parameter_identity
#print axioms dx_identity
#print axioms square_identity
#print axioms asymptotic_identity

end Gamma64
