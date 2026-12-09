import Std

/-- The univariate algebraic factor vanishes at each listed integer root. -/
def rootProduct (roots : List Int) (x : Int) : Int :=
  roots.foldr (fun t acc => (t - x) * acc) 1

theorem rootProduct_zero_of_mem {roots : List Int} {t : Int}
    (h : t ∈ roots) : rootProduct roots t = 0 := by
  induction roots with
  | nil => simp at h
  | cons a rest ih =>
      simp only [List.mem_cons] at h
      simp only [rootProduct, List.foldr_cons]
      rcases h with hEq | hRest
      · subst t
        simp
      · change (a - t) * rootProduct rest t = 0
        rw [ih hRest]
        simp

/-- Product over selected coordinates of their univariate root products. -/
def coordinateProduct {d : Nat} (coords : List (Fin d))
    (roots : Fin d → List Int) (x : Fin d → Int) : Int :=
  coords.foldr (fun i acc => rootProduct (roots i) (x i) * acc) 1

theorem coordinateProduct_zero_of_coordinate_root {d : Nat}
    {coords : List (Fin d)} {roots : Fin d → List Int} {x : Fin d → Int}
    {i : Fin d} (hi : i ∈ coords) (hr : x i ∈ roots i) :
    coordinateProduct coords roots x = 0 := by
  induction coords with
  | nil => simp at hi
  | cons j rest ih =>
      simp only [List.mem_cons] at hi
      simp only [coordinateProduct, List.foldr_cons]
      rcases hi with hEq | hTail
      · subst j
        simp [rootProduct_zero_of_mem hr]
      · have hz := ih hTail
        change rootProduct (roots j) (x j) * coordinateProduct rest roots x = 0
        rw [hz]
        simp

/-- If every nonzero coordinate is included among its coordinate roots,
then the multivariate product vanishes at every nonzero lattice vector. -/
theorem coordinateProduct_zero_of_nonzero {d : Nat}
    {coords : List (Fin d)} (hcover : ∀ i : Fin d, i ∈ coords)
    {roots : Fin d → List Int} {x : Fin d → Int}
    (hnz : ∃ i : Fin d, x i ≠ 0)
    (hroot : ∀ i : Fin d, i ∈ coords → x i ≠ 0 → x i ∈ roots i) :
    coordinateProduct coords roots x = 0 := by
  obtain ⟨i, hxi⟩ := hnz
  exact coordinateProduct_zero_of_coordinate_root (hcover i) (hroot i (hcover i) hxi)

/-- Coordinate roots obtained from a finite list of nonzero lattice offsets. -/
def rootsFromPoints {d : Nat} (points : List (Fin d → Int)) (i : Fin d) : List Int :=
  (points.filter (fun b => b i != 0)).map (fun b => b i)

theorem mem_rootsFromPoints {d : Nat} {points : List (Fin d → Int)}
    {b : Fin d → Int} (hb : b ∈ points) {i : Fin d} (hbi : b i ≠ 0) :
    b i ∈ rootsFromPoints points i := by
  unfold rootsFromPoints
  apply List.mem_map.mpr
  refine ⟨b, ?_, rfl⟩
  simp [hb, hbi]

theorem coordinateProduct_zero_of_point {d : Nat}
    {coords : List (Fin d)} (hcover : ∀ i : Fin d, i ∈ coords)
    {points : List (Fin d → Int)} {b : Fin d → Int}
    (hb : b ∈ points) (hnz : ∃ i : Fin d, b i ≠ 0) :
    coordinateProduct coords (rootsFromPoints points) b = 0 := by
  obtain ⟨i, hbi⟩ := hnz
  exact coordinateProduct_zero_of_coordinate_root (hcover i)
    (mem_rootsFromPoints hb hbi)
