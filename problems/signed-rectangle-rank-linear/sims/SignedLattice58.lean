import Std
namespace SignedLattice58
def tail : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | k+1, r+1 => tail k (r+1) + tail k r
theorem tail_le (k r : Nat) : tail k r ≤ 2^k := by
  induction k generalizing r with
  | zero => simp [tail]
  | succ k ih =>
    cases r with
    | zero => simp [tail]; exact Nat.one_le_two_pow
    | succ r =>
      simp only [tail, Nat.pow_succ]
      have h1 := ih (r+1)
      have h2 := ih r
      omega
theorem tail_strict (k r : Nat) (h : r < k) : tail k r < 2^k := by
  induction k generalizing r with
  | zero => omega
  | succ k ih =>
    cases r with
    | zero =>
      simp only [tail, Nat.pow_succ]
      have hp : 0 < 2^k := Nat.pow_pos (by decide)
      omega
    | succ r =>
      simp only [tail, Nat.pow_succ]
      have h1 := tail_le k (r+1)
      have h2 := ih r (by omega)
      omega
theorem weighted_tail (k r : Nat) : tail k r * 2^k ≤ 2^r * 3^k := by
  induction k generalizing r with
  | zero =>
    simp [tail]
    exact Nat.one_le_two_pow
  | succ k ih =>
    cases r with
    | zero =>
      simp [tail]
      exact Nat.pow_le_pow_left (by decide) _
    | succ r =>
      simp only [tail, Nat.pow_succ, Nat.add_mul, Nat.mul_assoc]
      have h1 := ih (r+1)
      have h2 := ih r
      simp only [Nat.pow_succ] at h1
      have h1' : tail k (r+1) * 2^k ≤ 2^r * 3^k * 2 := by
        simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h1
      have h : (tail k (r+1) * 2^k + tail k r * 2^k) * 2 ≤
          (2^r * 3^k * 2 + 2^r * 3^k) * 2 := by omega
      have heq : 2^r * (3^k * 3) * 2 = (2^r * 3^k * 2 + 2^r * 3^k) * 2 := by
        rw [show 3 = 2+1 by decide, Nat.mul_add, Nat.mul_one, Nat.mul_add]
        simp [Nat.mul_assoc]
      rw [← heq] at h
      simpa [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
theorem unimodular (k r : Nat) (h : 2^k ≤ tail k r) : k ≤ r := by
  by_cases hn : k ≤ r
  · exact hn
  · have hs := tail_strict k r (by omega)
    omega
theorem exponential_bound (k r D : Nat) (h : 2^k ≤ D * tail k r) :
    4^k ≤ D * 2^r * 3^k := by
  have h1 := Nat.mul_le_mul_right (2^k) h
  have h2 := Nat.mul_le_mul_left D (weighted_tail k r)
  rw [← Nat.mul_pow] at h1
  exact Nat.le_trans h1 (by simpa [Nat.mul_assoc] using h2)
theorem linear_bound (k r D d : Nat) (h : 2^k ≤ D * tail k r) (hd : D ≤ 2^d) :
    k ≤ 3 * (r+d) := by
  have he := exponential_bound k r D h
  have he' : 4^k ≤ 2^(r+d) * 3^k := by
    rw [Nat.pow_add]
    exact Nat.le_trans he (by
      have h0 := Nat.mul_le_mul_right (2^r * 3^k) hd
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h0)
  by_cases hn : k ≤ 3 * (r+d)
  · exact hn
  · exfalso
    have hkl : 3*(r+d) + 1 ≤ k := by omega
    let n := r+d
    let l := k - 3*n
    have hl : 0 < l := by dsimp [l,n]; omega
    have hk : k = 3*n+l := by dsimp [l,n]; omega
    have hn0 : 2^n * 3^(3*n) ≤ 4^(3*n) := by
      rw [Nat.pow_mul, Nat.pow_mul, ← Nat.mul_pow]
      exact Nat.pow_le_pow_left (by decide) _
    have pow_strict (z : Nat) (hz : 0 < z) : 3^z < 4^z := by
      cases z with
      | zero => omega
      | succ z =>
        rw [Nat.pow_succ, Nat.pow_succ]
        have hh := Nat.pow_le_pow_left (show 3 ≤ 4 by decide) z
        have hp : 0 < 4^z := Nat.pow_pos (by decide)
        omega
    have hl0 := pow_strict l hl
    have hp : 0 < 4^(3*n) := Nat.pow_pos (by decide)
    have hb : (2^n * 3^(3*n))*3^l < 4^(3*n)*4^l :=
      Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ hn0) (Nat.mul_lt_mul_of_pos_left hl0 hp)
    have hb' : 2^n * 3^k < 4^k := by
      calc
        2^n * 3^k = (2^n * 3^(3*n))*3^l := by
          rw [show 3^k = 3^(3*n)*3^l by rw [hk, Nat.pow_add]]
          simp [Nat.mul_assoc]
        _ < 4^(3*n)*4^l := hb
        _ = 4^k := by rw [← Nat.pow_add, ← hk]
    exact (Nat.not_lt_of_ge he') hb'
#print axioms tail_le
#print axioms tail_strict
#print axioms weighted_tail
#print axioms unimodular
#print axioms exponential_bound
#print axioms linear_bound
end SignedLattice58
