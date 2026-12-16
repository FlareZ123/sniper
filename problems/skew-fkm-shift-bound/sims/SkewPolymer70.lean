import Std
import Lean

/-! Agent 70: exact scalar core of the signed interval-merger bound.
The combinatorial contraction and northwest-rim lemmas are analytic. -/
set_option warningAsError true
namespace SkewPolymer70

def q : Rat := 16 / 153
def geom : Nat → Rat
  | 0 => 1
  | n+1 => 1 + q * geom n
def weighted : Nat → Rat
  | 0 => 1
  | n+1 => 1 + q * (weighted n + geom n)

theorem geom_upper (n : Nat) : geom n ≤ (153 / 137 : Rat) := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    simp only [geom, q] at *
    grind

theorem weighted_upper (n : Nat) : weighted n ≤ (23409 / 18769 : Rat) := by
  induction n with
  | zero => simp [weighted]; grind
  | succ n ih =>
    have hg := geom_upper n
    simp only [weighted, q] at *
    grind

theorem correction_budget (n : Nat) : weighted n - 1 ≤ (1 / 4 : Rat) := by
  have h := weighted_upper n
  grind

def sumBy (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum

theorem sum_lower (xs : List α) (f g : α → Rat)
    (h : ∀ x ∈ xs, g x ≤ f x) : sumBy xs g ≤ sumBy xs f := by
  induction xs with
  | nil => simp [sumBy]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [sumBy, List.map_cons, List.sum_cons] at ht ⊢
    grind

theorem sum_scale (xs : List α) (f : α → Rat) (c : Rat) :
    sumBy xs (fun x => c * f x) = c * sumBy xs f := by
  induction xs with
  | nil => simp [sumBy]
  | cons a xs ih =>
    simp only [sumBy, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    grind

theorem deletion_ratio (xs : List α) (term bound : α → Rat) (base : Rat)
    (base_pos : 0 < base)
    (local_bound : ∀ x ∈ xs, (-base) * bound x ≤ term x)
    (total_bound : sumBy xs bound ≤ (1 / 4 : Rat)) :
    (3 / 4 : Rat) * base ≤ base + sumBy xs term ∧ 0 < base + sumBy xs term := by
  have hsum := sum_lower xs term (fun x => (-base) * bound x) local_bound
  rw [sum_scale] at hsum
  have hmul := Rat.mul_le_mul_of_nonneg_left total_bound (Rat.le_of_lt base_pos)
  grind

#print axioms geom_upper
#print axioms weighted_upper
#print axioms correction_budget
#print axioms sum_lower
#print axioms sum_scale
#print axioms deletion_ratio
end SkewPolymer70
