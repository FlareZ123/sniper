import Lean
open Lean
namespace ComponentInjection55

-- The exact identity underlying the full-exponent valuation difference.
theorem norm_difference (a b c d N : Rat) (h1 : a*b=N) (h2 : c*d=N) :
    (b-d)*(a*c) = -N*(a-c) := by grind

-- Comparing the two orientations of one representation gives the fixed squareclass.
theorem gaussian_orientation (x y : Rat) :
    (x^2-y^2)^2+((y^2-5)-(x^2-5))^2 = 2*(x-y)^2*(x+y)^2 := by grind

theorem gaussian_other_orientation (x y M : Rat)
    (h : (x^2-5)^2+(y^2-5)^2=32*M) :
    (x^2-y^2)^2+((y^2-5)+(x^2-5))^2=64*M := by grind

theorem real_orientation (x y A P L : Rat)
    (h1 : P=x*y) (h2 : A^2-2*P^2=L) :
    (2*(A+P)+2*(A-P))^2-2*((x+y)^2-(x-y)^2)^2=16*L := by grind

theorem real_other_orientation (x y : Rat) :
    (4*x*y)^2-2*((x+y)^2-(x-y)^2)^2 = -16*x^2*y^2 := by grind

-- The two dual maps on x coordinates, after clearing denominators.
theorem gaussian_dual_numerator (X Z r : Rat) (hs : X+Z=20+4*r^2) :
    X+Z-20=4*r^2 := by grind

theorem real_isogeny_numerator (X Z r : Rat) (hs : X+Z=r^2-10) :
    X+10+Z=r^2 := by grind

-- Minimal discriminants/c4 at the split supports (scalar formulas only).
theorem curve_discriminants (M L : Rat) (h : L=32*M-25) :
    16*(-L)^2*(10^2-4*(-L))=2048*L^2*M ∧
    16*(128*M)^2*((-20)^2-4*(128*M))=-(4194304*M^2*L) := by constructor <;> grind

theorem node_gaussian (X : Rat) : X*(X^2+10*X+25)=X*(X+5)^2 := by grind
theorem node_real (X : Rat) : X*(X^2-20*X+100)=X*(X-10)^2 := by grind
theorem extreme_real (A P : Rat) (h1 : A^2-2*P^2=0) (h2 : A+2*P=0) :
    2*P^2=0 := by grind

#print axioms norm_difference
#print axioms gaussian_orientation
#print axioms gaussian_other_orientation
#print axioms real_orientation
#print axioms real_other_orientation
#print axioms gaussian_dual_numerator
#print axioms real_isogeny_numerator
#print axioms curve_discriminants
#print axioms node_gaussian
#print axioms node_real
#print axioms extreme_real
end ComponentInjection55
