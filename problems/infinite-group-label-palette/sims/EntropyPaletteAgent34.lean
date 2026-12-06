import Std

namespace Agent34EntropyPalette

set_option maxRecDepth 10000
set_option maxHeartbeats 500000

-- Rational inequalities in the unimodal-residue estimate, with denominators cleared.
theorem residueThree : (32+3)*96 = 35*3*32 := by decide
theorem residueFive : (32+5)*160 = 37*5*32 := by decide
theorem modeBound : 32^2 <= 6*256 := by decide
theorem oddDecayComparison : 35*40 <= 37*48 := by decide

-- 12 k (37/40)^k <= 1 for k>=256, without numerical floating point.
theorem decayStep (k : Nat) (hk : 256 <= k)
    (ih : 12*k*37^k <= 40^k) : 12*(k+1)*37^(k+1) <= 40^(k+1) := by
  have h : (k+1)*37 <= k*40 := by omega
  calc
    12*(k+1)*37^(k+1) = 12*((k+1)*37)*37^k := by
      rw [Nat.pow_succ 37 k]
      ac_rfl
    _ <= 12*(k*40)*37^k := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 12 h)
    _ = (12*k*37^k)*40 := by ac_rfl
    _ <= 40^k*40 := Nat.mul_le_mul_right 40 ih
    _ = 40^(k+1) := (Nat.pow_succ 40 k).symm

theorem decay (n : Nat) : 12*(256+n)*37^(256+n) <= 40^(256+n) := by
  induction n with
  | zero => decide
  | succ n ih => exact decayStep (256+n) (by omega) ih

-- Fixed erasure-set size s0+1 <= 69 q ell under the chosen logarithmic parameters.
theorem erasureSize (q ell k L : Nat) (hq : 1 <= q) (he : 8 <= ell)
    (hk : k <= 2*q) (hl : L <= ell+1) : k*(256+L)+1 <= 69*q*ell := by
  have hLam : 256+L <= 34*ell := by omega
  have hqe : 1 <= q*ell := Nat.mul_pos hq (by omega)
  calc
    k*(256+L)+1 <= (2*q)*(34*ell)+1 := Nat.add_le_add_right (Nat.mul_le_mul hk hLam) 1
    _ = 68*(q*ell)+1 := by rw [show 68=2*34 by decide]; ac_rfl
    _ <= 69*(q*ell) := by omega
    _ = 69*q*ell := by ac_rfl

theorem compressionSlack : 6*2*69*5 < 2^20 := by decide

theorem highExclusive (degree marked s0 : Nat) (hd : 2*s0+2 <= degree)
    (hm : 2*marked <= degree+1) : s0+1 <= degree-marked := by omega

#print axioms residueThree
#print axioms residueFive
#print axioms modeBound
#print axioms oddDecayComparison
#print axioms decay
#print axioms erasureSize
#print axioms compressionSlack
#print axioms highExclusive
end Agent34EntropyPalette
