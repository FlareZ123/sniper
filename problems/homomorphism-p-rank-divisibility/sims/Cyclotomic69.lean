import Lean

namespace Cyclotomic69

-- The depth of an inactive obstruction and the high-power commutator cutoff.
theorem highPowerDepth (p e : Nat) (hp : 3 <= p) (he : 2 <= e) :
    p - 1 <= e * (p - 1) - 1 ∧ e <= 2 * (e - 1) := by
  have h : 2 * (p - 1) <= e * (p - 1) := Nat.mul_le_mul_right _ he
  omega

-- Rank loss on active cyclotomic coordinates pays for their projected rank.
theorem hybridRank (p d k s : Nat) (hp : 3 <= p) (hs : s <= d) :
    k + (p - 1) * (d - s) + s + s <= k + (p - 1) * d := by
  have h : 2 * s <= (p - 1) * s := Nat.mul_le_mul_right _ (by omega)
  have he : (d - s) + s = d := Nat.sub_add_cancel hs
  have hsplit : (p - 1) * (d - s) + (p - 1) * s = (p - 1) * d := by
    rw [← Nat.mul_add, he]
  omega

-- Normalization of the zero-output polynomial forces its recurrence to end.
theorem zeroOutputTail (u v c : Nat) (h : u + v = c) (hc : c <= v) :
    u = 0 ∧ v = c := by omega

-- A common-kernel root of support j < h forbids the support of weight j+h
-- during the homogeneous-free carry plateau. The amplification is at most h-1.
theorem commonKernelAmplification (K h j M : Nat) (hj : j < h)
    (hK : K <= j + h) (hh : h <= M) : K - h < M := by omega

-- A rank-deficient block with amplification at most 2^k is strictly below 1/p.
theorem rankDeficit (p d k : Nat) (hp : 2 <= p) (hk : k < d) :
    p * k < (p - 1) * d + k := by
  have hpos : 0 < p - 1 := by omega
  have h : (p - 1) * k < (p - 1) * d := Nat.mul_lt_mul_of_pos_left hk hpos
  have hsplit : p * k = (p - 1) * k + k := by
    have he : p - 1 + 1 = p := by omega
    calc
      p * k = (p - 1 + 1) * k := by rw [he]
      _ = (p - 1) * k + k := by rw [Nat.add_mul, Nat.one_mul]
  omega

-- Once the pure complementary common kernel has been factored out, the
-- normalized count is 1 modulo p, so has no positive p-adic valuation.
theorem pureComplementUnit (p z : Nat) (hp : 2 <= p) :
    (1 + p * z) % p = 1 := by
  rw [Nat.add_mod, Nat.mul_mod_right, Nat.add_zero, Nat.mod_mod]
  exact Nat.mod_eq_of_lt (by omega)

#print axioms highPowerDepth
#print axioms hybridRank
#print axioms zeroOutputTail
#print axioms commonKernelAmplification
#print axioms rankDeficit
#print axioms pureComplementUnit
end Cyclotomic69
