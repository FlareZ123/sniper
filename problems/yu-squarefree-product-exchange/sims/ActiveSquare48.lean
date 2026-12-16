import Std
open Lean.Grind
namespace ActiveSquare48

/-- The two conjugates of factors whose residues are coordinate forms
    force a fourth power of the one remaining annihilator direction. -/
theorem conjugate_product {R : Type u} [CommRing R]
    (z1 z2 t1 t2 w : R) (hz1 : z1*z1=0) (hz2 : z2*z2=0)
    (hw : w*w*w=0) :
    ((z1+t1*w)*(z2+t2*w))*((z1-t1*w)*(z2-t2*w))=0 := by
  have h4 : w*w*w*w=0 := by rw [hw]; grind
  grind

/-- This is the exact contradiction in the quotient by all inactive pair
    annihilators; coefficients of the coordinate terms are absorbed in z1,z2. -/
theorem two_coordinate_factors_impossible {R : Type u} [CommRing R]
    (F h z1 z2 t1 t2 w : R)
    (hz1 : z1*z1=0) (hz2 : z2*z2=0) (hw : w*w*w=0)
    (hann : F*w=0) (hdiv : F=(z1+t1*w)*(z2+t2*w)*h)
    (hsurvive : F*z1*z2 ≠ 0) : False := by
  have hc := conjugate_product z1 z2 t1 t2 w hz1 hz2 hw
  have hzero : F*((z1-t1*w)*(z2-t2*w))=0 := by grind
  apply hsurvive
  grind

/-- Two proportional residual factors in the all-singleton chart are also
    impossible if the residual survives multiplication with F. -/
theorem double_residual_impossible {R : Type u} [CommRing R]
    (F q h : R) (hq : q*q*q=0) (hdiv : F=q*q*h) (hs : F*q ≠ 0) : False := by
  apply hs
  grind

/-- Conversion of the nonsingleton tail into the active pivot modulo w. -/
theorem convert_tail {R : Type u} [CommRing R] (x a w c t : R)
    (hw : w=x-a) : c*a+t*w=c*x+(t-c)*w := by grind

/-- Numerical implication for i=1,j=3: h=2s-2 forces annihilator defect at
    most one whenever the product of h annihilator factors is nonzero. -/
theorem rank_defect_one (s r : Nat) (hs : 2 ≤ s)
    (hlo : 2*s-2 ≤ 2*r) (hhi : r ≤ s) : r=s ∨ r+1=s := by omega

end ActiveSquare48
#print axioms ActiveSquare48.conjugate_product
#print axioms ActiveSquare48.two_coordinate_factors_impossible
#print axioms ActiveSquare48.double_residual_impossible
#print axioms ActiveSquare48.convert_tail
#print axioms ActiveSquare48.rank_defect_one
