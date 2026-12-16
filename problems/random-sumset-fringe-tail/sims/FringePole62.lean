import Std

/-! Algebraic noncancellation of the two neighboring pair-probability summands
at a zero of 1-a_(2k).  The analytic location of the zeros and complex limits
are separate arguments in the manuscript. -/
namespace FringePole62
open Lean.Grind

section Ring
variable {R : Type u} [CommRing R]

/-- The two numerators at a shared zero have a common factor. -/
theorem common_factor (q b c d e a f : R) :
  ((1+q*b)*(q*c+a))*(1-f) + ((1+q*d)*(q*b+1))*(1-e) =
  (1+q*b)*((q*c+a)*(1-f)+(1+q*d)*(1-e)) := by grind

/-- Reciprocal variables `L,l` represent lambda squared and its inverse.
`r,S` represent rho squared inverse and rho squared; `h` is 1+q*u*w.
`alpha,eps` are the quadratic corrections to adjacent even path values.
The linear term in z does NOT cancel. -/
theorem neighboring_numerator (q v z L l r S h : R) (hl : L*l=1) :
    let alpha := v*z^2*(r-l)
    let eps := v*z^2*(S-L)
    (h*l+q*v*z*r+alpha)*(1-L-eps) + (h+q*v*z)*(1-l-alpha) =
      v*z*(q*(1-L)*(r-l) + z*(r-l)*(1-L-h-q*v*z) -
        z*(S-L)*(h*l+q*v*z*r+alpha)) := by
  dsimp
  grind (splits := 0)

/-- This is exactly the numerator decomposition before factoring v*z. -/
theorem path_correction (U V w z L l r S : R) (hw : U*w^2+V*z^2=1) :
    U*w^2*l+V*z^2*r=l+V*z^2*(r-l) ∧
    U*w^2*L+V*z^2*S=L+V*z^2*(S-L) := by grind (splits := 0)

/-- Quadratic characteristic root at 1. -/
theorem root_at_one (p q lambda rho : R) (hq : q=1-p)
    (hs : lambda+rho=q) (hp : lambda*rho= -p*q) :
    (1-lambda)*(1-rho)=p^2 := by grind (splits := 0)

/-- Dominant-root coefficient identity used in the Laurent expansion. -/
theorem telescope_numerator (q u l A B w : R)
    (hA : A*l*(1-l)=u*q)
    (hB : B*l*(1-l^2)=u*(l+q^2*u)) :
    l*((A*w+B*w^2)*(1-u*l^2*w^2) -
       (A*l*w+B*l^2*w^2)*(1-u*w^2)) =
    u*w*(q+l*w)*(1+q*u*w) := by grind (splits := 0)

end Ring

#print axioms common_factor
#print axioms neighboring_numerator
#print axioms path_correction
#print axioms root_at_one
#print axioms telescope_numerator
end FringePole62
