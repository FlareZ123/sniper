import Std
namespace AnisotropicGaussianEndpoint7

-- Algebraic supplements only; the Gaussian integration and compactness are analytic.
theorem adjoint_square (y a ap app g gp : Rat)
    (hg : g = y*a-ap) (hgp : gp=a+y*ap-app) :
    (y*y-1)*a*a-4*y*a*ap+2*ap*ap+2*a*app =
      g*g+ap*ap+a*a-2*a*gp := by grind

theorem cutoff_adjoint (y chi cp cpp f fp fpp : Rat) :
    (y*y-1)*(chi*f)-2*y*(cp*f+chi*fp)+
      cpp*f+2*cp*fp+chi*fpp =
    chi*((y*y-1)*f-2*y*fp+fpp)-2*cp*(y*f-fp)+cpp*f := by grind

theorem cutoff_cross (y chi cp a ap : Rat) :
    y*chi*a-(cp*a+chi*ap) = chi*(y*a-ap)-cp*a := by grind

theorem cutoff_objective (chi k kp d z cw wBw tr R cp a A2 cpp : Rat)
    (hk : k=kp+d) :
    k*z*z+2*z*cw+wBw-tr =
    (chi*(wBw-tr)+2*(chi*z-cp*a)*cw+
      d*(chi*(z*z+R)-2*cp*A2+cpp*a*a)) +
    ((1-chi)*(k*z*z+2*z*cw+wBw-tr)+chi*kp*z*z-
      d*chi*R+2*cp*a*cw+2*d*cp*A2-d*cpp*a*a) := by grind

theorem ridge_schur_numerator (k cd dBd e : Rat) :
    k*(k+2*e*cd+e*e*dBd)-(k+e*cd)*(k+e*cd) =
      e*e*(k*dBd-cd*cd) := by grind

theorem completed_mean (kp d m : Rat) :
    kp*(kp*m*m+2*d*m+d) = (kp*m+d)*(kp*m+d)+kp*d-d*d := by grind

theorem coefficient_equivalence (k kp d : Rat) (hk : k=kp+d) :
    2*kp*kp+kp*d-d*d = 2*k*kp-k*d := by grind

#print axioms adjoint_square
#print axioms cutoff_adjoint
#print axioms cutoff_cross
#print axioms cutoff_objective
#print axioms ridge_schur_numerator
#print axioms completed_mean
#print axioms coefficient_equivalence
end AnisotropicGaussianEndpoint7
