import Std
set_option warningAsError true

namespace DisjointConvolution73
open Lean.Grind

section Algebra
variable {F : Type} [Field F]

/-- Cross-multiplied loss in the repeated-color Hessian entry. -/
theorem repeated_color_loss (r t : F) :
    r*(r+t-1)-(r-1)*(r+t)=t := by grind

/-- Cross-multiplied margin in the mixed Hessian entry. -/
theorem mixed_margin (m r : F) :
    m*(r-1)-r*(m-1)=r-m := by grind

/-- Diagonal deficit before the disjointness factor. -/
theorem diagonal_margin (m l : F) :
    l*(m-1)-m*(l-1)=m-l := by grind

/-- Explicit two-group Schur determinant numerator. -/
theorem two_group_schur_margin (r m : F) :
    r^2-(r-m)^2=m*(2*r-m) := by grind

/-- Exact identity for the two-group weighted Cauchy bound. -/
theorem weighted_cauchy_identity (l h x y : F) :
    (l+h)*(h*x^2+l*y^2)-l*h*(x+y)^2=(h*x-l*y)^2 := by grind

end Algebra

section Arithmetic
/-- Integer parameters in the truncated residual case. -/
theorem residual_rank (r m : Int) (hr : 2 ≤ r) (hm : 2 ≤ m)
    (h : m-r ≤ 2) : -r ≤ r-m ∧ r-m ≤ r := by omega

/-- Zero or one unused rank slot makes every two-increment coefficient vanish. -/
theorem no_double_increment (k R : Nat) (h : R ≤ k+1) : ¬ k+2 ≤ R := by omega
end Arithmetic

#print axioms repeated_color_loss
#print axioms mixed_margin
#print axioms diagonal_margin
#print axioms two_group_schur_margin
#print axioms weighted_cauchy_identity
#print axioms residual_rank
#print axioms no_double_increment
end DisjointConvolution73
