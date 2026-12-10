import Std
namespace CenteredFactor72

def B (c e p m : Int) : Int := c*p*m+2*e*(m-2)
def W (c e p m : Int) : Int := (c*p^2-4*e)*m-4*e*(p-2)
def T (p u m : Int) : Int := (p+2*u)*m-4*u
def Z (c p u m l : Int) : Int := c*(4*p*l-T p u m)
def v (p u : Int) : Int := p-2*u

theorem e_product (c e a ap p u : Int)
    (he : e+a=c*u) (ha : (p-1)*a=c*u*(u-1))
    (hap : ap=a+c*v p u) : e*(e-c)=a*ap := by
  simp [v] at hap; grind

theorem v_square (c e p u : Int) (he : (p-1)*e=c*u*(p-u)) :
    c*(v p u)^2=c*p^2-4*e*(p-1) := by
  simp [v]; grind

theorem minus_two_product (c e p m U : Int)
    (hU : c*U^2=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2)) :
    (B c e p m+c*U)*(B c e p m-c*U)=4*e*(e-c)*(m-2)^2 := by
  simp [B]; grind

theorem minus_one_product (c e p m U V : Int)
    (hU : c*U^2=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2))
    (hV : c*V^2=c*p^2-4*e*(p-1)) :
    (W c e p m+V*c*U)*(W c e p m-V*c*U)=16*e*(e-c)*p^2*(m-1)^2 := by
  simp [W]; grind

theorem minus_one_norm_plus (c e p m U V : Int)
    (hU : c*U^2=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2))
    (hV : c*V^2=c*p^2-4*e*(p-1)) :
    c*(m*V+U)^2-16*e*(m-1)^2=2*m*(W c e p m+V*c*U) := by
  simp [W]; grind

theorem minus_one_norm_minus (c e p m U V : Int)
    (hU : c*U^2=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2))
    (hV : c*V^2=c*p^2-4*e*(p-1)) :
    c*(m*V-U)^2-16*e*(m-1)^2=2*m*(W c e p m-V*c*U) := by
  simp [W]; grind

theorem B_plus_Z (c e a p u m l : Int) (he : e+a=c*u) :
    B c e p m+Z c p u m l=4*c*p*l-2*a*(m-2) := by
  simp [B,Z,T]; grind

theorem W_plus_vB (c e a ap p u m : Int)
    (he : e+a=c*u) (ha : (p-1)*a=c*u*(u-1))
    (hap : ap=a+c*v p u) :
    W c e p m+v p u*B c e p m=2*ap*T p u m := by
  simp [W,B,T,v] at *; grind

theorem centered_cross_bracket (c a p u m l : Int)
    (h : a*(m-1)*(m-2)=c*l*(T p u m-2*p*l)) :
    T p u m*(4*c*p*l-2*a*(m-2))-2*v p u*a*(m-2)^2=8*c*p^2*l^2 := by
  simp [T,v] at *; grind

theorem cross_product_abstract (B Z W V a ap c p l n T : Int)
    (h1 : W+V*B=2*ap*T)
    (h2 : B^2-Z^2=4*a*ap*n^2)
    (h3 : T*(B+Z)-2*V*a*n^2=8*c*p^2*l^2) :
    (B+Z)*(W+V*Z)=16*c*ap*p^2*l^2 := by grind

theorem cross_divisor (a0 c C J k k' d Q P l X Y : Int)
    (ha : a0*X*Y=c*C*(l/d)^2)
    (hl : l/d=Q*P*J) (hX : X=k*Q^2) (hY : Y=k'*P^2) :
    Q^2*P^2*(a0*k*k'-c*C*J^2)=0 := by grind

theorem pair_form (d c e p G k0 k1 Q0 Q1 S : Int)
    (hS : k0*Q0^2+k1*Q1^2=S)
    (hm : d*S=(c*p+2*e)*(G*Q0*Q1+2)-4*e) :
    d*k0*Q0^2-(c*p+2*e)*G*Q0*Q1+d*k1*Q1^2=2*c*p := by grind

theorem pell_norm (c e p m U L X : Int)
    (hL : L=c*p^2+4*e*(p+1)) (hX : X=L*m-4*e*(p+2))
    (hU : c*U^2=L*m^2-8*e*(p+2)*m+16*e) :
    X^2-c*L*U^2=16*e*(e-c)*p^2 := by grind

theorem unit_factorization (a abar b N t : Int)
    (hn : a*abar=N) (ht : a+abar-2*b=t) :
    a^2-2*b*a+N=t*a := by grind

#print axioms e_product
#print axioms v_square
#print axioms minus_two_product
#print axioms minus_one_product
#print axioms minus_one_norm_plus
#print axioms minus_one_norm_minus
#print axioms B_plus_Z
#print axioms W_plus_vB
#print axioms centered_cross_bracket
#print axioms cross_product_abstract
#print axioms cross_divisor
#print axioms pair_form
#print axioms pell_norm
#print axioms unit_factorization
end CenteredFactor72
