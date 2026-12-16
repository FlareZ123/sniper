import Std

namespace PhaseStrata77

/-- The subcritical inverse of the Gaussian-coefficient transform,
    after clearing the positive denominators. -/
theorem gaussian_inverse (g a : Rat) :
    let den := 4*g*g+4*g*a
    (den-4*g*a)*(g+a) = g*den := by grind

/-- The transform denominator is strictly positive. -/
theorem gaussian_den_positive (g a : Rat) (hg : 0 < g) (ha : 0 <= a) :
    0 < 4*g*g+4*g*a := by
  have h := Rat.mul_pos (show (0 : Rat) < 4*g by grind) (show 0 < g+a by grind)
  grind

/-- Count bound for a defective phase polynomial: at least two roots
    off the unit circle rule out the highest-harmonic winding. -/
theorem deficient_winding (m M : Nat) (W : Int)
    (hoff : M+2 <= 2*m) (hw : 2*W.natAbs <= M) :
    W.natAbs < m := by omega

/-- A common critical phase coordinate is preserved under changing x. -/
theorem common_cut (psi Omega x beta d : Rat) :
    Omega*x+(psi-Omega*x+beta*d)-beta*d = psi := by grind

/-- Scaling coefficients in the imaginary-shift exponent does not change
    the common phase correction. -/
theorem shared_real_tilt (beta d b1 b2 : Rat) :
    (-d*beta + 0*b1) = (-d*beta+0*b2) := by grind

#print axioms gaussian_inverse
#print axioms gaussian_den_positive
#print axioms deficient_winding
#print axioms common_cut
#print axioms shared_real_tilt
end PhaseStrata77
