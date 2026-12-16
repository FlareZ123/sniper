import Std

namespace Diagonal24

def sumN (n : Nat) (f : Nat → Rat) : Rat :=
  match n with
  | 0 => 0
  | n+1 => sumN n f + f n

def pos (x : Rat) : Rat := if x < 0 then 0 else x

def prefixSum (n k : Nat) (a : Nat → Rat) : Rat :=
  sumN n (fun i => if i < k then a i else 0)

-- A finite spectral-weighting principle: given a threshold c separating the
-- first k (largest) entries from the rest, every weight vector in [0,1]^n
-- of mass k has weighted sum at most that prefix.
theorem pos_le {x y : Rat} (h : x ≤ y) (hy : 0 ≤ y) : pos x ≤ y := by
  unfold pos
  split <;> grind

theorem sumN_mono (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i < n → f i ≤ g i) : sumN n f ≤ sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hlast := h n (by omega)
    simp only [sumN]
    grind

theorem sumN_add (n : Nat) (f g : Nat → Rat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_scale (n : Nat) (a : Rat) (f : Nat → Rat) :
    sumN n (fun i => f i * a) = sumN n f * a := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i < n → f i = g i) : sumN n f = sumN n g := by
  apply Rat.le_antisymm
  · apply sumN_mono n f g; intro i hi; rw [h i hi]; exact Rat.le_refl
  · apply sumN_mono n g f; intro i hi; rw [h i hi]; exact Rat.le_refl

theorem sumN_fubini (n m : Nat) (f : Nat → Nat → Rat) :
    sumN n (fun i => sumN m (fun j => f i j)) =
      sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero =>
    simp only [sumN]
    induction m with
    | zero => rfl
    | succ m ih => simp [sumN, ← ih]; grind
  | succ n ih =>
    simp only [sumN]
    rw [ih, sumN_add]

theorem sumN_const (n : Nat) (a : Rat) : sumN n (fun _ => a) = (n : Rat)*a := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_indicator (n k : Nat) :
    sumN n (fun i => if i < k then (1 : Rat) else 0) = ((min n k : Nat) : Rat) := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN, ih]
    by_cases h : n < k
    · have h1 : min n k = n := Nat.min_eq_left (by omega)
      have h2 : min (n+1) k = n+1 := Nat.min_eq_left (by omega)
      simp [h, h1, h2]
    · have h1 : min n k = k := Nat.min_eq_right (by omega)
      have h2 : min (n+1) k = k := Nat.min_eq_right (by omega)
      simp [h, h1, h2] <;> grind

theorem weighted_cut (w a c : Rat) (h0 : 0 ≤ w) (h1 : w ≤ 1) :
    w*a ≤ w*c + pos (a-c) := by
  unfold pos
  split
  · have hh := Rat.mul_nonneg h0 (show 0 ≤ c-a by grind)
    grind
  · have hh := Rat.mul_nonneg (show 0 ≤ 1-w by grind) (show 0 ≤ a-c by grind)
    grind

theorem weighted_prefix (n k : Nat) (w a : Nat → Rat) (c : Rat)
    (hk : k ≤ n)
    (h0 : ∀ i, i < n → 0 ≤ w i)
    (h1 : ∀ i, i < n → w i ≤ 1)
    (hmass : sumN n w = (k : Rat))
    (hcut : ∀ i, i < n → (i < k → c ≤ a i) ∧ (k ≤ i → a i ≤ c)) :
    sumN n (fun i => w i * a i) ≤ prefixSum n k a := by
  have h := sumN_mono n (fun i => w i*a i)
    (fun i => w i*c + pos (a i-c))
    (fun i hi => weighted_cut _ _ _ (h0 i hi) (h1 i hi))
  rw [sumN_add, sumN_scale, hmass] at h
  have hp : sumN n (fun i => pos (a i-c)) =
      sumN n (fun i => if i < k then a i-c else 0) := by
    apply sumN_congr
    intro i hi
    by_cases hi2 : i < k
    · have hc := (hcut i hi).1 hi2
      have hh : ¬ a i-c < 0 := by grind
      simp [pos, hi2, hh]
    · have hc := (hcut i hi).2 (by omega)
      simp only [hi2, ite_false, pos]
      split <;> grind
  rw [hp] at h
  have hsplit : sumN n (fun i => if i < k then a i-c else 0) =
      sumN n (fun i => if i < k then a i else 0) +
      sumN n (fun i => (if i < k then (1:Rat) else 0) * (-c)) := by
    rw [← sumN_add]
    apply sumN_congr
    intro i hi
    by_cases hh : i < k <;> simp [hh] <;> grind
  rw [hsplit, sumN_scale, sumN_indicator, Nat.min_eq_right hk] at h
  unfold prefixSum
  grind

-- The Schur/Horn and Ky Fan applications reduce to a doubly stochastic
-- matrix or a family of orthonormal vectors.  Formalized below as their
-- exact weight-array interface, not as a theorem about complex matrices.
theorem matrix_prefix (n k : Nat) (w : Nat → Nat → Rat) (a b : Nat → Rat)
    (c : Rat) (hk : k ≤ n)
    (h0 : ∀ j, j < k → ∀ i, i < n → 0 ≤ w j i)
    (hcol : ∀ i, i < n → sumN k (fun j => w j i) ≤ 1)
    (hrow : ∀ j, j < k → sumN n (w j) = 1)
    (hb : ∀ j, j < k → b j = sumN n (fun i => w j i * a i))
    (hcut : ∀ i, i < n → (i < k → c ≤ a i) ∧ (k ≤ i → a i ≤ c)) :
    sumN k b ≤ prefixSum n k a := by
  let v : Nat → Rat := fun i => sumN k (fun j => w j i)
  have hv0 : ∀ i, i < n → 0 ≤ v i := by
    intro i hi
    have hh := sumN_mono k (fun _ => 0) (fun j => w j i) (fun j hj => h0 j hj i hi)
    have hz : sumN k (fun _ => (0:Rat)) = 0 := by
      rw [sumN_const]
      grind
    rw [hz] at hh
    exact hh
  have hv1 : ∀ i, i < n → v i ≤ 1 := hcol
  have hmass : sumN n v = (k : Rat) := by
    unfold v
    rw [sumN_fubini]
    have heq : sumN k (fun j => sumN n (fun i => w j i)) = sumN k (fun _ => 1) := by
      apply sumN_congr
      exact hrow
    rw [heq]
    rw [sumN_const]
    grind
  have h := weighted_prefix n k v a c hk hv0 hv1 hmass hcut
  have heq : sumN k b = sumN n (fun i => v i * a i) := by
    calc
      sumN k b = sumN k (fun j => sumN n (fun i => w j i*a i)) := sumN_congr _ _ _ hb
      _ = sumN n (fun i => sumN k (fun j => w j i*a i)) := sumN_fubini _ _ _
      _ = sumN n (fun i => v i*a i) := by
        apply sumN_congr
        intro i hi
        rw [sumN_scale]
  rw [heq]
  exact h

-- The cubic rank-drop family (x+2a+e)((x-a)^2+3a^2+2ae)
-- has only three nonzero coefficients; the middle x coefficient vanishes.
theorem cubic_rank_drop (x a e : Rat) :
    (x+2*a+e)*((x-a)*(x-a)+3*a*a+2*a*e) =
      x*x*x+e*x*x+(2*a+e)*(4*a*a+2*a*e) := by grind

theorem rank_drop_height (r e : Rat) (hr : 0 < r) (he : 0 < e) (heu : e ≤ r/4) :
    0 < 3*(r/4)*(r/4)+2*(r/4)*e ∧
      3*(r/4)*(r/4)+2*(r/4)*e < r*r := by
  have h1 : 0 < r*r := Rat.mul_pos hr hr
  have h2 := Rat.mul_le_mul_of_nonneg_left heu (show 0 ≤ r/4 by grind)
  have h3 := Rat.mul_pos (show 0 < r/4 by grind) he
  grind

theorem rank_drop_constant (a e : Rat) (ha : 0 < a) (he : 0 ≤ e) :
    8*a*a*a ≤ (2*a+e)*(4*a*a+2*a*e) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ a by grind) he
  have h2 := Rat.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ a by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ e*e by exact Rat.mul_nonneg he he)
  have h4 := Rat.mul_nonneg h2 he
  grind

#print axioms sumN_indicator
#print axioms weighted_cut
#print axioms weighted_prefix
#print axioms matrix_prefix
#print axioms cubic_rank_drop
#print axioms rank_drop_height
#print axioms rank_drop_constant
end Diagonal24
