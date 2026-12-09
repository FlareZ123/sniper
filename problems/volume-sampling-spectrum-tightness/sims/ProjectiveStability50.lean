import Lean

-- Algebraic cores of the normalized pair-deficit and real rounding proof.
-- Matrix, spectral, norm and cluster arguments remain analytic.
namespace ProjectiveStability50

theorem normalized_coeff (s beta eta A B : Rat)
    (he : 2*(s+1)*eta=s^2+2*s+beta)
    (ha : A=eta-s) (hb : B=2*s*eta-s^2) :
    2*A+B=beta := by grind

theorem perturbed_coeff (s beta eta A B tau : Rat)
    (he : 2*(s+1)*eta=s^2+2*s+beta+tau)
    (ha : A=eta-s) (hb : B=2*s*eta-s^2) :
    2*A+B=beta+tau := by grind

theorem deficit_decomposition (A B H beta tau alpha D V S : Rat)
    (h1 : 2*A+B=beta+tau)
    (h2 : beta+alpha*D+B*V+S=2*A*H+B*H^2) :
    tau=(1-H)*(beta+tau)+B*H*(1-H)+alpha*D+B*V+S := by grind

theorem conditional_slack (A B h v e beta tau : Rat)
    (h1 : 2*A+B=beta+tau) :
    A*(h+1-v)+B*h*(1-v)-(beta+e) =
      (A+B)*(h-1)+tau-e-(A+B*h)*v := by grind

theorem conditional_weight (A B h x v e beta tau : Rat)
    (h1 : 2*A+B=beta+tau) (h2 : h*x=1) :
    x*(A*(h+1-v)+B*h*(1-v)-(beta+e)) =
      (A+B)*(1-x)+tau*x-e*x-(A*x+B)*v := by grind

theorem pair_residual (s eta beta a b E z : Rat)
    (h1 : eta*(2*s+2)=s^2+2*s+beta) (h2 : z^2=1-beta) :
    eta*(2*s+2+a+b)-(s^2+s*(2+a+b)+(1+a)*(1+b)-(z+E)^2) =
      -(s+1-eta)*(a+b)+2*z*E-a*b+E^2 := by grind

theorem within_residual (s eta beta a b det : Rat)
    (h1 : eta*(2*s+2)=s^2+2*s+beta) :
    eta*(2*s+2+a+b)-(s^2+s*(2+a+b)+det) =
      beta+(eta-s)*(a+b)-det := by grind

theorem slope_lower_numerator (s eta beta L : Rat)
    (h1 : eta*(2*s+2)=s^2+2*s+beta) (h2 : L=s+1-eta) :
    (2*L-(2-beta))*(s+1)=s^2+beta*s := by grind

theorem diagonal_individual_base (r m beta : Rat)
    (h : beta*r*(m-1)=(r-1)*m) :
    2*r+r*(m-1)*(2-beta)=(r+1)*m := by grind

theorem diagonal_group_base (r m beta : Rat)
    (h : beta*r*(m-1)=(r-1)*m) :
    4*r+r*(m-2)*(2-beta)=(r+1)*m+r*beta := by grind

theorem diagonal_group_collect (q l n L a g : Rat) :
    (1-q*(l+L*(n-l)))*a-q*(1-L)*g =
      a-q*(l*a+g+L*((n-l)*a-g)) := by grind

theorem group_coefficient (q l n L : Rat) :
    1-q*(l+L*(n-l))-q*l*(1-L)=1-q*(2*l+L*(n-2*l)) := by grind

theorem seidel_offdiag (mu mOverR gamma k sign : Rat)
    (h : mu*gamma=mOverR-2) :
    (2-mOverR)*mu*sign+mu^2*k=mu^2*(k-gamma*sign) := by grind

theorem within_amgm_gap (x y : Rat) :
    (x^2+y^2)/2-x*y=(x-y)^2/2 := by grind

theorem deficit_reciprocal (q eta eta0 s tau : Rat)
    (h : tau=2*(s+1)*(eta-eta0)) :
    2*(s+1)*q*eta=2*(s+1)*q*eta0+q*tau := by grind

#print axioms normalized_coeff
#print axioms perturbed_coeff
#print axioms deficit_decomposition
#print axioms conditional_slack
#print axioms conditional_weight
#print axioms pair_residual
#print axioms within_residual
#print axioms slope_lower_numerator
#print axioms diagonal_individual_base
#print axioms diagonal_group_base
#print axioms diagonal_group_collect
#print axioms group_coefficient
#print axioms seidel_offdiag
#print axioms within_amgm_gap
#print axioms deficit_reciprocal
end ProjectiveStability50
