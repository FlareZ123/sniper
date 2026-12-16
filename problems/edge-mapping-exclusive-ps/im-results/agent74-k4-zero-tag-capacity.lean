import Std.Tactic.Omega

namespace Agent74K4

/-- Number of zero internal-tag counts among the bad rows. -/
def zeroCount : List Nat → Nat
  | [] => 0
  | j :: js => (if j = 0 then 1 else 0) + zeroCount js

/-- The A62 tag count u = x + sum j. -/
def tagCount (x : Nat) (js : List Nat) : Nat := x + js.sum

/-- The A62 charge c = x + sum max(1,j). -/
def charge (x : Nat) (js : List Nat) : Nat :=
  x + (js.map (fun j => max 1 j)).sum

theorem max_one_eq_if (j : Nat) :
    max 1 j = if j = 0 then 1 else j := by
  by_cases hj : j = 0
  · simp [hj]
  · have hj1 : 1 ≤ j := by omega
    simp [hj, Nat.max_eq_right hj1]

theorem sum_max_eq_sum_add_zeroCount (js : List Nat) :
    (js.map (fun j => max 1 j)).sum = js.sum + zeroCount js := by
  induction js with
  | nil => simp [zeroCount]
  | cons j js ih =>
      by_cases hj : j = 0
      · subst j
        simp [zeroCount, ih, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]
      · have hj1 : 1 ≤ j := by omega
        simp [zeroCount, hj, Nat.max_eq_right hj1, ih, Nat.add_assoc]

theorem charge_eq_tags_add_zeroCount (x : Nat) (js : List Nat) :
    charge x js = tagCount x js + zeroCount js := by
  simp [charge, tagCount, sum_max_eq_sum_add_zeroCount, Nat.add_assoc]

/-- Every light odd recipient (u=2) has at least two zero-tag bad incidences,
because c-u is exactly the number of zero-j rows. -/
theorem r4_zero_rows_ge_two {x : Nat} {js : List Nat}
    (hu : tagCount x js = 2)
    (hc : 4 ≤ charge x js) :
    2 ≤ zeroCount js := by
  rw [charge_eq_tags_add_zeroCount, hu] at hc
  omega

/-- With four bad rows all containing the recipient, x=0 and the two internal
tags are distributed over four rows; at least two rows have j=0. -/
theorem r4_all_sites_bad_frontier {js : List Nat}
    (hu : tagCount 0 js = 2)
    (hc : 4 ≤ charge 0 js) :
    js.sum = 2 ∧ 2 ≤ zeroCount js := by
  have hsum : js.sum = 2 := by simpa [tagCount] using hu
  exact ⟨hsum, r4_zero_rows_ge_two hu hc⟩

/-- In a residual row, the saturated vertices with zero internal tags form
an independent set: either orientation of an edge would be a tag at its
saturated target. -/
theorem zero_tag_vertices_independent
    {V : Type} (adj : V → V → Prop) (arc : V → V → Prop)
    (saturated : V → Prop) (zeroTag : V → Prop)
    (hOrientation : ∀ {v w}, adj v w → arc v w ∨ arc w v)
    (hArcIsTag : ∀ {v w}, saturated v → arc v w → ¬ zeroTag w) :
    ∀ {v w}, adj v w → saturated v → zeroTag v → saturated w → zeroTag w → False := by
  intro v w hadj hvs hvz hws hwz
  rcases hOrientation hadj with h | h
  · exact hArcIsTag hvs h hwz
  · exact hArcIsTag hws h hvz

/-- The (1,1,2) residual rows have independence capacities 1,1,2. -/
theorem light_count_112
    (L z1 z2 z3 : Nat)
    (h1 : z1 ≤ 1) (h2 : z2 ≤ 1) (h3 : z3 ≤ 2)
    (hL : 2 * L ≤ z1 + z2 + z3) : L ≤ 2 := by
  omega

/-- Four unit residual rows each have independence capacity one. -/
theorem light_count_four_units
    (L z1 z2 z3 z4 : Nat)
    (h1 : z1 ≤ 1) (h2 : z2 ≤ 1) (h3 : z3 ≤ 1) (h4 : z4 ≤ 1)
    (hL : 2 * L ≤ z1 + z2 + z3 + z4) : L ≤ 2 := by
  omega

end Agent74K4
