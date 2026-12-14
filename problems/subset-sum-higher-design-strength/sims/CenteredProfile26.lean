import Std

namespace CenteredProfile26

-- All declarations below are elementary exact integer identities/inequalities.
-- No claim of a fully formalized incidence, modular sieve, or real analytic bound.

def orig (p u m l : Int) : Int :=
  u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l)
def U (p u m l : Int) : Int := 4*(p*l+u)-m*(p+2*u)
def V (p m : Int) : Int := 4-m*(p+2)

theorem discriminant_bridge (p u m l : Int) :
  (p-1)*(U p u m l ^ 2-p^2*m^2)-4*u*(p-u)*(m-2)*((p+1)*m-2)
    = 8*p*orig p u m l := by
  unfold U orig
  grind

theorem norm_shape (p m : Int) :
  V p m ^ 2-4*(m-2)*((p+1)*m-2)=p^2*m^2 := by
  unfold V
  grind

theorem reduced_profile_relation (p u c e d s t : Int)
  (he : e=d^2*t) (hs : c*u-e=d^2*s)
  (hp : (p-1)*e=c*u*(p-u)) (hd : Not (d = 0)) :
  d^2*(s+t)^2=c*(p*s+t) := by
  have hcu : c*u=d^2*(s+t) := by grind
  have h1 : d^2*(p*s+t)=c*u^2 := by
    have h2 := congrArg (fun x : Int => p*x) hs
    grind
  have h3 := congrArg (fun x : Int => x*x) hcu
  have h4 := congrArg (fun x : Int => c*x) h1
  have hh : d^2*(d^2*(s+t)^2-c*(p*s+t))=0 := by grind
  have hdz : Not (d^2 = 0) := by
    intro h
    have h' : d*d=0 := by grind
    exact hd ((Int.mul_eq_zero.mp h').elim id id)
  have hz := (Int.mul_eq_zero.mp hh).resolve_left hdz
  omega

theorem reduced_coefficient_bound (p c d s t : Int)
  (h : d^2*(s+t)^2=c*(p*s+t)) (hd : d>=3) (hc : 0<c ∧ c<d^2)
  (hs : 1<=s) (ht : 1<=t) : d^2*t^2<c*p*s := by
  have hD : 0<d^2 := by grind
  have hx : 0<=s-1 := by omega
  have h1 := Int.mul_nonneg (show 0<=2*d^2 by omega) hx
  have h2 : 0<2*d^2*s-c := by grind
  have h3 := Int.mul_pos h2 (show 0<t by omega)
  have h4 := Int.mul_nonneg (show 0<=d^2 by omega) (show 0<=s*s by exact Int.mul_nonneg (by omega) (by omega))
  have h5 : c*p*s-d^2*t^2=d^2*s*s+(2*d^2*s-c)*t := by grind
  grind

theorem generator_norm (p a b d K c G : Int)
  (h : a*p+b=c*d^2*G*K^2) :
  (a*p+2*b)^2-(c*G*b)*(2*d*K)^2=(a*p)^2 := by
  have hx := congrArg (fun x : Int => 4*b*x) h
  grind

theorem norm_product (X Y A B C : Int) :
  (X*A-Y*C*B)^2-C*(X*B-Y*A)^2=(X^2-C*Y^2)*(A^2-C*B^2) := by grind

theorem norm_branch (X Y A B C : Int) :
  (X*B-Y*A)*(X*B+Y*A)=(X^2-C*Y^2)*B^2-Y^2*(A^2-C*B^2) := by grind

theorem norm_branch_second (X Y A B C : Int) :
  (X*A-Y*C*B)*B=A*(X*B-Y*A)+Y*(A^2-C*B^2) := by grind

theorem profile_gap_identity (p a c d G K : Int)
  (h : a*p=c*K*(d^2*G*K-1)+a) :
  p*G*a-c*(d*G*K-1)^2=c*((2*d-1)*G*K-1)+G*a := by
  have h1 := congrArg (fun x : Int => G*x) h
  grind

theorem coefficient_normalization (A L T B base q k g s j r : Int)
  (hA : A=g*s) (hT : T=A-L) (hk : k=base+s*j)
  (hq : L*q=B*base+A*r) :
  B*k+T*q=s*(B*j+g*(q-r)) := by grind

theorem direct_lattice_factor (j k : Int) :
  (1+3*j)*k+4*j*(1+3*j)^2=(1+3*j)*(k+4*j*(1+3*j)) := by grind

theorem flipped_lattice_factor (j k : Int) :
  (3*j+2)*k+4*(2*j+1)+4*(j+1)*(1+3*j)^2
    =(3*j+2)*(k+4*(3*j^2+3*j+1)) := by grind

#print axioms discriminant_bridge
#print axioms norm_shape
#print axioms reduced_profile_relation
#print axioms reduced_coefficient_bound
#print axioms generator_norm
#print axioms norm_product
#print axioms norm_branch
#print axioms norm_branch_second
#print axioms profile_gap_identity
#print axioms coefficient_normalization
#print axioms direct_lattice_factor
#print axioms flipped_lattice_factor
end CenteredProfile26
