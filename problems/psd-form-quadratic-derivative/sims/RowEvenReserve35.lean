import Std

/-! Finite algebraic and rank obligations for the arbitrary common
row-even angular theorem. The analytic reserve/minimax and
projective zero-set arguments are in the manuscript. -/
namespace RowEvenReserve35

theorem planar_boundary_dimension (m : Nat) (hm : m <= 4) :
    m + 3 < 1 + 3 + 5 := by omega

theorem full_boundary_dimension (m : Nat) (hm : m <= 4) :
    m + 6 < 1 + 6 + 15 := by omega

theorem pair_cost (h : Nat) (hh : h <= 7) :
    2*(h+1) <= 16 ∧ 0 < 16-2*h := by omega

theorem planar_even_cost (m : Nat) (hm : m <= 4) :
    2*(m+3-1) <= 12 := by omega

theorem planar_odd_cost (m : Nat) (hm : m <= 4) :
    2*(m+1)+2 <= 12 := by omega

theorem mixed_rank_cost (m b : Nat) (hm : m <= 4) (hb : b <= 3) :
    2*(m-1+b)+4 <= 16 := by omega

theorem planar_ternary_budget : 12+4 <= 16 := by decide

theorem quadratic_minimum_identity (a b d t : Int) :
    4*a*(a*t*t+b*t+d) = (2*a*t+b)^2 + (4*a*d-b*b) := by grind

theorem additive_residual (mi ri ci other : Int) (h : ci^2*(mi+ri)=1) :
    ci^2*ri-other = 1-(ci^2*mi+other) := by grind

theorem finite_reserve_normalization (c m : Nat) (h : c <= 16) (hm : m <= c) :
    16-c <= 16-m := by omega

-- Degree partitions of a square-free real quartic after excluding a
-- conjugate-complex degree-four factor: absolute quartic/cubic have
-- <=3/1 singular zeros; conjugate degree-two factors have <=1 zero.
theorem squarefree_negative_quartic_budget :
    ∀ a b c d : Fin 5,
      a.val + 2*b.val + 3*c.val + 4*d.val = 4 →
      b.val + c.val + 3*d.val <= 3 := by decide

#print axioms planar_boundary_dimension
#print axioms full_boundary_dimension
#print axioms pair_cost
#print axioms planar_even_cost
#print axioms planar_odd_cost
#print axioms mixed_rank_cost
#print axioms planar_ternary_budget
#print axioms quadratic_minimum_identity
#print axioms additive_residual
#print axioms finite_reserve_normalization
#print axioms squarefree_negative_quartic_budget
end RowEvenReserve35
