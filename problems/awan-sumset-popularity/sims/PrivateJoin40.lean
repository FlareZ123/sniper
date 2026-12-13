import Std

/-! Scalar pieces of the maximal-rank/three-private-join criterion.
The projective dimension theorem and complex geometry are proved/cited in the note. -/
namespace PrivateJoin40

theorem root_branch (y s z : Rat) (h : y=z*(s-y)) : (1+z)*y=z*s := by grind

theorem exceptional_branch (y s : Rat) (h : y=(-1)*(s-y)) : s=0 := by grind

theorem branch_at_zero (z : Rat) : (1+z)*0=z*0 := by simp

theorem two_triangles_disjoint (p q r a b c : Int)
    (hp : p=1) (hq : q=1) (hr : r = -2)
    (ha : a=0) (hb : b=0) (hc : c=0) :
    p+q+r=0 ∧ a+b+c=0 := by omega

theorem two_triangles_vertex (p q r a b : Int)
    (hp : p = -2) (hq : q=1) (hr : r=1) (ha : a=1) (hb : b=1) :
    p+q+r=0 ∧ p+a+b=0 := by omega

theorem two_triangles_edge (p q a b : Int)
    (hp : p=1) (hq : q=1) (ha : a = -2) (hb : b = -2) :
    p+q+a=0 ∧ p+q+b=0 ∧ p+q=2 := by omega

theorem pow_two_gt_four (n : Nat) (hn : 3≤n) : 4<2^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 3≤n
    · have hp := ih h
      rw [Nat.pow_succ]
      omega
    · have he : n=2 := by omega
      subst n
      decide

theorem witness_nonzero (b : Int) (hb : 4<b) :
    2-b ≠ 0 ∧ 4-b ≠ 0 ∧ 2-2*b ≠ 0 ∧ 2-2*b+b ≠ 0 := by omega

-- Algebra of the derivative with an independent join variable, checked
-- in difference form before taking a derivative in the main manuscript.
theorem double_join_difference (a b s : Int) :
    a*a+(s-a)*(s-a)-(b*b+(s-b)*(s-b)) = 2*(a-b)*(a+b-s) := by grind

#print axioms root_branch
#print axioms exceptional_branch
#print axioms branch_at_zero
#print axioms two_triangles_disjoint
#print axioms two_triangles_vertex
#print axioms two_triangles_edge
#print axioms pow_two_gt_four
#print axioms witness_nonzero
#print axioms double_join_difference
end PrivateJoin40
