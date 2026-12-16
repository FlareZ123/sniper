import Lean

/- A101 maintenance for #4907. The original blob 8ba8a2a54334f96380163b3732f0887f515c7eae
   failed its five nonlinear omega calls. Keep the statements, expose products
   and polynomial identities, and check independently of Boundary101.lean. -/
namespace NearHalfAgent14

private theorem sq (x : Int) : 0 ≤ x*x := by
  by_cases h : x ≥ 0
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have e : -x * -x = x*x := by grind only
    rw [← e]
    exact Int.mul_nonneg hn hn

def F (m : Int) : Int := 1 + ((m + 1) * (m + 1)) / 4

def T (m : Int) : Int := m * (m + 1) / 2

def kstDenom (s b q : Int) : Int :=
  (2*b - 1) * (2*b + 2*s + 5) + q * (2*s - q - 2)

def kstNumer (s b : Int) : Int := 4 * (s + 1) * b * b

/-- The smaller-side estimate implies the scale hypothesis for BGGH Lemma 4.3. -/
theorem five_b_of_small_side (s b : Int) (hs : 24 ≤ s)
    (hb : s*s - 5*s + 6 ≤ 2*b) :
    2*s*s ≤ 5*b := by
  have h := Int.mul_nonneg (by omega : 0 ≤ s-24) (by omega : 0 ≤ s-1)
  have e : (s-24)*(s-1) = s*s-25*s+24 := by grind only
  have e' : 2*s*s = 2*(s*s) := by grind only
  omega

/-- The remainder term in BGGH Lemma 4.3 is maximized at q=s-1. -/
theorem q_term_bound (s q : Int) (_hqlo : -1 ≤ q) (_hqhi : q ≤ 2*s) :
    q * (2*s - q - 2) ≤ (s - 1) * (s - 1) := by
  have h := sq (q-s+1)
  have e : q*(2*s-q-2)+(q-s+1)*(q-s+1) = (s-1)*(s-1) := by grind only
  omega

theorem kst_denominator_positive (s b q : Int) (hs : 24 ≤ s)
    (hb : 2*s*s ≤ 5*b) (hqlo : -1 ≤ q) (hqhi : q ≤ 2*s) :
    0 < kstDenom s b q := by
  have h := Int.mul_le_mul_of_nonneg_right (by omega : 2 ≤ 2*s) (by omega : 0 ≤ s)
  have f := Int.mul_nonneg (by omega : 0 ≤ q+2) (by omega : 0 ≤ 2*s-q)
  have g := Int.mul_nonneg (by omega : 0 ≤ 2*b-4) (by omega : 0 ≤ 2*b+2*s+5)
  have eq : kstDenom s b q =
      (2*b-4)*(2*b+2*s+5) + (q+2)*(2*s-q) + 6*b + 2*s + 15 := by
    unfold kstDenom
    grind only
  omega

/-- The Lemma 4.3 quotient is strictly greater than s-2. -/
theorem kst_ratio_gt_s_minus_two (s b q : Int) (hs : 24 ≤ s)
    (hb : 2*s*s ≤ 5*b) (_hqlo : -1 ≤ q) (_hqhi : q ≤ 2*s) :
    (s - 2) * kstDenom s b q < kstNumer s b := by
  have h := Int.mul_le_mul_of_nonneg_right (by omega : 24 ≤ s) (by omega : 0 ≤ s)
  have e : 2*s*s = 2*(s*s) := by grind only
  have f := Int.mul_nonneg (by omega : 0 ≤ b) (by omega : 0 ≤ 12*b-4*(s*s)+16-3*s)
  have g := Int.mul_nonneg (by omega : 0 ≤ s) (by omega : 0 ≤ 3*b-s*s)
  have j := Int.mul_nonneg (by omega : 0 ≤ s-2) (sq (q-s+1))
  have eq : kstNumer s b - (s-2)*kstDenom s b q =
      b*(12*b-4*(s*s)+16-3*s)+s*(3*b-s*s)+(s-2)*((q-s+1)*(q-s+1))
      + 6*(s*s)-4*s-8 := by
    unfold kstNumer kstDenom
    grind only
  omega

/-- An integer boundary satisfying the Lemma 4.3 lower bound is at least s-1. -/
theorem integer_boundary_gain (s b q alpha : Int) (hs : 24 ≤ s)
    (hb : 2*s*s ≤ 5*b) (hqlo : -1 ≤ q) (hqhi : q ≤ 2*s)
    (halpha : alpha * kstDenom s b q ≥ kstNumer s b) :
    s - 1 ≤ alpha := by
  have hd := kst_denominator_positive s b q hs hb hqlo hqhi
  have hr := kst_ratio_gt_s_minus_two s b q hs hb hqlo hqhi
  by_cases h : s-1 ≤ alpha
  · exact h
  have := Int.mul_le_mul_of_nonneg_right (by omega : alpha ≤ s-2)
    (by omega : 0 ≤ kstDenom s b q)
  omega

/-- The p=17, D=3, m=2k=140 parameters satisfy density/minimality
    but fail the extra M>=k^2+k+1 hypothesis. The balanced k,k split separately excludes these parameters. -/
theorem p17_even_boundary_gap :
    F 139 < 4913 ∧ 2 * F 140 > 4914 ∧
    4913 < 70*70 + 70 + 1 ∧
    2 * (4913 - (T 71 - 2)) < 71 * (71 - 3) := by
  decide

#print axioms five_b_of_small_side
#print axioms q_term_bound
#print axioms kst_denominator_positive
#print axioms kst_ratio_gt_s_minus_two
#print axioms integer_boundary_gain
#print axioms p17_even_boundary_gap
end NearHalfAgent14
