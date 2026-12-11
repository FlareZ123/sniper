import Std
namespace RankGap67

-- The scaled discriminant at two rank parameters.
def F (D e p m : Int) : Int := D*m^2 - 8*e*(p+2)*m + 16*e

theorem diff_eq (c D e p m t U V B : Int)
    (hu : c*U^2 = F D e p m)
    (hv : c*V^2 = F D e p (t*m))
    (hb : V=U+m*B) :
    m*(2*c*U*B+c*m*B^2-(t-1)*(D*(t+1)*m-8*e*(p+2)))=0 := by
  simp [F] at hu hv
  grind

theorem norm_base (c D e p m U : Int)
    (hD : D=c*p^2+4*e*(p+1)) (hu : c*U^2=F D e p m) :
    (D*m-4*e*(p+2))^2-c*D*U^2=16*e*p^2*(e-c) := by
  simp [F] at hu
  grind

theorem divided_norm (c D e p m t U B H : Int)
    (hD : D=c*p^2+4*e*(p+1)) (hu : c*U^2=F D e p m)
    (hb : c*B^2=(t-1)^2*D+H)
    (hlin : 2*c*U*B=2*(t-1)*(D*m-4*e*(p+2))-m*H) :
    64*e*p^2*(e-c)*(t-1)^2 =
      H*(4*D*t*m^2-16*e*(p+2)*(t+1)*m+64*e)-m^2*H^2 := by
  let X := D*m-4*e*(p+2)
  let F0 := F D e p m
  have hx : X^2-D*F0=16*e*p^2*(e-c) := by
    dsimp [X,F0]
    rw [← hu]
    have hn := norm_base c D e p m U hD hu
    grind
  have hlin' : 2*c*U*B=2*(t-1)*X-m*H := hlin
  have hsq : (2*(t-1)*X-m*H)^2=4*F0*((t-1)^2*D+H) := by
    rw [← hlin', ← hb]
    change (2*c*U*B)^2=4*(F D e p m)*(c*B^2)
    rw [← hu]
    grind
  have hmid : 4*(t-1)^2*(X^2-D*F0)=H*(4*F0+4*(t-1)*m*X)-m^2*H^2 := by grind
  rw [hx] at hmid
  have hcoef : 4*F0+4*(t-1)*m*X=4*D*t*m^2-16*e*(p+2)*(t+1)*m+64*e := by
    dsimp [F0,X,F]; grind
  rw [hcoef] at hmid
  grind

theorem normalized_identity (c D e p m t L H : Int)
    (hH : H=p^2*(e-c)*L)
    (hh : 64*e*p^2*(e-c)*(t-1)^2 =
      H*(4*D*t*m^2-16*e*(p+2)*(t+1)*m+64*e)-m^2*H^2) :
    p^2*(e-c)*(64*e*(t-1)^2 -
      L*(4*D*t*m^2-16*e*(p+2)*(t+1)*m+64*e)+m^2*p^2*(e-c)*L^2)=0 := by
  grind

theorem conjugate_factor (A b K m U : Int)
    (hf : U^2=A^2*m^2-2*A*b*m+b^2-K) :
    (A*m-b-U)*(A*m-b+U)=K := by grind

theorem sign_adjustment (c D B t Hplus Hminus : Int)
    (hplus : Hplus=c*B^2-(t-1)^2*D)
    (hminus : Hminus=c*B^2-(t+1)^2*D) :
    Hminus=Hplus-4*t*D := by grind

theorem implicit_difference (A B x a b : Int) :
    ((1-A*x)*a-B*x^2*a^2)-((1-A*x)*b-B*x^2*b^2)=
      (a-b)*(1-A*x-B*x^2*(a+b)) := by grind

#print axioms diff_eq
#print axioms norm_base
#print axioms divided_norm
#print axioms normalized_identity
#print axioms conjugate_factor
#print axioms sign_adjustment
#print axioms implicit_difference
end RankGap67
