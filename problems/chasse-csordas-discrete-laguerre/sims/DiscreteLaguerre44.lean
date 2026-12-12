import Std

/-! Rational algebraic checks for the discrete Laguerre inequality and its
    sharp Gaussian finite-degree extension. The complex monodromy and
    canonical-product arguments are proved analytically, not formalized. -/
namespace DiscreteLaguerre44

def infiniteExpr (a b c : Rat) : Rat := (a-b)^2 - 4*c*(a+b-2*c)

def finiteExpr (n a b : Rat) : Rat := (n-1)*(a-b)^2 - 4*n*(a+b-2)

theorem three_point_identity (a b c : Rat) :
    infiniteExpr a b c = (a+b-2*c)^2 + 4*(c^2-a*b) := by
  unfold infiniteExpr
  grind

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hh := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem infinite_if_product (a b c : Rat) (h : a*b <= c^2) :
    0 <= infiniteExpr a b c := by
  have h1 := sq_nonneg (a+b-2*c)
  have hi := three_point_identity a b c
  grind

theorem infinite_normalized_negative (a b : Rat) (ha : a <= 0) (hb : b <= 0) :
    0 < infiniteExpr a b 1 := by
  have h1 := sq_nonneg (a-b)
  unfold infiniteExpr
  grind

theorem finite_square_identity (n a b : Rat) :
    (n-1)*finiteExpr n a b =
      ((n-1)*(a+b)-2*n)^2 + 4*(n-1)^2*(1-a*b)-4 := by
  unfold finiteExpr
  grind

theorem finite_if_margin (n a b : Rat) (hn : 1 < n)
    (h : 1 <= (n-1)^2*(1-a*b)) : 0 <= finiteExpr n a b := by
  have hp := sq_nonneg ((n-1)*(a+b)-2*n)
  have hi := finite_square_identity n a b
  have hq : 0 <= (n-1)*finiteExpr n a b := by grind
  by_cases ht : 0 <= finiteExpr n a b
  · exact ht
  · have ha : 0 < n-1 := by grind
    have hb : 0 < -(finiteExpr n a b) := by grind
    have hc := Rat.mul_pos ha hb
    grind

theorem finite_negative_at_optimum (n a b : Rat) (hn : 1 < n)
    (h : (n-1)*(a+b) = 2*n)
    (hm : (n-1)^2*(1-a*b) < 1) : finiteExpr n a b < 0 := by
  have hi := finite_square_identity n a b
  rw [h] at hi
  have hz : (2*n-2*n)^2 = 0 := by grind
  rw [hz] at hi
  have hp : (n-1)*finiteExpr n a b < 0 := by grind
  by_cases ht : finiteExpr n a b < 0
  · exact ht
  · have ha : 0 <= n-1 := by grind
    have hb : 0 <= finiteExpr n a b := by grind
    have hc := Rat.mul_nonneg ha hb
    grind

theorem finite_both_negative (n a b : Rat) (hn : 1 < n)
    (ha : a <= 0) (hb : b <= 0) : 0 < finiteExpr n a b := by
  have h1 := sq_nonneg (a-b)
  have h2 : 0 <= n-1 := by grind
  have h3 := Rat.mul_nonneg h2 h1
  have h4 : 0 < n := by grind
  have h5 : 0 < 2-a-b := by grind
  have h6 := Rat.mul_pos h4 h5
  unfold finiteExpr
  grind

-- Product identity for two roots epsilon, epsilon+d, at x=0 and h=1.
theorem sharpness_product (e d : Rat) :
    (1-e)*(1-e-d)*(-1-e)*(-1-e-d) - (e*(e+d))^2 =
      1-e^2-(e+d)^2 := by
  grind

-- Gaussian quotient equality condition after clearing positive factors.
theorem zero_case (a b : Rat) (hp : a*b <= 1)
    (h : infiniteExpr a b 1 = 0) : a = 1 ∧ b = 1 := by
  have hs := sq_nonneg (a+b-2)
  have hi := three_point_identity a b 1
  have hs0 : (a+b-2)^2 = 0 := by grind
  have hab : a*b = 1 := by grind
  have hsum : a+b = 2 := by grind
  have ha : (a-1)^2 = 0 := by grind
  grind

#print axioms three_point_identity
#print axioms infinite_if_product
#print axioms infinite_normalized_negative
#print axioms finite_square_identity
#print axioms finite_if_margin
#print axioms finite_negative_at_optimum
#print axioms finite_both_negative
#print axioms sharpness_product
#print axioms zero_case
end DiscreteLaguerre44
