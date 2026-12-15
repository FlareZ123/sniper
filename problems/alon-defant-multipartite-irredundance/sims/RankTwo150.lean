import Std
namespace RankTwo150

-- The degree-zero, one and two coordinates of a multiaffine tensor
-- suffice to classify the pure tensors on a line through two pure tensors.
theorem product_difference (a b c d t : Rat) :
  (t*a+(1-t)*b)*(t*c+(1-t)*d) - (t*(a*c)+(1-t)*(b*d)) = -(t*(1-t)*(a-b)*(c-d)) := by
  grind

theorem two_coordinate_line {I : Type} (x y z : I → Rat) (a b : Rat)
    (h0 : a + b = 1)
    (h1 : ∀ i, z i = a*x i + b*y i)
    (h2 : ∀ i j, i ≠ j → z i*z j = a*(x i*x j) + b*(y i*y j))
    (i j : I) (hij : i ≠ j) (hi : x i ≠ y i) (hj : x j ≠ y j) :
    z = x ∨ z = y := by
  have hb : b = 1-a := by grind
  have hx := product_difference (x i) (y i) (x j) (y j) a
  have hi1 := h1 i
  have hj1 := h1 j
  have hij2 := h2 i j hij
  have hprod : a*b*(x i-y i)*(x j-y j) = 0 := by grind
  have hni : x i-y i ≠ 0 := by grind
  have hnj : x j-y j ≠ 0 := by grind
  have hab : a*b = 0 := by
    rcases Rat.mul_eq_zero.mp hprod with hp | hp
    · rcases Rat.mul_eq_zero.mp hp with hp | hp
      · exact hp
      · exact False.elim (hni hp)
    · exact False.elim (hnj hp)
  rcases Rat.mul_eq_zero.mp hab with ha | hb0
  · right
    have hb1 : b = 1 := by grind
    funext k
    have h := h1 k
    grind
  · left
    have ha1 : a = 1 := by grind
    funext k
    have h := h1 k
    grind

theorem fixed_coordinate_line {I : Type} (x y z : I → Rat) (a b : Rat)
    (h0 : a+b=1) (h1 : ∀ i, z i = a*x i+b*y i) (i : I)
    (hi : x i = y i) : z i=x i := by
  have h := h1 i
  grind

-- Arithmetic interface: a nonempty family in a coordinate slice has at least
-- two cells in every missing nonempty binary-support class.  The count of
-- represented classes is bounded by the tensor rank.  These two facts pay
-- the entire rank deficit without assuming that clone weights are monotone.
theorem slice_pays_rank_deficit (d r supportCount residual b : Nat)
    (hs : supportCount ≤ r)
    (hc : 2^d ≤ 2*supportCount + residual)
    (hb : b + 2*r ≤ 2^d) : b ≤ residual := by omega

-- High lonely rank, together with the private-neighbor argument, limits the
-- social part to at most two vertices.
theorem high_rank_social (d r b : Nat)
    (h : 2^d ≤ 2*r+2) (hb : b+2*r ≤ 2^d) : b ≤ 2 := by omega

#print axioms product_difference
#print axioms two_coordinate_line
#print axioms fixed_coordinate_line
#print axioms slice_pays_rank_deficit
#print axioms high_rank_social
end RankTwo150
