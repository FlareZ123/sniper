import Std

namespace UnitRuns56

-- Capping all lengths cannot increase the maximum quadratic share:
-- this is the componentwise cross-multiplied ratio inequality.
theorem cap_ratio (a A c : Nat) (h : a ≤ A) :
    a * min A c ≤ min a c * A := by
  by_cases hc : A ≤ c
  · rw [Nat.min_eq_left hc, Nat.min_eq_left (Nat.le_trans h hc)]
    exact Nat.le_refl _
  · have hc' : c ≤ A := by omega
    rw [Nat.min_eq_right hc']
    by_cases ha : a ≤ c
    · rw [Nat.min_eq_left ha]
      exact Nat.mul_le_mul_left a hc'
    · have ha' : c ≤ a := by omega
      rw [Nat.min_eq_right ha', Nat.mul_comm c A]
      exact Nat.mul_le_mul_right c h

-- Same-saddle second differences: exponential tilting does not change LC.
theorem same_saddle (im i0 ip : Int) :
    i0*i0-im*ip = -i0*(ip+im-2*i0)-(ip-i0)*(im-i0) := by
  grind

theorem lc_after_tilt (im i0 ip t : Int) :
    (t*i0)*(t*i0)-im*(t*t*ip) = t*t*(i0*i0-im*ip) := by
  grind

-- The exact derivative in the unit-run decomposition is
-- G_n-G_(n-a-1)+Q_n-Q_(n-1). The high-tail sign follows from
-- coefficient support, without any log-concavity assumption.
theorem dominant_tail (g q : Nat → Int) (a R n : Nat)
    (hg : ∀ i, 0 ≤ g i) (hs : ∀ i, R < i → g i = 0)
    (hq : ∀ i, R ≤ i+1 → q i = 0) (hn : R < n) (ha : a < n) :
    g n - g (n-a-1) + q n - q (n-1) ≤ 0 := by
  rw [hs n hn, hq n (by omega), hq (n-1) (by omega)]
  have h := hg (n-a-1)
  omega

theorem dominant_boundary (g q : Nat → Int) (a R : Nat)
    (ha : a+1 = R) (h0 : g 0 = 0) (htop : g R = 1)
    (hq : ∀ i, R ≤ i+1 → q i = 0) :
    g R - g (R-a-1) + q R - q (R-1) = 1 := by
  have hz : R-a-1 = 0 := by omega
  rw [hz, h0, htop, hq R (by omega), hq (R-1) (by omega)]
  omega

#print axioms cap_ratio
#print axioms same_saddle
#print axioms lc_after_tilt
#print axioms dominant_tail
#print axioms dominant_boundary
end UnitRuns56
