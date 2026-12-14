import Std

namespace UniformShortEven35

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000
set_option exponentiation.threshold 1000
-- The only possible event when the common displacement reaches the maximal
-- endpoint from the highest still-inherited singleton.
theorem forced_exterior_event (s j b endpoint w : Nat)
    (blocker : s ≤ j) (maximal : endpoint ≤ b)
    (actual : endpoint = j + w) (test : b = s + w) :
    j = s ∧ endpoint = b := by omega

-- The terminal split and the forced-prefix removal leave this effective
-- exterior/inherited difference.  Integers keep the odd-p case exact.
theorem residual_balance (t r v e h d eps eta delta m L V O : Int)
    (hM : t+r = h+d) (hE : e+r-v = 2*d+eps)
    (hL : L = e-eta-delta-m) (hV : V=v-m) (hO : O=t+V) :
    L-V = 2*d-r-(eta+delta-eps) ∧
    O-h = d-r+V ∧ O-L = h-d+(eta+delta-eps) ∧
    r+L+V = 2*d+2*V-(eta+delta-eps) := by omega

theorem mask_exponent_small_r (d r V L q : Int)
    (hr : 0 ≤ r) (hq : q ≤ 2) (h : L-V=2*d-r-q) :
    2*(d-r+V) ≤ L+V+2 := by omega

theorem paired_exponent_large_r (d r V L q : Int)
    (hr : d ≤ r) (hV : 0 ≤ V) (hq : q ≤ 2)
    (h : L-V=2*d-r-q) :
    2*(2*d-r+V+max 0 (r-d-V)) ≤ r+L+V+2 := by omega

-- Either the descending positive chains or the adjacent-pair orbit saves
-- one bit per unit of max(B-K,R), without independent-product assumptions.
theorem dense_orbit_chain (B K R r : Nat) (hK : K ≤ 2*R+2*r) :
    B ≤ 3*max (B-K) R + 2*r := by omega

-- h >= 18B meets the preceding linear criterion for every B >= 280.
theorem step17 (b : Nat) (hb : 64 ≤ b) : 16*(b+1)^2 ≤ 17*b^2 := by
  have h : 64*(b+1) ≤ 65*b := by omega
  have hh := Nat.mul_le_mul h h
  have h4 : 4096*(b+1)^2 ≤ 4225*b^2 := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  omega

theorem advance (b k : Nat) (hb : 64 ≤ b)
    (ih : b^2*16^b ≤ 17^k) : (b+1)^2*16^(b+1) ≤ 17^(k+1) := by
  have hh := Nat.mul_le_mul_right (16^b) (step17 b hb)
  rw [Nat.pow_succ 16 b, Nat.pow_succ 17 k]
  calc
    (b+1)^2*(16^b*16) = (16*(b+1)^2)*16^b := by ac_rfl
    _ ≤ (17*b^2)*16^b := hh
    _ = (b^2*16^b)*17 := by ac_rfl
    _ ≤ 17^k*17 := Nat.mul_le_mul_right 17 ih

theorem base280 : (280:Nat)^2 * 16^280 ≤ 17^278 := by decide

theorem all_dense_base (n : Nat) : (280+n)^2 * 16^(280+n) ≤ 17^(278+n) := by
  induction n with
  | zero => exact base280
  | succ n ih => exact advance (280+n) (278+n) (by omega) ih

-- Exact rational comparisons used in the real-variable proof.
theorem large_carry_constants : 18*49 > 80*11 ∧ 24*7 > 15*11 := by decide

theorem h28_base : 2^14 ≥ 54*(10*29)+720 := by decide

#print axioms forced_exterior_event
#print axioms residual_balance
#print axioms mask_exponent_small_r
#print axioms paired_exponent_large_r
#print axioms dense_orbit_chain
#print axioms all_dense_base
#print axioms large_carry_constants
#print axioms h28_base

end UniformShortEven35
