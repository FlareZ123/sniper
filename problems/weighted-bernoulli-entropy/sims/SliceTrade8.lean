import Std

namespace SliceTrade8

-- The two denominators in the second difference of a balanced-trade mass.
theorem denom_gap (n k t : Rat) :
    k*(n-k-t+1) - (k+1-t)*(n-k) = (t-1)*(n-2*k) := by grind

-- Clearing the denominators in the lower curvature bound for a single trade.
theorem trade_numerator (n k t : Rat) :
    (n-2*k-1)*k*(n-k-t+1) - (n-2*k+1)*(k+1-t)*(n-k)
      + 2*(k+1-t)*(n-k) = (t-1)*(n-2*k)*(n-2*k-1) := by grind

-- The integer gap n-2*k is either zero or at least one, so the numerator
-- is nonnegative in the lower half of the slice sequence.
theorem trade_sign (n k t : Int) (ht : 1 ≤ t) (hk : 2*k ≤ n) :
    0 ≤ (t-1)*(n-2*k)*(n-2*k-1) := by
  by_cases h : n-2*k = 0
  · simp [h]
  · have h1 : 0 ≤ t-1 := by omega
    have h2 : 0 ≤ n-2*k := by omega
    have h3 : 0 ≤ n-2*k-1 := by omega
    exact Int.mul_nonneg (Int.mul_nonneg h1 h2) h3

-- The positive denominators needed when the trade is active.
theorem positive_denoms (n k t : Int) (ht : 1 ≤ t) (hk : t ≤ k)
    (hn : 2*k ≤ n) : 0 < k*(n-k-t+1) ∧ 0 < (k+1-t)*(n-k) := by
  constructor
  · exact Int.mul_pos (by omega) (by omega)
  · exact Int.mul_pos (by omega) (by omega)

-- The exact two-draw second difference, valid for any function values.
-- The mixed probabilities coincide by sampling without replacement.
theorem two_draw_identity (p00 p01 p10 p11 f0 f1 f2 : Rat)
    (hm : p01 = p10) (hs : p00+p01+p10+p11=1) :
    p00*f0+(p01+p10)*f1+p11*f2 -
      2*((p00+p01)*f0+(p10+p11)*f1)+f0 = p11*(f2-2*f1+f0) := by grind

theorem two_draw_concavity (p00 p01 p10 p11 f0 f1 f2 : Rat)
    (hm : p01 = p10) (hs : p00+p01+p10+p11=1)
    (hp : 0 ≤ p11) (hf : f0+f2 ≤ 2*f1) :
    p00*f0+(p01+p10)*f1+p11*f2 -
      2*((p00+p01)*f0+(p10+p11)*f1)+f0 ≤ 0 := by
  rw [two_draw_identity p00 p01 p10 p11 f0 f1 f2 hm hs]
  have h := Rat.mul_nonneg hp (show 0 ≤ 2*f1-f2-f0 by grind)
  grind

-- The exact entropy-product comparison follows by clearing positive
-- integer layer denominators; this checks its linear-log expression.
theorem entropy_log_identity (L a b c x y z u v w : Rat)
    (ha : a*x=L) (hb : b*y=L) (hc : c*z=L) :
    2*b*(y*v) - a*(x*u) - c*(z*w) = L*(2*v-u-w) := by grind

-- Harmonic-mean bound on the pair of endpoint denominators.
theorem harmonic_numerator (n k : Rat) :
    (n+2)^2 - 4*(k+1)*(n-k+1) = (n-2*k)^2 := by grind

theorem harmonic_sign (n k : Rat) :
    4*(k+1)*(n-k+1) ≤ (n+2)^2 := by
  have h : 0 ≤ (n-2*k)^2 := by
    by_cases h0 : 0 ≤ n-2*k
    · have h1 := Rat.mul_nonneg h0 h0
      grind
    · have h1 : 0 ≤ -(n-2*k) := by grind
      have h2 := Rat.mul_nonneg h1 h1
      grind
  grind

-- Strict slack between the singleton curvature margin and the worst-case
-- balanced-trade loss, using log 2 < 1 and n >= 4.
theorem margin_strict (n t l : Rat) (hn : 4 ≤ n) (ht : 0 < t)
    (hl : l < 1) : 4*t*l*(n+2) < 8*t*(n-1) := by
  have h1 : 0 < 1-l := by grind
  have h2 : 0 < n+2 := by grind
  have h3 : 0 < (1-l)*(n+2) := Rat.mul_pos h1 h2
  have h4 : 0 ≤ n-4 := by grind
  have h5 : 0 < 4*t*((1-l)*(n+2)+(n-4)) := by
    exact Rat.mul_pos (by grind) (by grind)
  grind

#print axioms denom_gap
#print axioms trade_numerator
#print axioms trade_sign
#print axioms positive_denoms
#print axioms two_draw_identity
#print axioms two_draw_concavity
#print axioms entropy_log_identity
#print axioms harmonic_sign
#print axioms margin_strict
end SliceTrade8
