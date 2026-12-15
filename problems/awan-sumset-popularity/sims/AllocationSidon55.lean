import Lean
open Lean
namespace AllocationSidon55

-- The two quadratic norm parameters differ by the fixed constant 25.
theorem dual_norm (x y : Int) :
    (x*x+y*y-5)^2-2*(x*y)^2 = (x*x-5)^2+(y*y-5)^2-25 := by grind

theorem trace_link (x y s : Rat) (h : 8*s=x*x+y*y-10) :
    2*(x*x+y*y-5) = 16*s+10 := by grind

-- The real part of any product of admissible positive real-quadratic norms is 3 mod 4.
theorem product_real_mod4 (a b p q : Int) :
    (4*a+1)*(4*b+1)+2*(2*p+1)*(2*q+1) =
      4*(4*a*b+a+b+2*p*q+p+q)+3 := by grind
theorem product_sqrt2_even (a b p q : Int) :
    (4*a+1)*(2*q+1)+(4*b+1)*(2*p+1) =
      2*(4*a*q+2*a+q+4*b*p+2*b+p+1) := by grind

-- Multiplication by either nontrivial candidate norm-one unit changes 3 to 1 mod 4.
theorem positive_unit_changes_mod4 (k l : Int) :
    3*(4*k+3)+2*2*(2*l) = 4*(3*k+2*l+2)+1 := by grind
theorem negative_unit_changes_mod4 (k l : Int) :
    3*(4*k+3)-2*2*(2*l) = 4*(3*k-2*l+2)+1 := by grind
theorem incompatible_congruences (k l : Int) : 4*k+3 ≠ 4*l+1 := by omega

-- Algebraic chord reconstruction: positive quadratic is injective on nonnegative u.
theorem quadratic_difference (A B C u v : Rat) :
    (A*u*u+B*u+C)-(A*v*v+B*v+C) = (u-v)*(A*(u+v)+B) := by grind
theorem quadratic_injective_nonnegative (A B C u v : Rat) (ha : 0 ≤ A) (hb : 0 < B)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (h : A*u*u+B*u+C=A*v*v+B*v+C) : u=v := by
  have h1 : (u-v)*(A*(u+v)+B)=0 := by
    rw [← quadratic_difference A B C u v, h]
    grind
  have hnon : 0 ≤ A*(u+v) := Rat.mul_nonneg ha (Rat.add_nonneg hu hv)
  have h2 : 0 < A*(u+v)+B := by grind
  rcases Rat.mul_eq_zero.mp h1 with hzero | hzero
  · grind
  · grind

#print axioms dual_norm
#print axioms trace_link
#print axioms product_real_mod4
#print axioms product_sqrt2_even
#print axioms positive_unit_changes_mod4
#print axioms negative_unit_changes_mod4
#print axioms incompatible_congruences
#print axioms quadratic_difference
#print axioms quadratic_injective_nonnegative
end AllocationSidon55
