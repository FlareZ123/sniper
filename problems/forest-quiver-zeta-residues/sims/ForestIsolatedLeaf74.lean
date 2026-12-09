import Std

namespace ForestIsolatedLeaf74

-- Exact scalar part of the arithmetic isolation lemma. No analytic or
-- graph-theoretic result is claimed as formalized by these statements.
theorem lowerRatio (B M K c e : Nat) (hc : 0 < c)
    (hK : B * M < K) (hE : e * M = c * K) : c * B < e := by
  have h := Nat.mul_lt_mul_of_pos_left hK hc
  rw [← Nat.mul_assoc, ← hE] at h
  exact Nat.lt_of_mul_lt_mul_right h

theorem upperRatio (B M K c e : Nat) (hc : 0 < c)
    (hK : K < (B+1) * M) (hE : e * M = c * K) : e < c * (B+1) := by
  have h := Nat.mul_lt_mul_of_pos_left hK hc
  rw [← Nat.mul_assoc, ← hE] at h
  exact Nat.lt_of_mul_lt_mul_right h

theorem largeOrder (B c e : Nat) (hc : 2 ≤ c) (h : c * B < e) :
    2 * B < e := by
  have h' := Nat.mul_le_mul_right B hc
  omega

theorem smallException (B c : Nat) (hB : 1 ≤ B) (hc : 2 ≤ c)
    (lo : c * B < 6) (hi : 6 < c * (B+1)) : B=1 ∧ (c=4 ∨ c=5) := by
  have h' := Nat.mul_le_mul_right B hc
  have h'' := Nat.mul_le_mul_left c hB
  have hB' : B=1 ∨ B=2 := by omega
  rcases hB' with h | h
  · subst B
    simp at lo hi
    omega
  · subst B
    omega

theorem vBelowPrime (B f v e P : Nat) (hB : 1 ≤ B) (hf : 1 ≤ f)
    (ho : f*v*B < e) (hp : e < P) : v < P ∧ f*v < P := by
  have h1 := Nat.mul_le_mul_right v hf
  have h2 := Nat.mul_le_mul_left (f*v) hB
  simp at h1 h2
  omega

theorem fBelowPrime (B f v e P : Nat) (hB : 1 ≤ B) (hv : 1 ≤ v)
    (ho : f*v*B < e) (hp : e < P) : f < P := by
  have h1 := Nat.mul_le_mul_left f hv
  have h2 := Nat.mul_le_mul_left (f*v) hB
  simp at h1 h2
  omega

theorem massDivides (H M B W : Nat) (hm : H ∣ M) (hk : H ∣ B*M+W) : H ∣ W := by
  have hbm : H ∣ B*M := Nat.dvd_trans hm (Nat.dvd_mul_left M B)
  exact (Nat.dvd_add_iff_right hbm).mpr hk

theorem smallMassImpossible (P H W B : Nat) (hw : 0 < W)
    (hp : 2*B+1 < P) (hP : P ∣ H) (hH : H ∣ W) : 2*B+1 < W := by
  have hpw := Nat.le_of_dvd hw (Nat.dvd_trans hP hH)
  omega

theorem fullFactorBound (n s B M K : Nat) (hn : 2 ≤ n) (hs : 3 ≤ s)
    (hB : B=(n-1)*(s-1)-1) (hK : B*M < K) : n*M < 2*K := by
  have h : 2 ≤ s-1 := by omega
  have h' := Nat.mul_le_mul_left (n-1) h
  have hnB : n ≤ 2*B := by omega
  have hnm := Nat.mul_le_mul_right M hnB
  have hkm := Nat.mul_lt_mul_of_pos_left hK (show 0<2 by decide)
  rw [← Nat.mul_assoc] at hkm
  omega

#print axioms lowerRatio
#print axioms upperRatio
#print axioms largeOrder
#print axioms smallException
#print axioms vBelowPrime
#print axioms fBelowPrime
#print axioms massDivides
#print axioms smallMassImpossible
#print axioms fullFactorBound
end ForestIsolatedLeaf74
