import Std

/-! A finite natural-weight kernel for the integer-mean unimodality bound. -/

namespace IntegerMeanWeights

def sum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => sum f n + f n

theorem sum_add (f g : Nat → Nat) (n : Nat) :
    sum (fun i => f i + g i) n = sum f n + sum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sum, ih]
      omega

theorem sum_mul (a : Nat) (f : Nat → Nat) (n : Nat) :
    sum (fun i => a * f i) n = a * sum f n := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum, ih, Nat.mul_add]

theorem sum_const (a n : Nat) :
    sum (fun _ => a) n = n * a := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum, ih, Nat.add_mul, Nat.one_mul]

theorem sum_mono (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : sum f n ≤ sum g n := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
      exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

/-- If all weights at or below the integer mean are bounded by the
weight at the mean, the total weight is at most n squared times it. -/
theorem lower_side_bound (w : Nat → Nat) (n k : Nat) (hk : k < n)
    (hmean : sum (fun i => i * w i) n = k * sum w n)
    (hside : ∀ i, i < n → i ≤ k → w i ≤ w k) :
    sum w n ≤ n * n * w k := by
  have hp : ∀ i, i < n →
      (k + 1) * w i ≤ i * w i + (k + 1) * w k := by
    intro i hi
    by_cases hik : i ≤ k
    · have h := Nat.mul_le_mul_left (k + 1) (hside i hi hik)
      omega
    · have h := Nat.mul_le_mul_right (w i) (show k + 1 ≤ i by omega)
      omega
  have hs := sum_mono
    (fun i => (k + 1) * w i)
    (fun i => i * w i + (k + 1) * w k) n hp
  rw [sum_mul, sum_add, sum_const, hmean] at hs
  have htotal : sum w n ≤ n * ((k + 1) * w k) := by
    rw [Nat.add_mul, Nat.one_mul] at hs
    omega
  have hmul := Nat.mul_le_mul_left n
    (Nat.mul_le_mul_right (w k) (show k + 1 ≤ n by omega))
  exact Nat.le_trans htotal (by simpa only [Nat.mul_assoc] using hmul)

/-- The reflected one-sided hypothesis yields the same bound. -/
theorem upper_side_bound (w : Nat → Nat) (n k : Nat) (hk : k < n)
    (hmean : sum (fun i => i * w i) n = k * sum w n)
    (hside : ∀ i, i < n → k ≤ i → w i ≤ w k) :
    sum w n ≤ n * n * w k := by
  have hp : ∀ i, i < n →
      (n - k) * w i + i * w i ≤
        (n - 1) * w i + (n - k) * w k := by
    intro i hi
    by_cases hik : k ≤ i
    · have h1 := Nat.mul_le_mul_left (n - k) (hside i hi hik)
      have h2 := Nat.mul_le_mul_right (w i) (show i ≤ n - 1 by omega)
      omega
    · have h := Nat.mul_le_mul_right (w i)
        (show (n - k) + i ≤ n - 1 by omega)
      rw [Nat.add_mul] at h
      omega
  have hs := sum_mono
    (fun i => (n - k) * w i + i * w i)
    (fun i => (n - 1) * w i + (n - k) * w k) n hp
  rw [sum_add, sum_mul, sum_add, sum_mul, sum_const, hmean] at hs
  have hnk : (n - k) + k = n := by omega
  rw [← Nat.add_mul, hnk] at hs
  have hn : n = (n - 1) + 1 := by omega
  have htotal : sum w n ≤ n * ((n - k) * w k) := by
    have he := congrArg (fun z : Nat => z * sum w n) hn
    simp only [Nat.add_mul, Nat.one_mul] at he
    rw [he] at hs
    omega
  have hmul := Nat.mul_le_mul_left n
    (Nat.mul_le_mul_right (w k) (show n - k ≤ n by omega))
  exact Nat.le_trans htotal (by simpa only [Nat.mul_assoc] using hmul)

/-- Exact finite kernel: one of the two one-sided mode bounds suffices. -/
theorem integer_mean_bound (w : Nat → Nat) (n k : Nat) (hk : k < n)
    (hmean : sum (fun i => i * w i) n = k * sum w n)
    (hside :
      (∀ i, i < n → i ≤ k → w i ≤ w k) ∨
      (∀ i, i < n → k ≤ i → w i ≤ w k)) :
    sum w n ≤ n * n * w k := by
  rcases hside with hlo | hhi
  · exact lower_side_bound w n k hk hmean hlo
  · exact upper_side_bound w n k hk hmean hhi

/-- A finite unimodal sequence with integer weighted mean satisfies
the coefficient bound, without assuming that the mean is a mode. -/
theorem unimodal_integer_mean_bound (w : Nat → Nat) (n k mode : Nat)
    (hk : k < n) (_hmode : mode < n)
    (hmean : sum (fun i => i * w i) n = k * sum w n)
    (hup : ∀ i j, i ≤ j → j ≤ mode → w i ≤ w j)
    (hdown : ∀ i j, mode ≤ i → i ≤ j → j < n → w j ≤ w i) :
    sum w n ≤ n * n * w k := by
  apply integer_mean_bound w n k hk hmean
  by_cases hkm : k ≤ mode
  · left
    intro i _hi hik
    exact hup i k hik hkm
  · right
    intro i hi hki
    exact hdown k i (by omega) hki hi

#print axioms lower_side_bound
#print axioms upper_side_bound
#print axioms integer_mean_bound
#print axioms unimodal_integer_mean_bound

end IntegerMeanWeights
