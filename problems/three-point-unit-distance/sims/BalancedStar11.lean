import Std

namespace BalancedStar

/-- The arithmetic equation used for a fixed rational conic. -/
theorem complete_square (a b c x y : Int) :
    (2*a*x+b*y)^2 - (b*b-4*a*c)*y^2 =
      4*a*(a*x*x+b*x*y+c*y*y) := by
  grind

/-- If the binary discriminant is a square the completed square factors. -/
theorem split_norm (u d y : Int) :
    (u-d*y)*(u+d*y) = u^2-d^2*y^2 := by
  grind

/-- The equality between the two conjugate unit constraints fixes the quotient. -/
theorem unit_quotient (q0 q1 l w v : Int)
    (h0 : q0 = 1) (h1 : q1 = 1)
    (hd : q0 = l*w + v) (hw : q0+q1 = w) :
    v = 1-2*l := by
  grind

/-- The conjugate-eigenvalue equation gives a rational binary form. -/
theorem conjugate_ratio (v w l : Int) :
    (w-v)-(1-l)*w = -(v-l*w) := by
  grind

/-- The symmetric kernel is controlled by its two diagonal terms. -/
theorem twice_product_le_squares (u v : Int) : 2*u*v ≤ u*u+v*v := by
  have h : 0 ≤ (u-v)^2 := Int.sq_nonneg _
  have he : (u-v)^2 = u*u+v*v-2*u*v := by grind
  rw [he] at h
  omega

/-- A larger side can be covered by at most twice its mass in blocks of
    the smaller side's size, without needing divisible cardinalities. -/
theorem chunk_budget (m l q r : Nat) (_hl : 0 < l) (hml : l ≤ m)
    (hm : m = q*l+r) (_hr : r < l) : (q+1)*l ≤ 2*m := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms complete_square
#print axioms split_norm
#print axioms unit_quotient
#print axioms conjugate_ratio
#print axioms twice_product_le_squares
#print axioms chunk_budget

end BalancedStar
