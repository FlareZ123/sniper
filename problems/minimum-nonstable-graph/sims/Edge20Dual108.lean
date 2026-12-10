import Std

set_option warningAsError true

namespace Edge20Review108

def sum (n : Nat) (f : Nat → Int) : Int :=
  match n with
  | 0 => 0
  | n+1 => sum n f + f n

theorem sum_congr (n : Nat) (f g : Nat → Int)
    (h : ∀ i, i < n → f i = g i) : sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sum_mono (n : Nat) (f g : Nat → Int)
    (h : ∀ i, i < n → f i ≤ g i) : sum n f ≤ sum n g := by
  induction n with
  | zero => exact Int.le_refl 0
  | succ n ih =>
    simp only [sum]
    have hp := ih (fun i hi => h i (by omega))
    have hq := h n (by omega)
    omega

theorem sum_add (n : Nat) (f g : Nat → Int) :
    sum n (fun i => f i + g i) = sum n f + sum n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum, ih]; omega

theorem sum_mul_left (n : Nat) (a : Int) (f : Nat → Int) :
    sum n (fun i => a * f i) = a * sum n f := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum, ih, Int.mul_add]

theorem sum_mul_right (n : Nat) (a : Int) (f : Nat → Int) :
    sum n (fun i => f i * a) = sum n f * a := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum, ih, Int.add_mul]

theorem sum_swap (m n : Nat) (f : Nat → Nat → Int) :
    sum m (fun i => sum n (f i)) = sum n (fun j => sum m (fun i => f i j)) := by
  induction m with
  | zero =>
    symm
    induction n with
    | zero => rfl
    | succ n ih =>
      change sum n (fun j => (0 : Int)) + 0 = 0
      have hz : sum n (fun j => (0 : Int)) = 0 := ih
      omega
  | succ m ih =>
    simp only [sum, ih]
    rw [sum_add]

-- Matrix transpose/dot-product identity, with no dimensions or signs hidden.
theorem transpose_dot (m n : Nat) (B : Nat → Nat → Int) (u x : Nat → Int) :
    sum n (fun j => sum m (fun i => u i * B i j) * x j) =
      sum m (fun i => u i * sum n (fun j => B i j * x j)) := by
  calc
    _ = sum n (fun j => sum m (fun i => (u i * B i j) * x j)) := by
      apply sum_congr
      intro j hj
      symm
      apply sum_mul_right
    _ = sum m (fun i => sum n (fun j => (u i * B i j) * x j)) := by
      apply sum_swap
    _ = _ := by
      apply sum_congr
      intro i hi
      simp only [Int.mul_assoc, sum_mul_left]

-- A coordinate deficit may always be made good using a nonnegative upper box.
theorem deficit_coordinate (a b e x ub : Int) (hx : 0 ≤ x) (hxu : x ≤ ub) :
    a*x ≤ b*x + e*x + max 0 (a-b-e)*ub := by
  have hd : a ≤ b + e + max 0 (a-b-e) := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hd hx
  have hu := Int.mul_le_mul_of_nonneg_left hxu (show 0 ≤ max 0 (a-b-e) by omega)
  simp only [Int.add_mul] at hm
  omega

-- Exact arbitrary-integer dual certificate (including arbitrary equality multipliers).
-- n variables, m inequality rows, l equality rows; a is the target row.
theorem dual_bound (n m l : Nat) (a x ub u v b d : Nat → Int)
    (B E : Nat → Nat → Int)
    (hx : ∀ j, j < n → 0 ≤ x j)
    (hxu : ∀ j, j < n → x j ≤ ub j)
    (hu : ∀ i, i < m → 0 ≤ u i)
    (hB : ∀ i, i < m → sum n (fun j => B i j * x j) ≤ b i)
    (hE : ∀ i, i < l → sum n (fun j => E i j * x j) = d i) :
    sum n (fun j => a j * x j) ≤
      sum m (fun i => u i * b i) + sum l (fun i => v i * d i) +
      sum n (fun j => max 0 (a j - sum m (fun i => u i * B i j) -
        sum l (fun i => v i * E i j)) * ub j) := by
  have h := sum_mono n (fun j => a j * x j) (fun j =>
    sum m (fun i => u i * B i j) * x j +
    sum l (fun i => v i * E i j) * x j +
    max 0 (a j - sum m (fun i => u i * B i j) - sum l (fun i => v i * E i j)) * ub j)
    (fun j hj => deficit_coordinate _ _ _ _ _ (hx j hj) (hxu j hj))
  simp only [sum_add, transpose_dot] at h
  have hI := sum_mono m (fun i => u i * sum n (fun j => B i j * x j))
    (fun i => u i * b i) (fun i hi => Int.mul_le_mul_of_nonneg_left (hB i hi) (hu i hi))
  have hQ := sum_congr l (fun i => v i * sum n (fun j => E i j * x j))
    (fun i => v i * d i) (fun i hi => by rw [hE i hi])
  omega

-- Coefficient map c_k = core_k + sum_j A_kj x_j, as in the actual replay.
theorem coefficient_map (p n : Nat) (lam core x : Nat → Int) (A : Nat → Nat → Int) :
    sum p (fun k => lam k * (core k + sum n (fun j => A k j * x j))) =
      sum p (fun k => lam k * core k) +
      sum n (fun j => sum p (fun k => lam k * A k j) * x j) := by
  simp only [Int.mul_add, sum_add, transpose_dot]

-- Minimum left side in a signed coefficient box.
theorem signed_min (a x lo hi : Int) (hl : lo ≤ x) (hh : x ≤ hi) :
    a * (if 0 ≤ a then lo else hi) ≤ a*x := by
  split
  next h => exact Int.mul_le_mul_of_nonneg_left hl h
  next h => exact Int.mul_le_mul_of_nonpos_left (by omega) hh

theorem box_min (n : Nat) (a x lo hi : Nat → Int)
    (hl : ∀ j, j < n → lo j ≤ x j) (hh : ∀ j, j < n → x j ≤ hi j) :
    sum n (fun j => a j * (if 0 ≤ a j then lo j else hi j)) ≤ sum n (fun j => a j*x j) :=
  sum_mono n _ _ (fun j hj => signed_min _ _ _ _ (hl j hj) (hh j hj))

-- Coordinate tightening uses an old lower bound for all OTHER terms.
theorem residual_bound (a x total otherMin actualOther bound : Int)
    (ht : total = a*x + actualOther) (hmin : otherMin ≤ actualOther)
    (hbound : total ≤ bound) : a*x ≤ bound-otherMin := by omega

-- Full normalized target, including the affine core term and exact integer floor.
theorem normalized_certificate (p n m l : Nat) (g : Int) (L core x ub u v b d : Nat → Int)
    (A B E : Nat → Nat → Int)
    (hg : 0 < g)
    (hx : ∀ j, j < n → 0 ≤ x j)
    (hxu : ∀ j, j < n → x j ≤ ub j)
    (hu : ∀ i, i < m → 0 ≤ u i)
    (hB : ∀ i, i < m → sum n (fun j => B i j * x j) ≤ b i)
    (hE : ∀ i, i < l → sum n (fun j => E i j * x j) = d i) :
    let lam := fun k => g * L k
    let a := fun j => sum p (fun k => lam k * A k j)
    let value := sum p (fun k => lam k * core k) +
      sum m (fun i => u i * b i) + sum l (fun i => v i * d i) +
      sum n (fun j => max 0 (a j - sum m (fun i => u i * B i j) -
        sum l (fun i => v i * E i j)) * ub j)
    sum p (fun k => L k * (core k + sum n (fun j => A k j * x j))) ≤ value / g := by
  dsimp only
  have hd := dual_bound n m l (fun j => sum p (fun k => (g * L k) * A k j))
    x ub u v b d B E hx hxu hu hB hE
  have hm := coefficient_map p n (fun k => g * L k) core x A
  have hscale : sum p (fun k => (g * L k) * (core k + sum n (fun j => A k j * x j))) =
      g * sum p (fun k => L k * (core k + sum n (fun j => A k j * x j))) := by
    simp only [Int.mul_assoc, sum_mul_left]
  rw [hscale] at hm
  apply (Int.le_ediv_iff_mul_le hg).2
  rw [Int.mul_comm _ g]
  omega

-- Exact signed coordinate bounds as implemented in the C++ tightener.
theorem upper_tighten (a x b : Int) (ha : 0 < a) (h : a*x ≤ b) : x ≤ b/a := by
  apply (Int.le_ediv_iff_mul_le ha).2
  simpa only [Int.mul_comm x a] using h

theorem lower_tighten (a x b : Int) (ha : a < 0) (h : a*x ≤ b) : -(b/(-a)) ≤ x := by
  have hn : 0 < -a := by omega
  have h' : (-a)*(-x) ≤ b := by rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]; exact h
  have h'' := upper_tighten (-a) (-x) b hn h'
  omega

-- Midpoint partition is disjoint and covers every integer in the old interval.
theorem split_interval (lo hi mid x : Int) (hl : lo ≤ x) (hh : x ≤ hi) :
    (lo ≤ x ∧ x ≤ mid) ∨ (mid+1 ≤ x ∧ x ≤ hi) := by omega

#print axioms dual_bound
#print axioms coefficient_map
#print axioms box_min
#print axioms residual_bound
#print axioms normalized_certificate
#print axioms upper_tighten
#print axioms lower_tighten
#print axioms split_interval

end Edge20Review108
