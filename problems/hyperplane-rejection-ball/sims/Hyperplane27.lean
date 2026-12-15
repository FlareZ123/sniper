import Std

namespace Hyperplane27

/-- Algebra behind the refined cap comparison: if the difference of squares
    is bounded by c^2 + e(t+x), the root gap is at most c+e. The
    hypotheses are rational analogues of the real inequalities used in
    the analytic proof; no integration or real convergence is formalized. -/
theorem root_gap (t x c e : Rat) (hx : 0 ≤ x) (_hxt : x ≤ t)
    (hc : 0 ≤ c) (he : 0 ≤ e)
    (h : (t-x)*(t+x) ≤ c*c + e*(t+x)) : t-x ≤ c+e := by
  by_cases hsmall : t+x ≤ c
  · grind
  · have hbig : c ≤ t+x := by grind
    have htpos : 0 < t+x := by grind
    have hcc : c*c ≤ c*(t+x) := Rat.mul_le_mul_of_nonneg_left hbig hc
    have hprod : (t-x)*(t+x) ≤ (c+e)*(t+x) := by grind
    exact Rat.le_of_mul_le_mul_right hprod htpos

/-- Square-root Holder step, stated as a square inequality. -/
theorem square_gap (t x : Rat) (hx : 0 ≤ x) (_hxt : x ≤ t) :
    (t-x)*(t-x) ≤ t*t-x*x := by
  have hnon : 0 ≤ t-x := by grind
  have hle : t-x ≤ t+x := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hle hnon
  grind

/-- The noncommuted ratio identity used to compare cap-deficit quantiles. -/
theorem ratio_identity (x t r k : Rat) (heq : (1+x)*k = r*(1+t)) :
    (k-1)*(1+x) = (r-1)*(1+t)+(t-x) := by grind

/-- Two-sided multiplicative error propagation without dividing by the
    small target deficit. Works even as the deficit tends to zero. -/
theorem ratio_bound (x t r k E D : Rat)
    (hx : 0 ≤ x) (ht : 0 ≤ t) (ht1 : t ≤ 1)
    (hE : 0 ≤ E) (_hD : 0 ≤ D)
    (hrlo : -E ≤ r-1) (hrhi : r-1 ≤ E)
    (hdlo : -D ≤ t-x) (hdhi : t-x ≤ D)
    (heq : (1+x)*k = r*(1+t)) :
    1-2*E-D ≤ k ∧ k ≤ 1+2*E+D := by
  have htpos : 0 ≤ 1+t := by grind
  have hxp : 0 < 1+x := by grind
  have hx1 : 1 ≤ 1+x := by grind
  have ht2 : 1+t ≤ 2 := by grind
  have hu := Rat.mul_le_mul_of_nonneg_right hrhi htpos
  have hl := Rat.mul_le_mul_of_nonneg_right hrlo htpos
  have hE2 := Rat.mul_le_mul_of_nonneg_left ht2 hE
  have he := ratio_identity x t r k heq
  have hupper : (k-1)*(1+x) ≤ 2*E+D := by grind
  have hlower : -(2*E+D) ≤ (k-1)*(1+x) := by grind
  have hnon : 0 ≤ 2*E+D := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hx1 hnon
  constructor
  · have hh : (-(2*E+D))*(1+x) ≤ (k-1)*(1+x) := by grind
    have hb := Rat.le_of_mul_le_mul_right hh hxp
    grind
  · have hh : (k-1)*(1+x) ≤ (2*E+D)*(1+x) := by grind
    have hb := Rat.le_of_mul_le_mul_right hh hxp
    grind

/-- Exact cap ratio: if x<=t and r>=1, the ratio is >=1 and its excess
    is bounded by twice the squared-deficit ratio excess plus root gap. -/
theorem cap_ratio (x t r k : Rat) (hx : 0 ≤ x) (_hxt : x ≤ t)
    (ht1 : t ≤ 1) (hr : 1 ≤ r)
    (heq : (1+x)*k = r*(1+t)) : 1 ≤ k ∧ k ≤ 1+2*(r-1)+(t-x) := by
  have ht : 0 ≤ t := by grind
  have hE : 0 ≤ r-1 := by grind
  have hD : 0 ≤ t-x := by grind
  have h := ratio_bound x t r k (r-1) (t-x) hx ht ht1 hE hD
    (by grind) (by grind) (by grind) (by grind) heq
  have hprod := Rat.mul_nonneg hE (show 0 ≤ 1+t by grind)
  have he := ratio_identity x t r k heq
  have hh : 0*(1+x) ≤ (k-1)*(1+x) := by grind
  have hb := Rat.le_of_mul_le_mul_right hh (show 0 < 1+x by grind)
  exact ⟨by grind, h.2⟩

/-- n<=2^(n-1), in successor form, controls the normalized all-negative
    event uniformly even for n=1. -/
theorem negative_event_factor (n : Nat) : n+1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

/-- If 0<=b<=a and 0<=d<=c, then b*d<=a*c. -/
theorem mul_mono_nonneg (a b c d : Rat) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hba : b ≤ a) (hdc : d ≤ c) : b*d ≤ a*c := by
  have ha : 0 ≤ a := by grind
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hba hd)
    (Rat.mul_le_mul_of_nonneg_left hdc ha)

/-- Positive-power monotonicity on [0,infinity). -/
theorem pow_mono_nonneg (a b : Rat) (hb : 0 ≤ b) (hba : b ≤ a)
    (n : Nat) : b^n ≤ a^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact mul_mono_nonneg _ _ _ _ (Rat.pow_nonneg hb) hb ih hba

/-- Finite geometric secant: the polynomial S_n(a,b) has
    (a-b)S_n(a,b)=a^n-b^n, positive coefficients. -/
def secant (a b : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => a^n + b*secant a b n

theorem secant_identity (a b : Rat) (n : Nat) :
    (a-b)*secant a b n = a^n-b^n := by
  induction n with
  | zero => simp [secant] <;> grind
  | succ n ih =>
    rw [secant, Rat.pow_succ, Rat.pow_succ]
    have he : b*((a-b)*secant a b n) = b*(a^n-b^n) := congrArg (b*·) ih
    grind

theorem secant_nonneg (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : Nat) :
    0 ≤ secant a b n := by
  induction n with
  | zero => simp [secant] <;> grind
  | succ n ih =>
    rw [secant]
    have h1 := Rat.pow_nonneg (n := n) ha
    have h2 := Rat.mul_nonneg hb ih
    grind

theorem secant_mono (a b c d : Rat) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hca : c ≤ a) (hdb : d ≤ b) (n : Nat) : secant c d n ≤ secant a b n := by
  induction n with
  | zero => simp [secant] <;> grind
  | succ n ih =>
    rw [secant, secant]
    have h1 := pow_mono_nonneg a c hc hca n
    have h2 := mul_mono_nonneg b d (secant a b n) (secant c d n)
      hd (secant_nonneg c d hc hd n) hdb ih
    grind

/-- The integrand monotonicity for the dimension-free rejection lower
    bound: u^n+(1-u)^n is increasing for 1/2<=u<=1. -/
theorem symmetric_power_mono (u v : Rat) (hu : 1/2 ≤ u)
    (huv : u ≤ v) (hv : v ≤ 1) (n : Nat) :
    u^n+(1-u)^n ≤ v^n+(1-v)^n := by
  have h1 : 0 ≤ 1-u := by grind
  have h2 : 0 ≤ 1-v := by grind
  have h3 : 1-u ≤ v := by grind
  have h4 : 1-v ≤ u := by grind
  have hm := secant_mono v u (1-u) (1-v) h1 h2 h3 h4 n
  have hdiff : 0 ≤ v-u := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left hm hdiff
  have hA := secant_identity v u n
  have hB := secant_identity (1-u) (1-v) n
  grind

/-- Exact strict comparison 2/(n+1)>1/n for n>1, stated after multiplying
    by positive denominators; the analytic argument checks those signs. -/
theorem impossible_inverse_target (n : Nat) (hn : 1 < n) : n+1 < 2*n := by omega

end Hyperplane27

#print axioms Hyperplane27.root_gap
#print axioms Hyperplane27.square_gap
#print axioms Hyperplane27.ratio_identity
#print axioms Hyperplane27.ratio_bound
#print axioms Hyperplane27.cap_ratio
#print axioms Hyperplane27.negative_event_factor
#print axioms Hyperplane27.mul_mono_nonneg
#print axioms Hyperplane27.pow_mono_nonneg
#print axioms Hyperplane27.secant_identity
#print axioms Hyperplane27.secant_nonneg
#print axioms Hyperplane27.secant_mono
#print axioms Hyperplane27.symmetric_power_mono
#print axioms Hyperplane27.impossible_inverse_target
