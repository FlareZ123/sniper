import Std
namespace Signed39
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem tail_step (n : Nat) (hn : 200 ≤ n) : 771*(n+1)^5 < 1000*n^5 := by
  have h : 200*(n+1) ≤ 201*n := by omega
  have hp := Nat.pow_le_pow_left h 5
  rw [Nat.mul_pow, Nat.mul_pow] at hp
  have h1 := Nat.mul_le_mul_left 771 hp
  have h2 : 771*201^5 < 1000*200^5 := by decide
  have h3 := Nat.mul_lt_mul_of_pos_right h2 (Nat.pow_pos (by omega : 0 < n) (n:=5))
  apply Nat.lt_of_mul_lt_mul_left (a:=200^5)
  calc
    200^5*(771*(n+1)^5) = 771*(200^5*(n+1)^5) := by ac_rfl
    _ ≤ 771*(201^5*n^5) := h1
    _ = (771*201^5)*n^5 := by ac_rfl
    _ < (1000*200^5)*n^5 := h3
    _ = 200^5*(1000*n^5) := by ac_rfl

theorem geom_step (C a b n : Nat) (hC : 0 < C) (ha : 0 < a) (hb : 0 < b)
    (h : C*n^5*a^n < b^n) (hs : a*(n+1)^5 < b*n^5) :
    C*(n+1)^5*a^(n+1) < b^(n+1) := by
  have hA := Nat.mul_lt_mul_of_pos_left hs (Nat.mul_pos hC (Nat.pow_pos (n:=n) ha))
  have hB := Nat.mul_lt_mul_of_pos_left h hb
  rw [Nat.pow_succ a n, Nat.pow_succ b n]
  calc
    C*(n+1)^5*(a^n*a) = (C*a^n)*(a*(n+1)^5) := by ac_rfl
    _ < (C*a^n)*(b*n^5) := hA
    _ = b*(C*n^5*a^n) := by ac_rfl
    _ < b*b^n := hB
    _ = b^n*b := Nat.mul_comm _ _

theorem tail_bound (n : Nat) (hn : 200 ≤ n) : 2^36*n^5*771^n < 1000^n := by
  have aux : ∀ k : Nat, 2^36*(200+k)^5*771^(200+k) < 1000^(200+k) := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      exact geom_step (2^36) 771 1000 (200+k) (by decide) (by decide) (by decide) ih (tail_step _ (by omega))
  have he : n = 200 + (n-200) := by omega
  conv => lhs; rw [he]
  conv => rhs; rw [he]
  exact aux (n-200)

theorem moment_constants : 800*4096*16*2 < 2^27 ∧ 800*4096*16*12 < 2^30 := by decide
#print axioms tail_bound
#print axioms moment_constants
end Signed39
