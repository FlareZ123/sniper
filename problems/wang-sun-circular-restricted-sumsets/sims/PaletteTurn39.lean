import Std

/-- All subset sums of a list of integer increments. -/
def paletteSubsetSums : List Int → List Int
  | [] => [0]
  | x :: xs => paletteSubsetSums xs ++ (paletteSubsetSums xs).map (fun s => s + x)

/-- Sum of all negative increments; these are the initial choices before toggling. -/
def paletteNegativeBase : List Int → Int
  | [] => 0
  | x :: xs => (if x < 0 then x else 0) + paletteNegativeBase xs

/-- Positive magnitude of an integer increment. -/
def paletteMagnitude (d : Int) : Int := if 0 < d then d else -d

/-- Prefix sums of positive increments, including the initial value. -/
def palettePrefixes : Int → List Int → List Int
  | b, [] => [b]
  | b, x :: xs => b :: palettePrefixes (b + x) xs

theorem paletteNegativeBase_mem_subsetSums (xs : List Int) :
    paletteNegativeBase xs ∈ paletteSubsetSums xs := by
  induction xs with
  | nil => simp [paletteNegativeBase, paletteSubsetSums]
  | cons x xs ih =>
      by_cases hx : x < 0
      · simp only [paletteNegativeBase, paletteSubsetSums, hx]
        apply List.mem_append.mpr
        right
        apply List.mem_map.mpr
        refine ⟨paletteNegativeBase xs, ih, ?_⟩
        omega
      · simp only [paletteNegativeBase, paletteSubsetSums, hx]
        exact List.mem_append.mpr (Or.inl ih)

theorem palettePrefixes_shift (b x : Int) (xs : List Int) :
    palettePrefixes (b + x) xs =
      (palettePrefixes b xs).map (fun y => y + x) := by
  induction xs generalizing b with
  | nil => simp [palettePrefixes]
  | cons a xs ih =>
      simp only [palettePrefixes, List.map_cons]
      congr 1
      · omega
      · have h := ih (b + a)
        convert h using 1 <;> omega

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
  | nil => simp [palettePrefixes]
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

theorem paletteMagnitude_pos (d : Int) (h : d ≠ 0) :
    0 < paletteMagnitude d := by
  unfold paletteMagnitude
  split
  · assumption
  · have hd : d < 0 := by omega
    omega

theorem palettePrefixes_mem_subsetSums (xs : List Int)
    (hnz : ∀ x ∈ xs, x ≠ 0) :
    ∀ y ∈ palettePrefixes (paletteNegativeBase xs) (xs.map paletteMagnitude),
      y ∈ paletteSubsetSums xs := by
  induction xs with
  | nil =>
      intro y hy
      simp [palettePrefixes, paletteNegativeBase, paletteMagnitude, paletteSubsetSums] at hy ⊢
      simpa [hy]
  | cons x xs ih =>
      intro y hy
      simp only [palettePrefixes, List.mem_cons] at hy
      rcases hy with hy | hy
      · subst y
        exact paletteNegativeBase_mem_subsetSums (x :: xs)
      · have hx0 : x ≠ 0 := hnz x (by simp)
        have htail : ∀ z ∈ xs, z ≠ 0 := by
          intro z hz
          exact hnz z (by simp [hz])
        by_cases hx : x < 0
        · have hmag : paletteMagnitude x = -x := by simp [paletteMagnitude, hx]
          have hsum : paletteNegativeBase (x :: xs) + paletteMagnitude x = paletteNegativeBase xs := by
            simp [paletteNegativeBase, hx, hmag]
          rw [hsum] at hy
          exact ih htail y hy
        · have hpos : 0 < x := by omega
          have hmag : paletteMagnitude x = x := by simp [paletteMagnitude, hpos]
          have hsum : paletteNegativeBase (x :: xs) + paletteMagnitude x = paletteNegativeBase xs + x := by
            simp [paletteNegativeBase, hx, hmag]
          rw [hsum] at hy
          rw [palettePrefixes_shift] at hy
          rcases List.mem_map.mp hy with ⟨z, hz, hzy⟩
          have hsub := ih htail z hz
          have heq : y = z + x := by omega
          simp [paletteSubsetSums, hsub, heq]

/-- The signed subset sums of E nonzero integer increments contain E+1 distinct values. -/
theorem nonzero_palette_differences_give_chain (xs : List Int)
    (hnz : ∀ x ∈ xs, x ≠ 0) :
    ∃ ys : List Int,
      ys.Nodup ∧ ys.length = xs.length + 1 ∧
      ∀ y ∈ ys, y ∈ paletteSubsetSums xs := by
  refine ⟨palettePrefixes (paletteNegativeBase xs) (xs.map paletteMagnitude), ?_, ?_, ?_⟩
  · apply palettePrefixes_nodup
    intro x hx
    rcases List.mem_map.mp hx with ⟨y, hy, rfl⟩
    exact paletteMagnitude_pos y (hnz y hy)
  · rw [palettePrefixes_length, List.length_map]
  · exact palettePrefixes_mem_subsetSums xs hnz

#print axioms nonzero_palette_differences_give_chain
