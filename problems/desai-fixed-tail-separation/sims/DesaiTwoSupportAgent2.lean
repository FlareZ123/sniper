import Std

/- Scalar algebra for the two-variable near-triple obstruction. The Gaussian
   coefficient extraction, asymptotic error bounds, and pair census are
   separately justified in the written proof and exact rational checker. -/
namespace DesaiTwoSupportAgent2

theorem quadratic_cancellation (alpha p qbar d S : Rat) :
    alpha^2 * (4*d/27*S^2) - alpha*S*(4*d/27*alpha+qbar)*S
      + S*p*(S/6) = (p/6-alpha*qbar)*S^2 := by grind

theorem offset_cancellation (alpha beta d d4 r : Rat) :
    (beta+(-d/9+2*d4/729-2/3)*r)/108
      +(alpha+r/6)*(1/27+d/162-d4/6561)
    = beta/108+alpha*(1/27+d/162-d4/6561) := by grind

theorem leading_cubic_ratio : ((1:Rat)/256)/(1/288) = 9/8 := by grind

theorem leading_quadratic_residual (x : Rat) :
    x*x/288-x/256=x*(8*x-9)/2304 := by grind

theorem quotient_residual (A B C T rem : Rat) (h : -B=A*T+rem) :
    A*T*T+B*T+C=C-T*rem := by grind

theorem affine_inverse (k1 k2 j1 j2 K J x y : Rat)
    (hK : k1*x+k2*y=K) (hJ : j1*x+j2*y=J) :
    (k1*j2-k2*j1)*x=K*j2-J*k2 ∧
    (k1*j2-k2*j1)*y=J*k1-K*j1 := by constructor <;> grind

theorem lattice_residual (alpha beta p q G H P S b d0 : Rat)
    (h : alpha*(b*P*S+alpha*H*H+beta*H+G)=p*S) :
    alpha^3*b*P*d0+alpha^2*(alpha*q-p*beta)*H*H
      = alpha*b*P*(alpha^2*d0-alpha*S*q+S*p*beta)
          +(alpha*q-p*beta)*(-alpha*beta*H-alpha*G+p*S) := by grind

end DesaiTwoSupportAgent2
#print axioms DesaiTwoSupportAgent2.quadratic_cancellation
#print axioms DesaiTwoSupportAgent2.offset_cancellation
#print axioms DesaiTwoSupportAgent2.leading_cubic_ratio
#print axioms DesaiTwoSupportAgent2.leading_quadratic_residual
#print axioms DesaiTwoSupportAgent2.quotient_residual
#print axioms DesaiTwoSupportAgent2.affine_inverse
#print axioms DesaiTwoSupportAgent2.lattice_residual
