import Std

/-! A necessary dual-side structure for the pure (4,5)-biregular factor problem.
If each right vertex keeps exactly two of its five incidences, then the omitted
incidences have right degree three and left degree in {0,1,4}.  The number of
left vertices omitted four times is consequently at least 7/12 of the right
side size when |L|=5|R|/4.
-/
namespace Pure45Necessary31

def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

def countVal (a : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if x = a then 1 else 0) + countVal a xs

theorem sum_014 (xs : List Nat)
    (h : ∀ x, x ∈ xs → x = 0 ∨ x = 1 ∨ x = 4) :
    sumNat xs = countVal 1 xs + 4 * countVal 4 xs := by
  induction xs with
  | nil => simp [sumNat, countVal]
  | cons x xs ih =>
      have hx := h x (by simp)
      have htail : ∀ y, y ∈ xs → y = 0 ∨ y = 1 ∨ y = 4 := by
        intro y hy
        exact h y (by simp [hy])
      have hi := ih htail
      simp only [sumNat, countVal]
      rcases hx with hx | hx | hx <;> simp [hx] <;> omega

theorem count_one_four_le_length (xs : List Nat) :
    countVal 1 xs + countVal 4 xs ≤ xs.length := by
  induction xs with
  | nil => simp [countVal]
  | cons x xs ih =>
      simp only [countVal, List.length_cons]
      by_cases h1 : x = 1
      · simp [h1]
        omega
      · by_cases h4 : x = 4
        · simp [h4]
          omega
        · simp [h1, h4]
          omega

theorem four_omission_vertices_lower_bound
    (xs : List Nat) (r : Nat)
    (hvals : ∀ x, x ∈ xs → x = 0 ∨ x = 1 ∨ x = 4)
    (hsum : sumNat xs = 3 * r) :
    12 * countVal 4 xs + 4 * xs.length ≥ 12 * r := by
  have hdecomp := sum_014 xs hvals
  have hcount := count_one_four_le_length xs
  omega

/-- With the biregular identity 4|L|=5|R|, the inactive-left lower bound. -/
theorem sum_le_two_length_add_count_three (xs : List Nat)
    (hvals : ∀ x, x ∈ xs → x ≤ 3) :
    sumNat xs ≤ 2 * xs.length + countVal 3 xs := by
  induction xs with
  | nil => simp [sumNat, countVal]
  | cons x xs ih =>
      have hx := hvals x (by simp)
      have htail : ∀ y, y ∈ xs → y ≤ 3 := by
        intro y hy
        exact hvals y (by simp [hy])
      have hi := ih htail
      simp only [sumNat, countVal, List.length_cons]
      by_cases h3 : x = 3
      · simp [h3]
        omega
      · simp [h3]
        omega

/-- If the mean A-incidence is at least 7/3, at least one third of
right neighborhoods contain exactly three vertices of A. -/
theorem saturated_right_vertices_density
    (xs : List Nat)
    (hvals : ∀ x, x ∈ xs → x ≤ 3)
    (hdensity : 3 * sumNat xs ≥ 7 * xs.length) :
    3 * countVal 3 xs ≥ xs.length := by
  have hbound := sum_le_two_length_add_count_three xs hvals
  omega

theorem factor_saturated_right_count
    (xs : List Nat) (a : Nat)
    (hvals : ∀ x, x ∈ xs → x ≤ 3)
    (hsum : sumNat xs = 4 * a)
    (hdensity : 12 * a ≥ 7 * xs.length) :
    3 * countVal 3 xs ≥ xs.length := by
  apply saturated_right_vertices_density xs hvals
  rw [hsum]
  omega

theorem four_omission_vertices_density
    (xs : List Nat) (r : Nat)
    (hvals : ∀ x, x ∈ xs → x = 0 ∨ x = 1 ∨ x = 4)
    (hsum : sumNat xs = 3 * r)
    (hsize : 4 * xs.length = 5 * r) :
    12 * countVal 4 xs ≥ 7 * r := by
  have h := four_omission_vertices_lower_bound xs r hvals hsum
  omega

end Pure45Necessary31
