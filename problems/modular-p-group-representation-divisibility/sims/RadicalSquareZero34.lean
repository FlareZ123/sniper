import Std

/-! Scalar arithmetic and exact pairing-domain lemmas for the all-rank
radical-square-zero representation valuation theorem. The analytic Gaussian
count, q-binomial cancellation, and p-adic unit calculation are in the manuscript. -/
namespace RadicalSquareZero34

-- Twice the exponent binom(n-j-t,2) + r*j*t (integer polynomial).
def ex2 (r n j t : Int) : Int := (n-j-t)*(n-j-t-1)+2*r*j*t

def gain2 (r s a b : Int) : Int :=
  2*s*(a+b)+a*(a-1)+b*(b-1)+2*(r+1)*a*b

theorem low_gain (r h s a b : Int) :
    ex2 r ((r+2)*h+s) (h-a) (h-b) =
      ex2 r ((r+2)*h+s) h h + gain2 r s a b := by
  unfold ex2 gain2
  grind

theorem high_gain (r h s a b : Int) :
    ex2 r ((r+2)*h+s) (h+1+a) (h+1+b) =
      ex2 r ((r+2)*h+s) (h+1) (h+1) + gain2 r (r+3-s) a b := by
  unfold ex2 gain2
  grind

theorem corner_diff (r h s : Int) :
    ex2 r ((r+2)*h+s) (h+1) (h+1) -
      ex2 r ((r+2)*h+s) h h = 2*(r+3-2*s) := by
  unfold ex2
  grind

theorem corner_growth (r h s : Int) :
    (r+2)*ex2 r ((r+2)*h+s) h h =
    r*((r+2)*h+s)*((r+2)*h+s-1)+2*s*(s-1) := by
  unfold ex2
  grind

theorem tri_nonneg (a : Int) (ha : 0 ≤ a) : 0 ≤ a*(a-1) := by
  by_cases h : a = 0
  · simp [h]
  · exact Int.mul_nonneg ha (by omega)

theorem gain_lower (r s a b : Int) (hr : 0 ≤ r) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    2*s*(a+b) ≤ gain2 r s a b := by
  have h1 := tri_nonneg a ha
  have h2 := tri_nonneg b hb
  have h3 : 0 ≤ 2*(r+1)*a*b := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide : (0:Int) ≤ 2) (by omega : 0 ≤ r+1)) ha) hb
  unfold gain2
  grind

theorem zero_gain (r s a b : Int) (hr : 1 ≤ r) (hs : 0 ≤ s)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    gain2 r s a b = 0 ↔
    (a = 0 ∧ b = 0) ∨ (s = 0 ∧ ((a = 1 ∧ b = 0) ∨ (a = 0 ∧ b = 1))) := by
  constructor
  · intro he
    have h1 := tri_nonneg a ha
    have h2 := tri_nonneg b hb
    have h3 : 0 ≤ 2*(r+1)*a*b := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide : (0:Int) ≤ 2) (by omega : 0 ≤ r+1)) ha) hb
    have h4 := Int.mul_nonneg (Int.mul_nonneg (by decide : (0:Int) ≤ 2) hs) (by omega : 0 ≤ a+b)
    have hsum : 2*s*(a+b)=0 ∧ a*(a-1)=0 ∧ b*(b-1)=0 ∧ 2*(r+1)*a*b=0 := by
      unfold gain2 at he
      omega
    rcases hsum with ⟨h4,h1,h2,h3⟩
    have haa : a = 0 ∨ a = 1 := by
      rcases Int.mul_eq_zero.mp h1 with h|h <;> omega
    have hbb : b = 0 ∨ b = 1 := by
      rcases Int.mul_eq_zero.mp h2 with h|h <;> omega
    rcases haa with h|h <;> rcases hbb with k|k <;> simp [h,k] at * <;> omega
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,⟨rfl,rfl⟩ | ⟨rfl,rfl⟩⟩) <;> simp [gain2]

-- A strip t<=h vanishes by the finite q-binomial product since n-t>rt.
theorem strip_zero_condition (r h s t : Int) (hr : 1 ≤ r) (_hh : 0 ≤ h)
    (_hs : 0 ≤ s) (ht : t ≤ h) (hn : 0 < h+s) :
    r*t < (r+2)*h+s-t := by
  have hm := Int.mul_nonneg (by omega : 0 ≤ r+1) (by omega : 0 ≤ h-t)
  grind

-- All upper points have positive slope in the high corner expansion.
theorem high_slope (r s : Int) (hs : s ≤ r+1) : 2 ≤ r+3-s := by omega

-- Odd-r tie. r=1: the high triangle is a subset of the low square.
theorem one_loop_high_inside (h a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hi : 0 ≤ h-a-b) : a ≤ h ∧ b ≤ h := by omega

theorem one_loop_unmatched (h a b : Int) (hi : h-a-b < 0) :
    h+1 ≤ a+b := by omega

-- r>=3: every low-square point reflects into a valid high point.
theorem multi_loop_low_inside (r h s a b : Int) (hr : 3 ≤ r) (hh : 0 ≤ h)
    (hs : 3 ≤ s) (ha : a ≤ h) (hb : b ≤ h) :
    h+1 ≤ r*h+s-2-a-b := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ r-3) hh
  grind

theorem multi_loop_unmatched (h a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ho : h < a ∨ h < b) : h+1 ≤ a+b := by omega

-- A matched noncorner has an exponent gain >=s*(a+b); its paired
-- unit denominators agree through order h-(a+b). This proves the total
-- strict gap, including two powers of q for r>=3.
theorem matched_gap (s h l z : Int) (hs : 2 ≤ s) (hl : 1 ≤ l)
    (hz : h-l+1 ≤ z) : h+2 ≤ s*l+z := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ s-2) (by omega : 0 ≤ l-1)
  grind

theorem multi_matched_gap (s h l z : Int) (hs : 3 ≤ s) (hl : 1 ≤ l)
    (hz : h-l+1 ≤ z) : h+3 ≤ s*l+z := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ s-3) (by omega : 0 ≤ l-1)
  grind

theorem unmatched_gap (s h l : Int) (hs : 2 ≤ s) (hh : 0 ≤ h)
    (hl : h+1 ≤ l) : h+2 ≤ s*l := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ s-2) (by omega : 0 ≤ l)
  grind

theorem multi_unmatched_gap (s h l : Int) (hs : 3 ≤ s) (hh : 0 ≤ h)
    (hl : h+1 ≤ l) : h+3 ≤ s*l := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ s-3) (by omega : 0 ≤ l)
  grind

-- For the matched base corner ratio, set x=q^(h+1), y=q^(i-1), z=q^i.
theorem ratio_numerator (x y z : Int) :
    (1-y)*(1-z)-(1-x)*(1-x)=2*x-x*x-y-z+y*z := by grind

theorem multiloop_base_index (r h s : Int) (hr : 3 ≤ r) (hh : 0 ≤ h)
    (hs : 3 ≤ s) : h+2 ≤ r*h+s-1 := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ r-1) hh
  grind

theorem multiloop_base_index_hpos (r h s : Int) (hr : 3 ≤ r) (hh : 1 ≤ h)
    (hs : 3 ≤ s) : h+3 ≤ r*h+s-1 := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ r-1) (by omega : 0 ≤ h-1)
  grind

-- At q=2,h=0 the denominator (1-q)^2 is exactly one and
-- the leading two monomials cancel exactly, leaving an odd factor.
theorem special_two_numerator (a : Nat) :
    (1-(2:Int)^a)*(1-(2:Int)^(a+1))-1 =
      (2:Int)^a*((2:Int)^(a+1)-3) := by
  rw [Int.pow_succ]
  grind

theorem special_two_odd (a : Nat) : ((2:Int)^(a+1)-3) % 2 = 1 := by
  rw [Int.pow_succ]
  omega

#print axioms low_gain
#print axioms high_gain
#print axioms corner_diff
#print axioms corner_growth
#print axioms tri_nonneg
#print axioms gain_lower
#print axioms zero_gain
#print axioms strip_zero_condition
#print axioms high_slope
#print axioms one_loop_high_inside
#print axioms one_loop_unmatched
#print axioms multi_loop_low_inside
#print axioms multi_loop_unmatched
#print axioms matched_gap
#print axioms multi_matched_gap
#print axioms unmatched_gap
#print axioms multi_unmatched_gap
#print axioms ratio_numerator
#print axioms multiloop_base_index
#print axioms multiloop_base_index_hpos
#print axioms special_two_numerator
#print axioms special_two_odd
end RadicalSquareZero34
