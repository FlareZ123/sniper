import Std

/-! A necessary dual-side structure for the pure (4,5)-biregular factor problem.
If each right vertex keeps exactly two of its five incidences, then the omitted
incidences have right degree three and left degree in {0,1,4}.  The number of
left vertices omitted four times is consequently at least 7/12 of the right
side size when 4|L|=5|R|.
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

/-- If 4|L|=5|R|, at least 7|R|/12 left vertices are omitted four times. -/
theorem four_omission_vertices_density
    (xs : List Nat) (r : Nat)
    (hvals : ∀ x, x ∈ xs → x = 0 ∨ x = 1 ∨ x = 4)
    (hsum : sumNat xs = 3 * r)
    (hsize : 4 * xs.length = 5 * r) :
    12 * countVal 4 xs ≥ 7 * r := by
  have h := four_omission_vertices_lower_bound xs r hvals hsum
  omega

end Pure45Necessary31
