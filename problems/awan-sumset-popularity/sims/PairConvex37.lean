import Lean

namespace PairConvex37

-- Algebraic core of pair-subspace rank obstruction, denominator-free.
theorem det_pair_difference (a b c d lam mu : Int) :
    (a-c)*(lam*b-mu*d) - (b-d)*(lam*a-mu*c) =
      (lam-mu)*(a*d-b*c) := by
  grind

theorem det_pair_scaled (a b c d lam mu : Int)
    (h : (a-c)*(lam*b-mu*d) - (b-d)*(lam*a-mu*c) = 0)
    (hd : a*d-b*c ≠ 0) : lam = mu := by
  rw [det_pair_difference] at h
  have hz : lam-mu = 0 := (Int.mul_eq_zero.mp h).resolve_right hd
  omega

-- The mediant pair-join weights add to singleton plus triple weight.
theorem max_mediant (a b : Int) :
    max (max 0 a) (a+b) + max (max 0 b) (a+b) =
      max 0 (a+b) + max 0 a + max 0 b := by
  omega

-- Convex decreasing hinge has nonnegative rectangular difference.
theorem hinge_rectangle (h w x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ max 0 (h-w) - max 0 (h-w-x) - max 0 (h-w-y) + max 0 (h-w-x-y) := by
  omega

theorem hinge_base_positive (h a b j : Int) (ha : a < h) (hb : b < h)
    (_hja : a ≤ j) (hjb : b ≤ j) :
    0 < max 0 (h-a) + max 0 (h-b) - max 0 (h-j) := by
  omega

-- Two-form residual: a negative quadratic coefficient survives on ker L.
theorem centered_second_negative (h s m : Int) (hh : h ≠ 0) (hs : s < 0) (hm : m ≠ 0) :
    12*h*h*s*m*m < 0 := by
  have h1 : 0 < h*h := by
    rcases (show h < 0 ∨ 0 < h by omega) with hn | hp
    · exact Int.mul_pos_of_neg_of_neg hn hn
    · exact Int.mul_pos hp hp
  have h2 : 0 < m*m := by
    rcases (show m < 0 ∨ 0 < m by omega) with hn | hp
    · exact Int.mul_pos_of_neg_of_neg hn hn
    · exact Int.mul_pos hp hp
  calc
    12*h*h*s*m*m = (12*(h*h)*(m*m))*s := by grind
    _ < 0 := Int.mul_neg_of_pos_of_neg (Int.mul_pos (Int.mul_pos (by decide) h1) h2) hs

#print axioms det_pair_difference
#print axioms det_pair_scaled
#print axioms max_mediant
#print axioms hinge_rectangle
#print axioms hinge_base_positive
#print axioms centered_second_negative

end PairConvex37
