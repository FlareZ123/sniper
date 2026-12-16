
import Std
/-! Scalar/rational certificate for the shifted multi-numerator cosine
    comparison. Gamma, real majorization, Laplace transforms and Rouche
    are proved analytically in the manuscript, not formalized here. -/
namespace HalfOffset51

theorem pair_square (x y : Rat) :
    x + x*y*y - 2*x*y = x*(1-y)*(1-y) := by
  grind

theorem rat_square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    rw [he] at h
    exact h

theorem paired_exponential (x y : Rat) (hx : 0 ≤ x) :
    2*x*y ≤ x + x*y*y := by
  have h := Rat.mul_nonneg hx (rat_square_nonneg (1-y))
  have he : x*((1-y)*(1-y)) = x + x*y*y - 2*x*y := by grind
  rw [he] at h
  grind

theorem common_triple_sums (s M m : Rat)
    (hlo : M+2*m ≤ s) (hhi : s ≤ 2*M+m) :
    m ≤ s-M-m ∧ s-M-m ≤ M := by
  constructor <;> grind

-- Uniform asymmetric range t in [2,6]: 6(t+1)^2 <= 49t.
theorem asymmetry_ratio (t : Rat) (hlo : 2 ≤ t) (hhi : t ≤ 6) :
    6*(t+1)*(t+1) ≤ 49*t := by
  have h1 : 0 ≤ 6-t := by grind
  have h2 : 0 ≤ 6*t-1 := by grind
  have h := Rat.mul_nonneg h1 h2
  have he : (6-t)*(6*t-1) = 49*t - 6*(t+1)*(t+1) := by grind
  rw [he] at h
  grind

-- (22/7)^2 * 49/6 < 81.
theorem asymmetric_pi_margin : (22 : Nat)^2 * 49 < 81 * 7^2 * 6 := by decide
-- Equal real slopes >=1: the two possible sorted prefixes.
theorem equal_prefix_large (r k m : Rat) (hkr : k ≤ r)
    (hk : 0 ≤ k) (hm : 0 ≤ m) :
    (r+1)*k*m ≤ (k+1)*(r*m+1) := by
  have hrk : 0 ≤ r-k := by grind
  have h := Rat.mul_nonneg hrk hm
  have he : (k+1)*(r*m+1) - (r+1)*k*m = (r-k)*m + k+1 := by grind
  grind

theorem equal_prefix_small (r k m : Rat) (hkr : k ≤ r)
    (hr : 0 ≤ r) (hm : 1 ≤ m) :
    (r+1)*(2+(k-1)*m) ≤ (k+1)*(r*m+1) := by
  have ha : 0 ≤ 2*r-k+1 := by grind
  have hb : 0 ≤ m-1 := by grind
  have h := Rat.mul_nonneg ha hb
  have he : (k+1)*(r*m+1) - (r+1)*(2+(k-1)*m) =
      (2*r-k+1)*(m-1) := by grind
  grind

-- Strict constants for all 1 <= r <= 5, using pi < 22/7.
theorem r1_margin : (2 : Nat) < 4 := by decide
theorem r2_margin : (22 : Nat) < 4*7 := by decide
theorem r3_margin : (8 : Nat)*22^2 < 4*27*7^2 := by decide
theorem r4_margin : (3 : Nat)*22^2 < 2*16*7^2 := by decide
theorem r5_margin : (32 : Nat)*22^4 < 3125*7^4 := by decide
theorem equal_below_one_example : (5 : Nat)*22 < 18*7 := by decide

#print axioms pair_square
#print axioms rat_square_nonneg
#print axioms paired_exponential
#print axioms common_triple_sums
#print axioms asymmetry_ratio
#print axioms asymmetric_pi_margin
#print axioms equal_prefix_large
#print axioms equal_prefix_small
#print axioms r1_margin
#print axioms r2_margin
#print axioms r3_margin
#print axioms r4_margin
#print axioms r5_margin
#print axioms equal_below_one_example
end HalfOffset51
