import Std

namespace FirstPole106

/-- Finite geometric sum, 1+u+...+u^j. -/
def geom (u : Rat) : Nat → Rat
  | 0 => 1
  | j+1 => 1+u*geom u j

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n (k+1)+choose n k

theorem add_mono {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d) : a+c ≤ b+d :=
  Rat.le_trans (Rat.add_le_add_right.mpr h1) (Rat.add_le_add_left.mpr h2)

theorem mul_mono {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d)
    (ha : 0 ≤ a) (hc : 0 ≤ c) : a*c ≤ b*d :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 hc)
    (Rat.mul_le_mul_of_nonneg_left h2 (Rat.le_trans ha h1))

theorem geom_nonneg {u : Rat} (hu : 0 ≤ u) (j : Nat) : 0 ≤ geom u j := by
  induction j with
  | zero => simp [geom]; decide
  | succ j ih => exact Rat.add_nonneg (by decide) (Rat.mul_nonneg hu ih)

theorem geom_mono {u v : Rat} (hu : 0 ≤ u) (huv : u ≤ v) (j : Nat) :
    geom u j ≤ geom v j := by
  induction j with
  | zero => exact Rat.le_refl
  | succ j ih => exact Rat.add_le_add_left.mpr (mul_mono huv ih hu (geom_nonneg hu j))

theorem sum_nonneg {α : Type} (xs : List α) (f : α → Rat)
    (h : ∀ i ∈ xs, 0 ≤ f i) : 0 ≤ (xs.map f).sum := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    apply Rat.add_nonneg (h x (by simp))
    apply ih
    intro i hi
    exact h i (by simp [hi])

theorem sum_mono {α : Type} (xs : List α) (f g : α → Rat)
    (h : ∀ i ∈ xs, f i ≤ g i) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    apply add_mono (h x (by simp))
    apply ih
    intro i hi
    exact h i (by simp [hi])

/-- The factorial-scaled Taylor coefficients of the normalized logarithmic
    derivative H(w). From H'=H sum_j h_j S_j(u) w^j and a_j=j!h_j,
    a_{k+1}=sum_i choose(k,i) a_i a_{k-i} S_{k-i}(u). -/
def scaled (u : Rat) : (k : Nat) → Rat
  | 0 => 1
  | k+1 => ((List.finRange (k+1)).map fun i =>
      (choose k i.val : Rat) * scaled u i.val * scaled u (k-i.val) * geom u (k-i.val)).sum
termination_by k => k
decreasing_by all_goals omega

theorem scaled_nonneg {u : Rat} (hu : 0 ≤ u) (k : Nat) : 0 ≤ scaled u k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    cases k with
    | zero => rw [scaled]; decide
    | succ k =>
      rw [scaled]
      apply sum_nonneg
      intro i _
      exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg
        (ih i.val (by omega))) (ih (k-i.val) (by omega))) (geom_nonneg hu _)

theorem scaled_mono {u v : Rat} (hu : 0 ≤ u) (huv : u ≤ v) (k : Nat) :
    scaled u k ≤ scaled v k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    cases k with
    | zero => rw [scaled, scaled]; exact Rat.le_refl
    | succ k =>
      rw [scaled, scaled]
      apply sum_mono
      intro i _
      apply mul_mono
      · apply mul_mono
        · apply Rat.mul_le_mul_of_nonneg_left (ih i.val (by omega)) Rat.natCast_nonneg
        · exact ih (k-i.val) (by omega)
        · exact Rat.mul_nonneg Rat.natCast_nonneg (scaled_nonneg hu _)
        · exact scaled_nonneg hu _
      · exact geom_mono hu huv _
      · exact Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg (scaled_nonneg hu _)) (scaled_nonneg hu _)
      · exact geom_nonneg hu _

#print axioms geom_nonneg
#print axioms geom_mono
#print axioms scaled_nonneg
#print axioms scaled_mono

end FirstPole106
