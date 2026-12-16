import Std

namespace SlopeDegree15

-- A slope factor whose horizontal width is bounded by the maximum block
-- width (or by 2 in the isolated cancellation case) lies below d.
theorem factor_width_lt (d w L : Nat) (hd : 2<d) (hL : L<d)
    (hw : w≤L ∨ w≤2) : w<d := by omega

-- If the width bound holds on every finite truncation, no infinite
-- constant-slope block can begin at a finite index.
theorem no_infinite_block (d a : Nat) (hd : 0<d)
    (h : ∀ b : Nat, a≤b → b-a<d) : False := by
  have := h (a+d) (by omega)
  omega

-- Integer-scaled J_3 for gamma=(1,1,3/4,T^2), Z=3X.
def cubic (t z : Int) : Int := 27*(z+2)^2 + 4*t^2*z^3

theorem cubic_cluster (t y : Int) :
    cubic t (-2+3*t*y) = t^2*(243*y^2+4*(-2+3*t*y)^3) := by
  unfold cubic
  grind

theorem cluster_residue (y : Int) :
    243*y^2+4*(-2+3*0*y)^3 = 243*y^2-32 := by grind

-- Exact discriminants after clearing denominators: J_2, J_3's width-two
-- residue block, and the EGF zero-tail test.
theorem jensen_egf_discriminants :
    (12:Int)^2-4*9*4=0 ∧
    (8:Int)^2-4*3*8= -32 := by decide

-- Correct coefficient scaling for J_2=1+2X+(3/4)X^2.
theorem quadratic_jensen_discriminant : (8:Int)^2-4*3*4=16 := by decide

#print axioms factor_width_lt
#print axioms no_infinite_block
#print axioms cubic_cluster
#print axioms cluster_residue
#print axioms jensen_egf_discriminants
#print axioms quadratic_jensen_discriminant
end SlopeDegree15
