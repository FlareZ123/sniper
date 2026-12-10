import Std
set_option warningAsError true

namespace BinaryAngleBudget24
open Lean.Grind

section Algebra
variable {F : Type} [Field F]

/-- Numerator of the fixed-cost derivative inequality, using cotangent addition. -/
theorem fixed_cost_numerator (x y : F) :
    (x + 4*y)*(x+y) - 9*(x*y-1) = (x-2*y)^2+9 := by grind

/-- Numerator of the boundary derivative inequality. -/
theorem boundary_numerator (x y : F) :
    (x+y)*(x+y) - 3*(x*y-1) = x^2-x*y+y^2+3 := by grind

theorem boundary_positive_numerator (x y : F) :
    2*(x^2-x*y+y^2+3) = (x-y)^2+x^2+y^2+6 := by grind

/-- Exact telescope of the averaged magnitude and angle identities. -/
theorem potential_step (m m' e e' v b L U tau h : F)
    (hm : 2*m'+b=L) (he : 2*e'+v=h)
    (hf : 2*m+b=U+tau*(2*e+v-h)) :
    2*((m'-tau*e')-(m-tau*e))=L-U := by grind

/-- If the potential step has constant positive increment, its finite
    iterates grow linearly. This algebraic statement is independent of limits. -/
theorem telescope (p : Nat → Int) (d : Int)
    (h : ∀ n, p (n+1)=p n+d) (n : Nat) :
    p n=p 0+(n : Int)*d := by
  induction n with
  | zero => simp
  | succ n ih => rw [h,ih]; grind
end Algebra

section Angle
/-- Lift uniqueness: the wrapped sum cannot fit within the allowed range. -/
theorem no_wrap_integer (s v h w B P : Int)
    (_hP : 0 < P) (hs : 0 ≤ s ∧ s ≤ 2*w)
    (hv : 0 ≤ v ∧ v < B) (hh : 0 ≤ h ∧ h < P)
    (_hw : 0 ≤ w ∧ w < P) (hB : B ≤ h+2*(P-w))
    (hcase : s=h-v ∨ s=h-v+2*P ∨ s=h-v-2*P) : s=h-v := by omega
end Angle

#print axioms fixed_cost_numerator
#print axioms boundary_numerator
#print axioms boundary_positive_numerator
#print axioms potential_step
#print axioms telescope
#print axioms no_wrap_integer
end BinaryAngleBudget24
