import Lean
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexLeakCoercive26

def area (a b c d e f : Int) :=
  a*b+a*c-a*e-a*f+b*c+b*d-b*f+c*d+c*e+d*e+d*f+e*f

-- The two midpoint closure identities imply the reduced area formula.
theorem edge_area_reduced (a b c d s t : Int)
    (h1 : c-t-b+s=0) (h2 : d+t-a-s=0) :
    4*area c d t b a s = 2*(a+b)^2+4*(s+t)*(a+b)-(a-b)^2-(c-d)^2 := by
  have h3 : c=b-s+t := by omega
  have h4 : d=a+s-t := by omega
  rw [h3,h4]; simp [area]; grind

theorem short_sum (Xp Xq l p q : Rat) :
    (Xp*l-p)+(Xq*l-q) = (Xp+Xq)*l-p-q := by grind

theorem short_difference (Xp Xq l p q C : Rat)
    (h : C=(Xp+Xq)*l-p-q) :
    (Xp+Xq)*((Xp*l-p)-(Xq*l-q)) =
      (Xp-Xq)*(C+p+q)-(p-q)*(Xp+Xq) := by
  rw [h]; grind

theorem area_polynomial (C S ax bx ay byy K : Rat)
    (h : 4*K = 2*C^2+4*S*C-(ax*C+bx)^2-(ay*C+byy)^2) :
    (2-ax^2-ay^2)*C^2+(4*S-2*(ax*bx+ay*byy))*C-K*4-bx^2-byy^2=0 := by grind

theorem area_secant (C C0 S S0 x y : Rat)
    (h : 2*C^2+4*S*C-x^2-y^2=2*C0^2+4*S0*C0) :
    (C-C0)*(2*(C+C0)+4*S) = -4*C0*(S-S0)+x^2+y^2 := by grind

theorem square_root_secant (R R0 p q r a : Rat)
    (h : R^2-R0^2=p^2+q^2+r^2-3*a^2) :
    (R-R0)*(R+R0)=(p-a)*(p+a)+(q-a)*(q+a)+(r-a)*(r+a) := by grind

theorem radial_secant (l l0 L C C0 p q a : Rat)
    (h : L=2+p^2+q^2) (hl : L*l=C+p+q)
    (hl0 : (2+2*a^2)*l0=C0+2*a) :
    L*(l-l0)=(C-C0)+(1-l0*(p+a))*(p-a)+(1-l0*(q+a))*(q-a) := by grind

theorem flux_secant (X X0 l l0 : Rat) (h0 : 2*X0*l0^2=1) :
    2*X*l^2-1=2*(X-X0)*l0^2+2*X*(l-l0)*(l+l0) := by grind

theorem reciprocal_flux (X l m : Rat) (h : 2*X*l*m=1) :
    (2*X*l^2-1)*(2*X*m^2+1)+(2*X*m^2-1)*(2*X*l^2+1)=0 := by
  have hs : (2*X*l*m)^2 = 1 := by rw [h]; decide
  grind

theorem energy_margin (E : Rat) :
    (3/40 : Rat)*(2*E)-(1/10 : Rat)*E=(1/20 : Rat)*E := by grind

#print axioms edge_area_reduced
#print axioms short_sum
#print axioms short_difference
#print axioms area_polynomial
#print axioms area_secant
#print axioms square_root_secant
#print axioms radial_secant
#print axioms flux_secant
#print axioms reciprocal_flux
#print axioms energy_margin
end HexLeakCoercive26
