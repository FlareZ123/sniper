import Lean
open Lean.Grind

/-! Scalar identities used in the norm-circle classification of the image
    holes modulo an anisotropic three-tensor. The geometric descent and
    finite-field count are mathematical arguments, not encoded here. -/
namespace TripleHoles25
variable {F : Type} [CommRing F]
def norm (t n a b : F) : F := a*a+t*a*b+n*b*b

set_option maxHeartbeats 10000000 in
theorem semilinearDet (t n a b c d z : F) :
  (a+c-z)*(a+t*b-c-z)-(-n*b+t*c+n*d)*(b+d) =
    z*z-(a+a+t*b)*z+norm t n a b-norm t n c d := by
  simp [norm]
  <;> grind

set_option maxHeartbeats 10000000 in
theorem factorTrace (a abar b bbar beta betabar w winv : F)
    (htrace : beta+betabar=a+abar) :
    (b*w+beta)+(bbar*winv+betabar) = a+abar+b*w+bbar*winv := by
  grind

set_option maxHeartbeats 10000000 in
theorem factorNorm (a abar b bbar c cbar d dbar beta betabar w winv : F)
    (hunit : w*winv=1)
    (h1 : d*cbar = b*(abar-betabar))
    (h2 : dbar*c = bbar*(a-beta))
    (h3 : c*cbar+d*dbar = a*abar-beta*betabar) :
    (a+b*w)*(abar+bbar*winv)-(c+d*w)*(cbar+dbar*winv) =
    (b*w+beta)*(bbar*winv+betabar) := by
  grind

set_option maxHeartbeats 10000000 in
theorem oddNormDiscriminant (delta u k nb : F) :
  (delta*u*(k+k-u))^2 + (delta*u*u*nb)*4 =
    delta*u*u*(delta*(k+k-u)^2+4*nb) := by grind

#print axioms semilinearDet
#print axioms factorTrace
#print axioms factorNorm
#print axioms oddNormDiscriminant
end TripleHoles25
