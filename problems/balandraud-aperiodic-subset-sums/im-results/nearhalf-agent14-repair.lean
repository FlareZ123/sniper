import Lean

namespace NearHalfAgent14

def F (m : Int) : Int := 1 + ((m + 1) * (m + 1)) / 4

def T (m : Int) : Int := m * (m + 1) / 2

def kstDenom (s b q : Int) : Int :=
  (2*b - 1) * (2*b + 2*s + 5) + q * (2*s - q - 2)

def kstNumer (s b : Int) : Int := 4 * (s + 1) * b * b

/-- The smaller-side estimate implies the scale hypothesis for BGGH Lemma 4.3. -/
theorem five_b_of_small_side (s b : Int) (hs : 24 ≤ s)
    (hb : s*s - 5*s + 6 ≤ 2*b) :
    2*s*s ≤ 5*b := by
  omega

/-- The remainder term in BGGH Lemma 4.3 is maximized at q=s-1. -/
theorem q_term_bound (s q : Int) (hqlo : -1 ≤ q) (hqhi : q ≤ 2*s) :
    q * (2*s - q - 2) ≤ (s - 1) * (s - 1) := by
  omega

theorem kst_denominator_positive (s b q : Int) (hs : 24 ≤ s)
    (hb : 2*s*s ≤ 5*b) (hqlo : -1 ≤ q) (hqhi : q ≤ 2*s) :
    0 < kstDenom s b q := by
  omega

/-- The Lemma 4.3 quotient is strictly greater than s-2. -/
theorem kst_ratio_gt_s_minus_two (s b q : Int) (hs : 24 ≤ s)
    (hb : 2*s*s ≤ 5*b) (hqlo : -1 ≤ q) (hqhi : q ≤ 2*s) :
    (s - 2) * kstDenom s b q < kstNumer s b := by
  omega

/-- An integer boundary satisfying the Lemma 4.3 lower bound is at least s-1. -/
theorem integer_boundary_gain (s b q alpha : Int) (hs : 24 ≤ s)
    (hb : 2*s*s ≤ 5*b) (hqlo : -1 ≤ q) (hqhi : q ≤ 2*s)
    (halpha : alpha * kstDenom s b q ≥ kstNumer s b) :
    s - 1 ≤ alpha := by
  have hd := kst_denominator_positive s b q hs hb hqlo hqhi
  have hr := kst_ratio_gt_s_minus_two s b q hs hb hqlo hqhi
  omega

/-- The p=17, D=3, m=2k=140 parameters satisfy density/minimality
    but fail the extra M>=k^2+k+1 hypothesis used in the weaker argument. -/
theorem p17_even_boundary_gap :
    F 139 < 4913 ∧ 2 * F 140 > 4914 ∧
    4913 < 70*70 + 70 + 1 ∧
    2 * (4913 - (T 71 - 2)) < 71 * (71 - 3) := by
  decide

end NearHalfAgent14
