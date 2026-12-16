import Lean
open Lean.Grind

/-! Scalar and counting checks for the pencil dichotomy. The polynomial
ring product identity, radicals and matching argument are analytic in
its companion manuscript. -/
namespace GoodCubicPencil78
variable {K : Type} [Field K]

theorem cross_partial_cancel (a b : K) (ha : a ≠ 0)
    (h : a*b = 0) : b = 0 := by grind

theorem cross_radial_no_unmixed (b d : K)
    (h : ∀ y : K, b+d*y = y*d) : b = 0 := by
  have hz := h 0
  grind

theorem mixed_parallel_radial_impossible (b d : K)
    (hb : b ≠ 0) (_hd : d=0)
    (h : ∀ y : K, b+d*y = y*d) : False := by
  exact hb (cross_radial_no_unmixed b d h)

theorem two_radial_coefficients (b c d : K)
    (h1 : ∀ y : K, b+d*y = y*d)
    (h2 : ∀ x : K, c+d*x = x*d) : b=0 ∧ c=0 := by
  exact ⟨cross_radial_no_unmixed b d h1, cross_radial_no_unmixed c d h2⟩

theorem alternate_rectangle (a b : K) (h2 : (2:K) ≠ 0)
    (ha : a ≠ 0) (h1 : a=b) (h2' : a+b=0) : False := by
  have hz : (2:K)*a=0 := by grind
  have hzero : a=0 := by grind
  exact ha hzero

theorem forced_pair_deficiency (m mu mu' : Nat)
    (hm : 1 ≤ m) (hmu : mu' ≤ mu) :
    mu'-(m-1) ≤ (mu-m)+1 := by omega

theorem plane_budget (p M B eta : Int)
    (h : M+B=4*p-7) (hc : M+eta ≤ 2*(p-1)) :
    B ≥ 2*p-5+eta := by omega

theorem radial_line_budget (p M B : Int)
    (h : M+B=4*p-7) (hc : M ≤ p-2) : B ≥ 3*p-5 := by omega

theorem global_pivot_parallel_budget (p M Mmax Bmin : Int)
    (h : Mmax+Bmin=4*p-7) (hforced : Mmax-1 ≤ M)
    (hcap : M+1 ≤ 2*(p-1)) : Bmin ≥ 2*p-5 := by omega

theorem global_pivot_radial_budget (p M Mmax Bmin : Int)
    (h : Mmax+Bmin=4*p-7) (hforced : Mmax-1 ≤ M)
    (hcap : M ≤ p-2) : Bmin ≥ 3*p-6 := by omega

#print axioms cross_partial_cancel
#print axioms cross_radial_no_unmixed
#print axioms mixed_parallel_radial_impossible
#print axioms two_radial_coefficients
#print axioms alternate_rectangle
#print axioms forced_pair_deficiency
#print axioms plane_budget
#print axioms radial_line_budget
#print axioms global_pivot_parallel_budget
#print axioms global_pivot_radial_budget
end GoodCubicPencil78
