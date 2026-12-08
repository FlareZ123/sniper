import Std

/-! Arithmetic core of the denominator-cleared polynomial degree barrier.
The manuscript proves the polynomial row-reduction, scattered projection
bounds, and three-translate dimension hypotheses. -/
namespace PolyBarrier53

theorem rational_degree_ge_two {n d h m : Nat}
    (hscat : 2*n ≤ h+4) (htriple : 3*n ≤ h+2*d+2)
    (hsafe : h+d+1 ≤ m) : 5*n ≤ 2*m+4 := by omega

theorem rational_degree_one {n h m : Nat}
    (hn : 4 ≤ n) (htriple : 3*n ≤ h+6)
    (hsafe : h+2 ≤ m) : 5*n ≤ 2*m+4 := by omega

theorem five_column_barrier {m : Nat} (h : 5*5 ≤ 2*m+4) : 11 ≤ m := by omega

theorem affine_cubic_inverse {K : Type} [Lean.Grind.CommRing K]
    (r x0 x1 z1 z2 z3 : K) :
    (x0-r*z1-r*r*z2)+r*z1+r*r*z2=x0 ∧
    (x1-r*z3)+r*z3=x1 := by
  constructor <;> grind

#print axioms rational_degree_ge_two
#print axioms rational_degree_one
#print axioms five_column_barrier
#print axioms affine_cubic_inverse
end PolyBarrier53
