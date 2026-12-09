import Std
open Lean.Grind

/-! Polynomial cores for the common semilinear cubic norm-pair classification.
The manuscript proves finite-field, geometric, descent and orbit-counting steps. -/
namespace AUCubicCommon77
variable {R : Type} [CommRing R]

theorem norm_expand (a b c d e f x y z u v w : R)
    (h : x*y*z=1) (hu : y*z=u) (hv : z*x=v) (hw : x*y=w) :
    (a-d*x)*(b-e*y)*(c-f*z) =
      a*b*c-d*e*f-(d*b*c*x+a*e*c*y+a*b*f*z)+
      (a*e*f*u+d*b*f*v+d*e*c*w) := by grind

theorem binomial_norm_expand (a b c d e f x y z : R) :
    (a*x+b*y)*(c*y+d*z)*(e*z+f*x) =
      (a*c*e+b*d*f)*x*y*z +
      b*c*e*y*y*z+a*d*e*z*z*x+a*c*f*x*x*y+
      a*d*f*x*x*z+b*c*f*y*y*x+b*d*e*z*z*y := by grind

theorem product_imaginary (p P n N h H : R) (hh : h*H=1) :
    -(p*n*H-P*N*h)*(p*h-P*H) =
      -(p*p*n+P*P*N-p*P*(n*H*H+N*h*h)) := by grind

theorem hankel (a b l m : R) :
    (a*l^2-b*m^2)*(a-b)-(a*l-b*m)^2 = -a*b*(l-m)^2 := by grind

theorem recurrence_hankel (z v u w T D : R)
    (h0 : u=T*v-D*z) (h1 : w=T*u-D*v) :
    w*v-u^2=D*(u*z-v^2) := by grind

theorem separated_condition (k D z v u w : R)
    (h : w*v-u^2=D*(u*z-v^2)) :
    (k*w-z)*u*v-(k*u^3-v^3) =
      (k*D*u-v)*(u*z-v^2) := by grind

theorem nonzero_constant (k D z v u w : R)
    (h : w*v-u^2=D*(u*z-v^2)) (hk : k*D*u=v) :
    (k*w-z)*D*u=u^2-D*v^2 := by grind

theorem final_exclusion (k D u v : R) (hk : k*D*u=v) :
    u^2-D*v^2=u^2*(1-k^2*D^3) := by grind

-- Odd-q count, writing q=2r+1 to avoid any division.
theorem odd_count (r : Nat) :
    r*(2*r-2)+(r+1)*(2*r) = (2*r)^2 := by
  cases r with
  | zero => decide
  | succ r =>
    have h : 2*(r+1)-2=2*r := by omega
    change (r+1)*(2*(r+1)-2)+(r+1+1)*(2*(r+1))=(2*(r+1))^2
    rw [h]
    grind

-- q>=4 suffices for the Hasse estimate after replacing sqrt(q^3)
-- by the upper bound q^2/2 (justified analytically in the manuscript).
theorem hasse_margin (q : Nat) (hq : 4 ≤ q) :
    q^3+1 > (q-2)*q^2+4*(q-1) := by
  have h : q=q-2+2 := by omega
  have h1 : q^3=(q-2)*q^2+2*q^2 := by
    calc
      q^3 = q*q^2 := by grind
      _ = (q-2+2)*q^2 := by rw [← h]
      _ = (q-2)*q^2+2*q^2 := by grind
  have h2 : 4*q ≤ q*q := by
    exact Nat.mul_le_mul_right q hq
  have h3 : q^2=q*q := by grind
  rw [← h3] at h2
  omega

end AUCubicCommon77
#print axioms AUCubicCommon77.norm_expand
#print axioms AUCubicCommon77.binomial_norm_expand
#print axioms AUCubicCommon77.product_imaginary
#print axioms AUCubicCommon77.hankel
#print axioms AUCubicCommon77.recurrence_hankel
#print axioms AUCubicCommon77.separated_condition
#print axioms AUCubicCommon77.nonzero_constant
#print axioms AUCubicCommon77.final_exclusion
#print axioms AUCubicCommon77.odd_count
#print axioms AUCubicCommon77.hasse_margin
