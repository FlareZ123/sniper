import Std

namespace CanonicalRadius103

def cum (h : Nat → Nat) : Nat → Nat
  | 0 => h 0
  | n+1 => cum h n + h (n+1)

def stock (h : Nat → Nat) : Nat → Nat
  | 0 => h 0
  | n+1 => 2 * stock h n + h (n+1)

theorem cum_lower (h : Nat → Nat) (N : Nat)
    (H : ∀ i, i < N → 2 * cum h i ≤ h (i+1)) :
    ∀ n, n ≤ N → 3^n * h 0 ≤ cum h n := by
  intro n
  induction n with
  | zero => simp [cum]
  | succ n ih =>
    intro hn
    have hb := ih (by omega)
    have ht := H n (by omega)
    rw [cum, Nat.pow_succ, Nat.mul_comm (3^n) 3, Nat.mul_assoc]
    omega

theorem stock_lower (h : Nat → Nat) (N : Nat)
    (H : ∀ i, i < N → 2 * cum h i ≤ h (i+1)) :
    ∀ n, n ≤ N → 2 * 3^n * h 0 ≤ stock h n + 2^n * h 0 := by
  intro n
  induction n with
  | zero => simp [stock]; omega
  | succ n ih =>
    intro hn
    have hb := ih (by omega)
    rw [Nat.mul_assoc] at hb
    have hc := cum_lower h N H n (by omega)
    have ht := H n (by omega)
    rw [stock, Nat.pow_succ, Nat.pow_succ]
    rw [Nat.mul_comm (3^n) 3, Nat.mul_assoc, Nat.mul_assoc,
        Nat.mul_comm (2^n) 2, Nat.mul_assoc]
    omega

-- Twice the rank-three first-bad stock cap T(S)-1.
def cap2 (s : Nat) : Nat := s*s + 5*s + 6

theorem cap_double (s : Nat) : cap2 (s+1) ≤ 2 * cap2 s := by
  simp [cap2, Nat.add_mul, Nat.mul_add]
  omega

theorem lower_tail_cap (s : Nat) : 2 * (2*s+2) ≤ cap2 s := by
  simp [cap2]
  omega

theorem stock_propagate (s a : Nat) (H : cap2 s < a) :
    ∀ k, cap2 (s+k) < 2^k * a := by
  intro k
  induction k with
  | zero => simpa using H
  | succ k ih =>
    have hc := cap_double (s+k)
    rw [Nat.pow_succ, Nat.mul_comm (2^k) 2, Nat.mul_assoc]
    rw [show s + (k+1) = s+k+1 by omega]
    omega

theorem threshold_excludes (h : Nat → Nat) (N s : Nat)
    (H : ∀ i, i < N → 2 * cum h i ≤ h (i+1))
    (T : cap2 s + 2 * 2^N * h 0 < 4 * 3^N * h 0) :
    ∀ k, cap2 (s+k) < 2^k * (2 * stock h N) := by
  have hs := stock_lower h N H N (Nat.le_refl _)
  rw [Nat.mul_assoc] at hs
  rw [Nat.mul_assoc, Nat.mul_assoc] at T
  apply stock_propagate
  omega

-- e=5, L=5: S0=10, N=4. e=20, L=15: S0=30, N=9.
example : cap2 10 + 2 * 2^4 * 1 < 4 * 3^4 * 1 := by decide
example : cap2 30 + 2 * 2^9 * 1 < 4 * 3^9 * 1 := by decide

#print axioms cum_lower
#print axioms stock_lower
#print axioms cap_double
#print axioms lower_tail_cap
#print axioms stock_propagate
#print axioms threshold_excludes

-- The overlap of two long rays would require incompatible exterior sums.
theorem no_long_overlap (l r L R g k : Nat)
    (hc : L + R ≤ 3) (hl : l ≤ 3) (hr : r ≤ 3)
    (hg : 4 ≤ g) (hk : 4 ≤ k) :
    ¬ (g < R + l ∧ k < r + L) := by omega

theorem no_three_overlap_small_marker (l r L R : Nat)
    (hc : L + R ≤ 1) (hl : l ≤ 3) (hr : r ≤ 3) :
    ¬ (3 < R + l ∧ 3 < r + L) := by omega

-- Exact first-next stock after the two guaranteed long-ray series are removed.
theorem next_stock (c h moment residual q deriv : Int)
    (hd : deriv = 8*h + 2*moment - residual)
    (hq : q = -deriv + c*h + moment) :
    q + 6*h = (c-2)*h - moment + residual := by
  rw [Int.sub_mul]
  omega

theorem all_b_sign (c residual v : Int)
    (hc : 1 ≤ c ∧ c ≤ 3) (hr : 0 ≤ residual) (hv : 0 ≤ v)
    (h1 : c = 1 → 1 ≤ residual ∧ (residual = 1 → 1 ≤ v))
    (h2 : c = 2 → 1 ≤ residual) :
    0 ≤ c-2+residual ∧ 0 ≤ c-3+residual+v := by omega

theorem balanced_rank_one_sign (h moment residual v rescue : Int)
    (hh : 1 ≤ h) (hm : 0 ≤ moment ∧ moment ≤ h)
    (he : 0 ≤ rescue ∧ rescue ≤ 1)
    (hr : 2*h-rescue ≤ residual) (hv : rescue ≤ v) :
    0 ≤ -moment+residual ∧ 0 ≤ -h-moment+residual+v := by omega

theorem lower_first_bad (hs hp v stock u1 u2 tail : Int)
    (bad : hs-hp+v ≤ -1) (rec : u2 = hs-3*hp+v)
    (kraft : 0 ≤ hs-stock+tail) (future : tail ≤ u2+2*u1+4) :
    stock+hp+v ≤ 2*u1+2 := by omega

#print axioms no_long_overlap
#print axioms no_three_overlap_small_marker
#print axioms next_stock
#print axioms all_b_sign
#print axioms balanced_rank_one_sign
#print axioms lower_first_bad

end CanonicalRadius103
