import Std

namespace Rank2ShortMarker76

/-- Integer-scaled partial Kraft sum for d_s = h_s - 3 h_(s-1). -/
def scaledSum (h : Nat → Int) : Nat → Int
  | 0 => h 0
  | n+1 => 2 * scaledSum h n + h (n+1) - 3 * h n

def stock (h : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => 2 * stock h n + h n

theorem telescoping (h : Nat → Int) (n : Nat) :
    scaledSum h n = h n - stock h n := by
  induction n with
  | zero => simp [scaledSum, stock]
  | succ n ih => simp only [scaledSum, stock, ih]; omega

theorem stock_nonneg (h : Nat → Int) (n : Nat)
    (hn : ∀ i < n, 0 ≤ h i) : 0 ≤ stock h n := by
  induction n with
  | zero => simp [stock]
  | succ n ih =>
    have hp := ih (fun i hi => hn i (by omega))
    have hx := hn n (by omega)
    simp only [stock]
    omega

theorem stock_seed (h : Nat → Int) (n e : Nat)
    (he : e < n) (hn : ∀ i < n, 0 ≤ h i) :
    2^(n-e-1) * h e ≤ stock h n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hcase : e = n
    · subst e
      have hp := stock_nonneg h n (fun i hi => hn i (by omega))
      have heq : n+1-n-1 = 0 := by omega
      rw [heq]
      simp [stock]
      omega
    · have hlt : e < n := by omega
      have hp := ih hlt (fun i hi => hn i (by omega))
      have hx := hn n (by omega)
      have hpow : n+1-e-1 = (n-e-1)+1 := by omega
      rw [hpow, Int.pow_succ, Int.mul_comm (2^(n-e-1)) 2, Int.mul_assoc]
      simp only [stock]
      omega

/-- First negative in an auxiliary rank-one slice is impossible: the
strict upper bound on the future scaled sum is encoded as scaledSum+1 > 0. -/
theorem rankOne_no_first_bad (h : Nat → Int) (n : Nat)
    (hn : ∀ i < n, 0 ≤ h i) (hK : 0 < scaledSum h n + 1) : 0 ≤ h n := by
  rw [telescoping] at hK
  have hs := stock_nonneg h n hn
  omega

/-- For rank two, a negative first top-tail coefficient forces a strict
stock deficit. The analytic tail bound is R = m - q_n. -/
theorem rankTwo_first_bad_window (h : Nat → Int) (n e : Nat) (R : Int)
    (he : e < n) (hseed : 1 ≤ h e) (hn : ∀ i < n, 0 ≤ h i)
    (hbad : h n < 0) (hK : 0 < scaledSum h n + R) :
    1 + (2 : Int)^(n-e-1) < R := by
  rw [telescoping] at hK
  have hs := stock_seed h n e he hn
  have hpow : (0 : Int) ≤ 2^(n-e-1) := Int.pow_nonneg (by decide)
  have hm := Int.mul_le_mul_of_nonneg_left hseed hpow
  simp only [Int.mul_one] at hm
  omega

theorem marker_le_three (h : Nat → Int) (n e : Nat) (m q : Int)
    (he : e < n) (hseed : 1 ≤ h e) (hn : ∀ i < n, 0 ≤ h i)
    (hm : m ≤ 3) (hq : 1 ≤ q) (hK : 0 < scaledSum h n + (m-q)) :
    0 ≤ h n := by
  by_cases hb : h n < 0
  · have hw := rankTwo_first_bad_window h n e (m-q) he hseed hn hb hK
    have hp : (0 : Int) < 2^(n-e-1) := Int.pow_pos (by decide)
    omega
  · omega

/-- Low-tail identity at positive degree, and virtual inventory bound for
short pure-b markers. Count hypotheses are literal short-word restrictions. -/
theorem lower_tail (prev u y h : Int) (hr : h = 3*prev+u-y)
    (hp : 0 ≤ prev) (hu : 0 ≤ u) : 0 ≤ h-prev+y := by omega

theorem short_marker_inventory (m s q x0 x1 : Nat)
    (hm : 1 ≤ m ∧ m ≤ 3) (hq : q ≤ m)
    (hzero : s = 0 → q ≤ x0) (hone : s = 1 → q ≤ x0+x1)
    (hx : x0 ≤ 1) (hxy : x0+x1 ≤ 2) : q ≤ min m (s+1) := by
  apply Nat.le_min.mpr
  refine ⟨hq, ?_⟩
  by_cases hs : s = 0
  · have := hzero hs; omega
  by_cases ht : s = 1
  · have := hone ht; omega
  omega

#print axioms telescoping
#print axioms stock_nonneg
#print axioms stock_seed
#print axioms rankOne_no_first_bad
#print axioms rankTwo_first_bad_window
#print axioms marker_le_three
#print axioms lower_tail
#print axioms short_marker_inventory

end Rank2ShortMarker76
