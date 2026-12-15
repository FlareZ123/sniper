import Std

/-- The successive partial sums of positive increments, including the initial value. -/
def palettePrefixes : Int → List Int → List Int
  | b, [] => [b]
  | b, x :: xs => b :: palettePrefixes (b + x) xs

theorem palettePrefixes_lower_bound (b : Int) (xs : List Int)
    (hpos : ∀ x ∈ xs, 0 < x) :
    ∀ y ∈ palettePrefixes b xs, b ≤ y := by
  induction xs generalizing b with
  | nil =>
      intro y hy
      simp [palettePrefixes] at hy
      subst y
      exact Int.le_refl b
  | cons x xs ih =>
      intro y hy
      simp only [palettePrefixes, List.mem_cons] at hy
      rcases hy with h | h
      · subst y
        exact Int.le_refl b
      · have hx : 0 < x := hpos x (by simp)
        have htail : ∀ z ∈ xs, 0 < z := by
          intro z hz
          exact hpos z (by simp [hz])
        have hge := ih (b + x) htail y h
        omega

theorem palettePrefixes_nodup (b : Int) (xs : List Int)
    (hpos : ∀ x ∈ xs, 0 < x) :
    List.Nodup (palettePrefixes b xs) := by
  induction xs generalizing b with
  | nil =>
      simp [palettePrefixes]
  | cons x xs ih =>
      have hx : 0 < x := hpos x (by simp)
      have htail : ∀ z ∈ xs, 0 < z := by
        intro z hz
        exact hpos z (by simp [hz])
      simp only [palettePrefixes, List.nodup_cons]
      constructor
      · intro hy
        have hge := palettePrefixes_lower_bound (b + x) xs htail b hy
        omega
      · exact ih (b + x) htail

theorem palettePrefixes_length (b : Int) (xs : List Int) :
    (palettePrefixes b xs).length = xs.length + 1 := by
  induction xs generalizing b with
  | nil => simp [palettePrefixes]
  | cons x xs ih => simp [palettePrefixes, ih]

def paletteMagnitude (d : Int) : Int := if 0 < d then d else -d

theorem paletteMagnitude_pos (d : Int) (h : d ≠ 0) :
    0 < paletteMagnitude d := by
  unfold paletteMagnitude
  split
  · assumption
  · have hd : d < 0 := by omega
    omega

theorem nonzero_palette_differences_give_chain (b : Int) (xs : List Int)
    (hnz : ∀ x ∈ xs, x ≠ 0) :
    List.Nodup (palettePrefixes b (xs.map paletteMagnitude)) ∧
      (palettePrefixes b (xs.map paletteMagnitude)).length = xs.length + 1 := by
  constructor
  · apply palettePrefixes_nodup
    intro x hx
    rcases List.mem_map.mp hx with ⟨y, hy, rfl⟩
    exact paletteMagnitude_pos y (hnz y hy)
  · rw [palettePrefixes_length, List.length_map]

#print axioms nonzero_palette_differences_give_chain
