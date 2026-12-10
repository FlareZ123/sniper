import Std
namespace GeneralScalarGap72

def Z (p u m l : Int) : Int :=
  u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l)
def Fraw (p u m w : Int) : Int :=
  2*((p-1)*w^2-u*(p-u))+
  m*((p+2)*u*(p-u)-(p-1)*(p+2*u)*w)+p*u*(u-1)*m^2
def F (c e a p u m w : Int) : Int :=
  2*(c*w^2-e)+m*((p+2)*e-c*(p+2*u)*w)+p*a*m^2
def U (p u m w : Int) : Int := 4*w-m*(p+2*u)
def V (p m : Int) : Int := 4-m*(p+2)
def D (c e p : Int) : Int := c*p^2+4*e*(p+1)

theorem centered_identity (p u m l : Int) :
    Fraw p u m (p*l+u)=p*Z p u m l := by
  simp [Fraw,Z]; grind

theorem denominator_identity (c e a p u m w : Int) (he : (p-1)*e=c*u*(p-u))
    (ha : (p-1)*a=c*u*(u-1)) :
    (p-1)*F c e a p u m w=c*Fraw p u m w := by
  simp [F,Fraw]; grind

theorem norm_identity (c e a p u m w : Int) (he : e+a=c*u)
    (ha : (p-1)*a=c*u*(u-1)) :
    c*(U p u m w)^2-e*(V p m)^2+m^2*p^2*(e-c)=8*F c e a p u m w := by
  simp [U,V,F]; grind

theorem discriminant_identity (c e p m : Int) :
    e*(V p m)^2-m^2*p^2*(e-c)=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2) := by
  simp [V]; grind

theorem digit_bracket (p u l : Int) :
    (p+2)*u*(p-u)-(p-1)*(p+2*u)*(p*l+u)=
      p*(2*l*u-3*u*(u-1))+p^2*(l-2*l*u-p*l) := by grind

theorem e_mod_p_squared (c e p u : Int) (he : (p-1)*e=c*u*(p-u)) :
    (p-1)*(e-c*u^2-c*p*u*(u-1)) = -c*p^2*u*(u-1) := by grind

theorem factor_m_minus_two (p u m w g j epsi z : Int)
    (hz : z=g*u+p*(g*epsi-2*j)) (hw : g*w=p*j*m+z) :
    g*U p u m w=(2*epsi-1)*g*p*m-2*(m-2)*z := by
  simp [U]; grind

theorem square_shift (c e g w z k : Int) (hw : g*w=z+k) :
    c*z^2-e*g^2=c*g^2*w^2-e*g^2-2*c*z*k-c*k^2 := by grind

theorem signed_square_shift (c e g w z k : Int) (hw : 2*g*w=z-k) :
    c*z^2-4*e*g^2=4*c*g^2*w^2-4*e*g^2+4*c*g*w*k+c*k^2 := by grind

theorem rational_E_square (p u s t j : Int)
    (hs : s=t*u-j*p) (he : (p-1)*s^2=t^2*u*(p-u)) :
    p*((2*t*u-t-2*j*(p-1))^2-(t^2+4*j*(t-j)*(p-1)))=0 := by grind

theorem rational_D_square (p v s t j : Int)
    (hs : s=t*v+j*p) (he : (p-1)*s^2+(p+1)*t^2*v^2=2*p^3*t^2) :
    p*((2*t*v+j*(p-1))^2-((4*t^2-j^2)*p^2+j^2))=0 := by grind

theorem rank_difference (p u m w1 w2 j t : Int) (hw : w2=w1+m*p*j) :
    U p u (t*m) w2-U p u m w1=m*(4*p*j-(t-1)*(p+2*u)) := by
  simp [U]; grind

theorem rank_square_mod_p_squared (p u v : Int) :
    (2*u+p*(2*u-1)+p^2*v)^2-(p^2+4*(u^2+p*u*(u-1))*(p+1)) =
      p^2*(4*u*v+2*p*(2*u-1)*v+p^2*v^2) := by grind

theorem rank_square_same_sign (p u : Int) :
    (2*u-p)^2-(p-1)^2*(p^2+4*(u^2+p*u*(u-1))*(p+1)) =
      -p^2*(2*u-1)*(2*p^2*u-p^2+2*p-4*u) := by grind

#print axioms centered_identity
#print axioms denominator_identity
#print axioms norm_identity
#print axioms discriminant_identity
#print axioms digit_bracket
#print axioms e_mod_p_squared
#print axioms factor_m_minus_two
#print axioms square_shift
#print axioms signed_square_shift
#print axioms rational_E_square
#print axioms rational_D_square
#print axioms rank_difference
#print axioms rank_square_mod_p_squared
#print axioms rank_square_same_sign
end GeneralScalarGap72
