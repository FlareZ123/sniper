import Std
namespace Excess24

-- Finite weighted Jensen inequality underlying the Schur-triangular proof.
def sumN (n : Nat) (f : Nat → Rat) : Rat :=
  match n with
  | 0 => 0
  | n+1 => sumN n f + f n

def pos (x : Rat) : Rat := if x < 0 then 0 else x

theorem pos_nonneg (x : Rat) : 0 ≤ pos x := by
  unfold pos
  split <;> grind

theorem le_pos (x : Rat) : x ≤ pos x := by
  unfold pos
  split <;> grind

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

theorem sumN_nonneg (n : Nat) (f : Nat → Rat)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sumN n f := by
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

theorem row_bound (n : Nat) (w y : Nat → Rat) (v : Rat)
    (hw : ∀ i, i < n → 0 ≤ w i)
    (hv : v ≤ sumN n (fun i => w i * y i)) :
    pos v ≤ sumN n (fun i => w i * pos (y i)) := by
  have hpos : 0 ≤ sumN n (fun i => w i * pos (y i)) :=
    sumN_nonneg n _ (fun i hi => Rat.mul_nonneg (hw i hi) (pos_nonneg _))
  have hmono : sumN n (fun i => w i * y i) ≤ sumN n (fun i => w i * pos (y i)) :=
    sumN_mono n _ _ (fun i hi => Rat.mul_le_mul_of_nonneg_left (le_pos _) (hw i hi))
  exact pos_le (Rat.le_trans hv hmono) hpos

-- Rectangular/substochastic form: columns have sum at most one. Row normalization
-- is unnecessary once the centered Schur inequality has been established.
theorem excess_bound (n m : Nat) (w : Nat → Nat → Rat) (y v : Nat → Rat)
    (hw : ∀ j, j < m → ∀ i, i < n → 0 ≤ w j i)
    (hcol : ∀ i, i < n → sumN m (fun j => w j i) ≤ 1)
    (hv : ∀ j, j < m → v j ≤ sumN n (fun i => w j i * y i)) :
    sumN m (fun j => pos (v j)) ≤ sumN n (fun i => pos (y i)) := by
  have hrow := sumN_mono m (fun j => pos (v j))
    (fun j => sumN n (fun i => w j i * pos (y i)))
    (fun j hj => row_bound n (w j) y (v j) (hw j hj) (hv j hj))
  rw [sumN_fubini] at hrow
  apply Rat.le_trans hrow
  apply sumN_mono
  intro i hi
  rw [sumN_scale]
  have hh := Rat.mul_le_mul_of_nonneg_right (hcol i hi) (pos_nonneg (y i))
  simpa using hh

-- Counting roots above a positive offset via their positive-part excess.
def countAbove (n : Nat) (v : Nat → Rat) (d : Rat) : Nat :=
  match n with
  | 0 => 0
  | n+1 => countAbove n v d + (if d < v n then 1 else 0)

theorem count_bound (n : Nat) (v : Nat → Rat) (d : Rat) (_hd : 0 ≤ d) :
    (countAbove n v d : Rat) * d ≤ sumN n (fun j => pos (v j)) := by
  induction n with
  | zero => simp [countAbove, sumN]
  | succ n ih =>
    simp only [countAbove, sumN]
    split
    · rename_i h
      have hp := le_pos (v n)
      grind
    · have hp := pos_nonneg (v n)
      grind

theorem count_strict (n : Nat) (v : Nat → Rat) (d : Rat) (hd : 0 ≤ d)
    (hn : 0 < countAbove n v d) :
    (countAbove n v d : Rat) * d < sumN n (fun j => pos (v j)) := by
  induction n with
  | zero => simp [countAbove] at hn
  | succ n ih =>
    simp only [countAbove, sumN] at *
    by_cases h : d < v n
    · simp [h] at hn ⊢
      have hp := le_pos (v n)
      have hb := count_bound n v d hd
      grind
    · simp [h] at hn ⊢
      have hp := pos_nonneg (v n)
      have hs := ih hn
      grind

#print axioms pos_nonneg
#print axioms le_pos
#print axioms pos_le
#print axioms sumN_mono
#print axioms sumN_nonneg
#print axioms sumN_add
#print axioms sumN_scale
#print axioms sumN_congr
#print axioms sumN_fubini
#print axioms row_bound
#print axioms excess_bound
#print axioms count_bound
#print axioms count_strict
end Excess24
