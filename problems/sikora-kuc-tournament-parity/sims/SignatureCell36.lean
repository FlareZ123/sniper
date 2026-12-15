-- Finite combinatorial core of the private-row signature reduction.
-- The analytic count-atom input is UnaryResonance46.md, Section 4.
def maxList : List Nat -> Nat
  | [] => 0
  | x :: xs => max x (maxList xs)

theorem maxList_mem {xs : List Nat} (h : xs ≠ []) : maxList xs ∈ xs := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    simp only [maxList]
    by_cases hx : xs = []
    · subst xs
      simp [maxList, Nat.max_eq_left (Nat.zero_le x)]
    · have hm : maxList xs ∈ xs := maxList_mem hx
      by_cases hle : x ≤ maxList xs
      · simp [Nat.max_eq_right hle, hm]
      · have hlt : maxList xs < x := Nat.lt_of_not_ge hle
        simp [Nat.max_eq_left (Nat.le_of_lt hlt)]

theorem sum_le_len_mul_max (xs : List Nat) : xs.sum ≤ xs.length * maxList xs := by
  induction xs with
  | nil => simp [maxList]
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons, maxList]
    have hx : x ≤ max x (maxList xs) := Nat.le_max_left _ _
    have hm : maxList xs ≤ max x (maxList xs) := Nat.le_max_right _ _
    calc
      x + xs.sum ≤ max x (maxList xs) + xs.length * maxList xs := Nat.add_le_add hx ih
      _ ≤ max x (maxList xs) + xs.length * max x (maxList xs) :=
        Nat.add_le_add_left (Nat.mul_le_mul_left xs.length hm) _
      _ = (xs.length + 1) * max x (maxList xs) := by omega

theorem exists_cell_with_average_mass (xs : List Nat) (hne : xs ≠ []) :
    ∃ w, w ∈ xs ∧ xs.length * w ≥ xs.sum := by
  refine ⟨maxList xs, maxList_mem hne, ?_⟩
  exact sum_le_len_mul_max xs

theorem same_parity_gap_even {a b : Nat} (hab : a ≤ b) (hpar : a % 2 = b % 2) :
    ∃ k, b = a + 2 * k := by
  refine ⟨b / 2 - a / 2, ?_⟩
  omega

theorem common_submass_is_fair_coin {a b beta : Nat}
    (ha : beta ≤ a) (hb : beta ≤ b) : 2 * beta ≤ a + b := by
  omega

theorem signature_cell_mass_lower_bound (q : Nat) (xs : List Nat)
    (hne : xs ≠ []) (hlen : xs.length = 2 ^ q) :
    ∃ w, w ∈ xs ∧ 2 ^ q * w ≥ xs.sum := by
  obtain ⟨w, hw, hmass⟩ := exists_cell_with_average_mass xs hne
  exact ⟨w, hw, by simpa [hlen] using hmass⟩
