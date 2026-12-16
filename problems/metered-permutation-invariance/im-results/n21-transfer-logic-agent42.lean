import Std

namespace MeteredN21

/-!
This file isolates the elementary proof obligations used by the exact first-tail-run
certificate for the n=21, 10-to-11 comparison. The C++ quotient computes the minimum
signed row value over all common physical completions; these lemmas certify the
logical passage from that minimum to every physical row, and the conservative floor
rounding used in the scaled integer transfer. The final Nat lemma records the
strict multiplier comparison in the integer-hazard special case.
-/

/-- Sum of transition multiplicities times terminal margins over feasible transitions. -/
def rowSum : List (Int × Int) → Int
  | [] => 0
  | p :: ps => p.1 * p.2 + rowSum ps

theorem rowSum_nonneg (xs : List (Int × Int))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2) : 0 ≤ rowSum xs := by
  induction xs with
  | nil => simp [rowSum]
  | cons p ps ih =>
      have hp : 0 ≤ p.1 ∧ 0 ≤ p.2 := h p (by simp)
      have hps : ∀ q ∈ ps, 0 ≤ q.1 ∧ 0 ≤ q.2 := by
        intro q hq
        exact h q (by simp [hq])
      simp [rowSum]
      exact Int.add_nonneg (Int.mul_nonneg hp.1 hp.2) (ih hps)

theorem rowSum_pos (xs : List (Int × Int)) (hne : xs ≠ [])
    (h : ∀ p ∈ xs, 0 < p.1 ∧ 0 < p.2) : 0 < rowSum xs := by
  cases xs with
  | nil => contradiction
  | cons p ps =>
      have hp : 0 < p.1 ∧ 0 < p.2 := h p (by simp)
      have hps : ∀ q ∈ ps, 0 ≤ q.1 ∧ 0 ≤ q.2 := by
        intro q hq
        have hq' := h q (by simp [hq])
        exact ⟨Int.le_of_lt hq'.1, Int.le_of_lt hq'.2⟩
      have htail : 0 ≤ rowSum ps := rowSum_nonneg ps hps
      simp [rowSum]
      exact Int.add_pos_of_pos_of_nonneg (Int.mul_pos hp.1 hp.2) htail

/-- Minimum of a nonempty finite list, with zero used only for the empty list. -/
def minList : List Int → Int
  | [] => 0
  | [x] => x
  | x :: y :: xs => min x (minList (y :: xs))

theorem minList_positive_all : ∀ xs : List Int, xs ≠ [] →
    0 < minList xs → ∀ x ∈ xs, 0 < x := by
  intro xs
  induction xs with
  | nil =>
      intro hne
      contradiction
  | cons a xs ih =>
      intro hne hmin x hx
      cases xs with
      | nil =>
          have hmin' : 0 < a := by simpa [minList] using hmin
          have hx' : x = a := by simpa using hx
          simpa [hx'] using hmin'
      | cons b bs =>
          have hmin' : 0 < min a (minList (b :: bs)) := by
            simpa [minList] using hmin
          have ha : 0 < a :=
            Int.lt_of_lt_of_le hmin' (Int.min_le_left a (minList (b :: bs)))
          have htailMin : 0 < minList (b :: bs) :=
            Int.lt_of_lt_of_le hmin' (Int.min_le_right a (minList (b :: bs)))
          have htail := ih (by simp) htailMin
          have hx' : x = a ∨ x ∈ b :: bs := by simpa using hx
          cases hx' with
          | inl heq => simpa [heq] using ha
          | inr hmem => exact htail x hmem

/-- A positive minimum over all common completions certifies every physical completion. -/
theorem commonCompletionMinimum_sound
    (rows : List (List (Int × Int))) (hne : rows ≠ [])
    (hmin : 0 < minList (rows.map rowSum)) :
    ∀ row ∈ rows, 0 < rowSum row := by
  have hrows : ∀ z ∈ rows.map rowSum, 0 < z :=
    minList_positive_all (rows.map rowSum) (by
      intro hnil
      apply hne
      cases rows with
      | nil => rfl
      | cons r rs => simp at hnil) hmin
  intro row hrow
  exact hrows (rowSum row) (List.mem_map.mpr ⟨row, hrow, rfl⟩)

/-- Euclidean floor division is conservative under positive rescaling. -/
theorem floorDiv_lower (x d : Int) (hd : 0 < d) :
    d * (x / d) ≤ x := by
  have hdne : d ≠ 0 := (Int.ne_of_lt hd).symm
  calc
    d * (x / d) = (x / d) * d := Int.mul_comm _ _
    _ ≤ x := Int.ediv_mul_le x hdne

/-- Discrete analogue of the adjacent-count recurrence: a smaller integer hazard
strictly increases the next multiplier. The actual certificate hazards are rational. -/
theorem countStep_strict (n r s x y : Nat)
    (hbase : y ≤ x) (hpos : 0 < y) (hrs : r < s) (hsn : s < n) :
    y * (n - s) < x * (n - r) := by
  have hrn : r < n := Nat.lt_trans hrs hsn
  have hfactor : n - s < n - r := Nat.sub_lt_sub_left hrn hrs
  have hfirst : y * (n - s) < y * (n - r) :=
    Nat.mul_lt_mul_of_pos_left hfactor hpos
  have hsecond : y * (n - r) ≤ x * (n - r) :=
    Nat.mul_le_mul_right (n - r) hbase
  exact Nat.lt_of_lt_of_le hfirst hsecond

end MeteredN21
