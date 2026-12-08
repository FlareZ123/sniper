import Std

namespace KneserCuts9

/-- The factor-pair comparison underlying the reflected weight ratio. -/
theorem factor_pair (a x y : Int) : (a-x)*(a-y) = x*y + a*(a-x-y) := by
  grind

/-- The sign of a product-ratio minus one is affine in z. -/
theorem affine_sign (A B C z : Int) :
    (z+A)*(z+B)-z*(z+C) = (A+B-C)*z+A*B := by
  grind

/-- Positive-to-negative switch: the coefficient of z is positive, z decreases. -/
theorem affine_desc (a b z z' : Int) (ha : 0 ≤ a) (hz : z' ≤ z) :
    a*z'+b ≤ a*z+b := by
  have h := Int.mul_le_mul_of_nonneg_left hz ha
  omega

/-- Negative-to-positive switch: the coefficient of z is nonpositive. -/
theorem affine_asc (a b z z' : Int) (ha : a ≤ 0) (hz : z' ≤ z) :
    a*z+b ≤ a*z'+b := by
  have h := Int.mul_le_mul_of_nonpos_left ha hz
  omega

/-- Descending symmetric product on the high half (x+y fixed). -/
theorem product_desc (x y : Int) (h : y ≤ x+1) :
    (x+1)*(y-1) ≤ x*y := by
  have h' : (x+1)*(y-1) = x*y + y-x-1 := by grind
  omega

/-- When A>0, B<=0 and coefficient<=0, all ratio increments are nonpositive. -/
theorem odd_all_negative (A B c z : Int) (hA : 0 ≤ A) (hB : B ≤ 0)
    (hc : c ≤ 0) (hz : 0 ≤ z) : c*z+A*B ≤ 0 := by
  have h1 := Int.mul_nonpos_of_nonpos_of_nonneg hc hz
  have h2 := Int.mul_nonpos_of_nonneg_of_nonpos hA hB
  omega

/-- The two possible high baselines give the stated low-potential increments. -/
theorem costs (u v b : Int) (hb : b = 0 ∨ b = 1) :
    (3*u + v) - (2*u + 2*v) = u-v ∧
    (4*u + b*v) - (3*u+v) = (if b=1 then u else u-v) := by
  rcases hb with rfl | rfl <;> simp <;> omega

/-- Prefix minimum endpoint lemma from monotone-sign increments: if every
    prefix before a cut is nonnegative, and values subsequently decrease,
    each prefix is at least one of the two endpoint values. -/
theorem prefix_min_endpoint (f : Nat → Int) (N c i : Nat)
    (hi : i ≤ N) (_h0 : f 0 = 0)
    (hpre : ∀ j, j ≤ c → 0 ≤ f j)
    (hpost : ∀ j, c < j → j ≤ N → f N ≤ f j) :
    min 0 (f N) ≤ f i := by
  by_cases h : i ≤ c
  · have := hpre i h
    omega
  · have := hpost i (by omega) hi
    omega

/-- Abstract three-cut reduction. For x<=y, A,B are prefix increments;
    their endpoint lower bounds suffice when negative B(x) forces the
    tail of A to be nonincreasing. -/
theorem three_cut (A B : Nat → Int) (N x y : Nat)
    (hxy : x ≤ y) (hy : y ≤ N)
    (hA : ∀ j, j ≤ N → min 0 (A N) ≤ A j)
    (hB : ∀ j, j ≤ N → min 0 (B N) ≤ B j)
    (htail : B x < 0 → A N ≤ A y) :
    min 0 (min (A N) (A N+B N)) ≤ A y+B x := by
  by_cases h : B x < 0
  · have ha := htail h
    have hb := hB x (by omega)
    omega
  · have ha := hA y hy
    omega

#print axioms factor_pair
#print axioms affine_sign
#print axioms affine_desc
#print axioms affine_asc
#print axioms product_desc
#print axioms odd_all_negative
#print axioms costs
#print axioms prefix_min_endpoint
#print axioms three_cut
end KneserCuts9
