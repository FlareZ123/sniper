import Std

namespace PosteriorShiftCore

/- The exact two geometric reindex cases used in the likelihood-ratio proof. -/
theorem geom_step_nonpositive (j : Int) (hj : j <= 0) :
    (j - 1).natAbs = j.natAbs + 1 := by omega

theorem geom_step_positive (j : Int) (hj : 0 < j) :
    j.natAbs = (j - 1).natAbs + 1 := by omega

def firstProd : List (Rat × Rat) → Rat
  | [] => 1
  | x :: xs => x.1 * firstProd xs

def secondProd : List (Rat × Rat) → Rat
  | [] => 1
  | x :: xs => x.2 * secondProd xs

private theorem left_comm (a b c : Rat) : a*(b*c) = b*(a*c) := by
  rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]

private theorem mul_mono {a b c d : Rat} (hab : a <= b) (hcd : c <= d)
    (ha : 0 <= a) (hd : 0 <= d) : a*c <= b*d := by
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hcd ha)
    (Rat.mul_le_mul_of_nonneg_right hab hd)

theorem first_nonneg (xs : List (Rat × Rat)) (h : ∀ x ∈ xs, 0 <= x.1) :
    0 <= firstProd xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    exact Rat.mul_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem second_nonneg (xs : List (Rat × Rat)) (h : ∀ x ∈ xs, 0 <= x.2) :
    0 <= secondProd xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    exact Rat.mul_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

/- Finite rational likelihoods: a uniform ratio L and one improved ratio
   2/L imply the cross-multiplied product bound. No division by zero. -/
theorem uniform_product (L : Rat) (hL : 0 <= L) (xs : List (Rat × Rat))
    (hn : ∀ x ∈ xs, 0 <= x.1 ∧ 0 <= x.2)
    (h : ∀ x ∈ xs, x.1 <= L * x.2) :
    firstProd xs <= L ^ xs.length * secondProd xs := by
  induction xs with
  | nil => simp [firstProd, secondProd]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hn' : ∀ y ∈ xs, 0 <= y.1 ∧ 0 <= y.2 := fun y hy => hn y (by simp [hy])
    have ht := ih hn' (fun y hy => h y (by simp [hy]))
    have hpos : 0 <= L^xs.length * secondProd xs := Rat.mul_nonneg (Rat.pow_nonneg hL) (second_nonneg xs (fun y hy => (hn' y hy).2))
    simp only [firstProd, secondProd, List.length_cons]
    calc
      x.1 * firstProd xs <= (L*x.2) * (L^xs.length * secondProd xs) :=
        mul_mono hx ht (hn x (by simp)).1 hpos
      _ = L^(xs.length+1) * (x.2 * secondProd xs) := by
        simp [Rat.pow_succ, Rat.mul_assoc, Rat.mul_comm, left_comm]

theorem one_small_product (L : Rat) (hL : 0 <= L) (xs : List (Rat × Rat))
    (hn : ∀ x ∈ xs, 0 <= x.1 ∧ 0 <= x.2)
    (h : ∀ x ∈ xs, x.1 <= L * x.2)
    (hs : ∃ x ∈ xs, L * x.1 <= 2 * x.2) :
    L * firstProd xs <= 2 * L ^ (xs.length-1) * secondProd xs := by
  induction xs with
  | nil => simp at hs
  | cons x xs ih =>
    have hx := h x (by simp)
    have hnx := hn x (by simp)
    have hn' : ∀ y ∈ xs, 0 <= y.1 ∧ 0 <= y.2 := fun y hy => hn y (by simp [hy])
    have ht : ∀ y ∈ xs, y.1 <= L * y.2 := fun y hy => h y (by simp [hy])
    have hpB := second_nonneg xs (fun y hy => (hn' y hy).2)
    obtain ⟨z, hz, hzsmall⟩ := hs
    simp only [List.mem_cons] at hz
    simp only [firstProd, secondProd, List.length_cons, Nat.add_sub_cancel]
    rcases hz with hzx | hzxs
    · subst z
      have hp := uniform_product L hL xs hn' ht
      calc
        L * (x.1 * firstProd xs) = (L*x.1) * firstProd xs := by rw [Rat.mul_assoc]
        _ <= (2*x.2) * (L^xs.length * secondProd xs) :=
          mul_mono hzsmall hp (Rat.mul_nonneg hL hnx.1) (Rat.mul_nonneg (Rat.pow_nonneg hL) hpB)
        _ = 2 * L^xs.length * (x.2 * secondProd xs) := by
          simp [Rat.mul_assoc, Rat.mul_comm, left_comm]
    · have hp := ih hn' ht ⟨z, hzxs, hzsmall⟩
      have hnlen : 0 < xs.length := by
        cases xs with
        | nil => simp at hzxs
        | cons a as => simp
      have he : xs.length = (xs.length - 1) + 1 := by omega
      have hpos : 0 <= 2 * L^(xs.length-1) * secondProd xs :=
        Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hL)) hpB
      calc
        L * (x.1 * firstProd xs) = x.1 * (L * firstProd xs) := by rw [left_comm]
        _ <= (L*x.2) * (2 * L^(xs.length-1) * secondProd xs) :=
          mul_mono hx hp hnx.1 hpos
        _ = 2 * L^xs.length * (x.2 * secondProd xs) := by
          conv => rhs; rw [he, Rat.pow_succ]
          simp [Rat.mul_assoc, Rat.mul_comm, left_comm]

theorem good_odds_exponent (k : Nat) (hk : 2 <= k) :
    2*k-1 + 2 = 2*(k-1) + 3 := by omega

#print axioms geom_step_nonpositive
#print axioms geom_step_positive
#print axioms uniform_product
#print axioms one_small_product
#print axioms good_odds_exponent
end PosteriorShiftCore
