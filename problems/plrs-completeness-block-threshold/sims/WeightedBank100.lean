import Std
namespace WeightedBank100

def sumI (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumI f n + f n

theorem sumI_mono (f g : Nat → Int) (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : sumI f n ≤ sumI g n := by
  induction n with
  | zero => simp [sumI]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp only [sumI]
    omega

theorem sumI_add (f g : Nat → Int) (n : Nat) :
    sumI (fun i => f i + g i) n = sumI f n + sumI g n := by
  induction n with
  | zero => simp [sumI]
  | succ n ih => simp only [sumI, ih]; omega

theorem sumI_sub (f g : Nat → Int) (n : Nat) :
    sumI (fun i => f i - g i) n = sumI f n - sumI g n := by
  induction n with
  | zero => simp [sumI]
  | succ n ih => simp only [sumI, ih]; omega

theorem sumI_mul_right (f : Nat → Int) (a : Int) (n : Nat) :
    sumI (fun i => f i * a) n = sumI f n * a := by
  induction n with
  | zero => simp [sumI]
  | succ n ih => simp only [sumI, ih, Int.add_mul]

theorem bank_fall (P b : Nat → Int) (k n : Nat)
    (hstep : ∀ j, P (j+1) = P j + b (j+1) - 1)
    (hpass : ∀ j, k < j → j ≤ k+n → 0 ≤ b j) :
    ∀ d, d ≤ n → P k - (d:Int) ≤ P (k+d) := by
  intro d
  induction d with
  | zero => simp
  | succ d ih =>
    intro hd
    have hp := ih (by omega)
    have hb := hpass (k+d+1) (by omega) (by omega)
    have hs := hstep (k+d)
    simp only [Nat.add_succ, Int.natCast_succ]
    rw [show (k+d).succ = k+d+1 by omega]
    omega

-- All weights are the non-lag-one coefficients, indexed by their
-- nonnegative distance from the terminal lag.  A = s+L in a literal PLRS.
theorem weighted_buffer (c : Nat → Int) (P : Nat → Int)
    (k n : Nat) (A s ell base gap : Int)
    (hc : ∀ d, d < n → 0 ≤ c d)
    (hfall : ∀ d, d < n → P k - (d:Int) ≤ P (k+d))
    (hA : A = sumI c n) (hs : s ≤ A) (hell : 0 ≤ ell)
    (hbase : 0 ≤ base)
    (hgap : gap = base + sumI (fun d => c d * P (k+d)) n)
    (hnoheal : gap < ell*s) :
    (P k - ell)*A < sumI (fun d => c d * (d:Int)) n := by
  have h1 : sumI (fun d => c d * (P k - (d:Int))) n ≤
      sumI (fun d => c d * P (k+d)) n := by
    apply sumI_mono
    intro d hd
    exact Int.mul_le_mul_of_nonneg_left (hfall d hd) (hc d hd)
  simp only [Int.mul_sub, sumI_sub, sumI_mul_right, ← hA] at h1
  have h2 := Int.mul_le_mul_of_nonneg_left hs hell
  have h3 : (P k - ell)*A = A*P k - ell*A := by
    rw [Int.sub_mul, Int.mul_comm (P k) A]
  omega

theorem two_pow_linear (u : Nat) : 1 + (u:Int) ≤ (2:Int)^u := by
  induction u with
  | zero => decide
  | succ u ih =>
    rw [Int.pow_succ, Int.natCast_succ]
    have hu : 0 ≤ (u:Int) := by omega
    omega

-- Exact integer supporting-line inequality for the exponential, avoiding reals.
theorem dyadic_tangent (d t : Nat) :
    (2:Int)^(t+1) + ((d:Int)-(t:Int))*(2:Int)^t ≤ (2:Int)^(d+1) := by
  by_cases h : t ≤ d
  · obtain ⟨u, hu⟩ := Nat.le.dest h
    subst d
    rw [Int.natCast_add, Int.pow_succ, show t+u+1 = t+(u+1) by omega, Int.pow_add]
    have ht : 0 ≤ (2:Int)^t := Int.pow_nonneg (by decide)
    have hlin := two_pow_linear u
    have hp : (2:Int)+(u:Int) ≤ (2:Int)^(u+1) := by
      rw [Int.pow_succ]
      have hn : 0 ≤ (u:Int) := by omega
      omega
    have hh := Int.mul_le_mul_of_nonneg_left hp ht
    have hcast : (t:Int)+(u:Int)-(t:Int) = (u:Int) := by omega
    rw [hcast]
    rw [Int.mul_add, Int.mul_comm ((2:Int)^t) (u:Int)] at hh
    have he : (2:Int)^t * 2 + (u:Int) * (2:Int)^t = (u:Int)*(2:Int)^t + (2:Int)^t*2 := by omega
    exact hh
  · by_cases he : d+1 = t
    · subst t
      rw [Int.pow_succ (2:Int) (d+1), Int.natCast_add]
      have hs : ((d:Int)-((d:Int)+1)) = -1 := by omega
      change (2:Int)^(d+1)*2 + ((d:Int)-((d:Int)+1))*(2:Int)^(d+1) ≤ _
      rw [hs]
      omega
    · have hdt : (d:Int)-(t:Int) ≤ -2 := by omega
      have hp : 0 ≤ (2:Int)^t := Int.pow_nonneg (by decide)
      have hmul := Int.mul_le_mul_of_nonneg_right hdt hp
      have hr : 0 ≤ (2:Int)^(d+1) := Int.pow_nonneg (by decide)
      rw [Int.pow_succ]
      omega

theorem dyadic_weighted_mean (c : Nat → Int) (n t : Nat) (A : Int)
    (hc : ∀ d, d < n → 0 ≤ c d)
    (hA : A = sumI c n)
    (hmean : (t:Int)*A < sumI (fun d => c d * (d:Int)) n) :
    A*(2:Int)^t < sumI (fun d => c d * (2:Int)^d) n := by
  have h1 : sumI (fun d => c d * ((2:Int)^(t+1) + ((d:Int)-(t:Int))*(2:Int)^t)) n ≤
      sumI (fun d => c d * (2:Int)^(d+1)) n := by
    apply sumI_mono
    intro d hd
    exact Int.mul_le_mul_of_nonneg_left (dyadic_tangent d t) (hc d hd)
  simp only [Int.mul_add, Int.mul_sub, ← Int.mul_assoc, sumI_add, sumI_sub,
    sumI_mul_right, ← hA] at h1
  -- Expand only the successor powers; the common positive power is cancelled.
  simp only [Int.pow_succ, ← Int.mul_assoc, sumI_mul_right] at h1
  have hp : 0 < (2:Int)^t := Int.pow_pos (by decide)
  have he : A*(t:Int) = (t:Int)*A := Int.mul_comm _ _
  have hm := Int.mul_lt_mul_of_pos_right (show A*(t:Int) < sumI (fun d => c d*(d:Int)) n by omega) hp
  rw [Int.sub_mul] at h1
  omega

-- Combining the two new ingredients yields the exact dyadic budget obstruction.
theorem weighted_dyadic_obstruction (c : Nat → Int) (P : Nat → Int)
    (k n m t : Nat) (A s ell base gap : Int)
    (hc : ∀ d, d < n → 0 ≤ c d)
    (hfall : ∀ d, d < n → P k - (d:Int) ≤ P (k+d))
    (hA : A = sumI c n) (hs : s ≤ A) (hell : 0 ≤ ell) (hbase : 0 ≤ base)
    (hgap : gap = base + sumI (fun d => c d * P (k+d)) n)
    (hnoheal : gap < ell*s) (ht : P k - ell = (t:Int))
    (hbudget : sumI (fun d => c d * (2:Int)^d) n < (2:Int)^m) :
    A*(2:Int)^t < (2:Int)^m := by
  have hm := weighted_buffer c P k n A s ell base gap hc hfall hA hs hell hbase hgap hnoheal
  rw [ht] at hm
  exact Int.lt_trans (dyadic_weighted_mean c n t A hc hA hm) hbudget

end WeightedBank100
#print axioms WeightedBank100.bank_fall
#print axioms WeightedBank100.weighted_buffer
#print axioms WeightedBank100.dyadic_tangent
#print axioms WeightedBank100.dyadic_weighted_mean
#print axioms WeightedBank100.weighted_dyadic_obstruction
