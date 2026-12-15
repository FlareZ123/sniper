import ExactRelations115

namespace NearRelation115
open ExactRelations115
variable {V : Type}

-- The full defect profile includes the chosen majority sign.  It may be
-- nonzero on any coordinates, including the roots of the product.
def defect (xs : List V) (A : V → V → Bool) (x : V → Bool) (c : Bool) (j : V) : Bool :=
  bsum xs (fun i => x i && A i j) ^^ c

theorem bilinear_defect (xs : List V) (A : V → V → Bool) (x y : V → Bool)
    (c : Bool) (hy : even xs y) :
    bilinear xs A x y = bsum xs (fun j => y j && defect xs A x c j) := by
  unfold bilinear
  rw [bsum_fubini]
  have he : bsum xs (fun j => bsum xs (fun i => (x i && y j) && A i j)) =
      bsum xs (fun j => y j && bsum xs (fun i => x i && A i j)) := by
    apply bsum_congr
    intro j _
    rw [← bsum_and]
    apply bsum_congr
    intro i _
    cases (x i) <;> cases (y j) <;> cases (A i j) <;> decide
  rw [he]
  have h : bsum xs (fun j => y j && defect xs A x c j) =
      (bsum xs (fun j => y j && bsum xs (fun i => x i && A i j)) ^^
       bsum xs (fun j => y j && c)) := by
    rw [← bsum_xor]
    apply bsum_congr
    intro j _
    exact and_xor (y j) (bsum xs (fun i => x i && A i j)) c
  rw [h]
  have hz : bsum xs (fun j => y j && c) = false := by
    have hh : bsum xs (fun j => y j && c) = (c && bsum xs y) := by
      simpa [Bool.and_comm] using bsum_and xs c y
    rw [hh, hy]
    simp
  rw [hz]
  simp

-- Quantitative arguments use this exact binary identity: for even masks,
-- an odd intersection is witnessed by a root in the other mask's defect.
theorem intersection_defect_identity [DecidableEq V] (xs : List V) (hn : xs.Nodup)
    (A : V → V → Bool)
    (skew : ∀ i j, (A i j ^^ A j i) = (if i = j then false else true))
    (x y : V → Bool) (cx cy : Bool)
    (ex : even xs x) (ey : even xs y) :
    bsum xs (fun i => x i && y i) =
      (bsum xs (fun i => y i && defect xs A x cx i) ^^
       bsum xs (fun i => x i && defect xs A y cy i)) := by
  rw [← bilinear_defect xs A x y cx ey, ← bilinear_defect xs A y x cy ex]
  have hswap : bilinear xs A y x = bsum xs (fun i => bsum xs (fun j => (x i && y j) && A j i)) := by
    unfold bilinear
    rw [bsum_fubini]
    apply bsum_congr
    intro i _
    apply bsum_congr
    intro j _
    cases (x i) <;> cases (y j) <;> cases (A j i) <;> decide
  rw [hswap]
  unfold bilinear
  rw [← bsum_xor]
  have hcross : bsum xs (fun i => (bsum xs (fun j => (x i && y j) && A i j)) ^^
          (bsum xs (fun j => (x i && y j) && A j i))) =
      bsum xs (fun i => bsum xs (fun j => (x i && y j) && (A i j ^^ A j i))) := by
    apply bsum_congr
    intro i _
    rw [← bsum_xor]
    apply bsum_congr
    intro j _
    exact (and_xor (x i && y j) (A i j) (A j i)).symm
  rw [hcross]
  symm
  apply bsum_congr
  intro i hi
  have h : bsum xs (fun j => (x i && y j) && (A i j ^^ A j i)) =
      ((bsum xs (fun j => x i && y j)) ^^
        bsum xs (fun j => if j = i then x i && y j else false)) := by
    rw [← bsum_xor]
    apply bsum_congr
    intro j _
    rw [skew]
    by_cases he : j = i
    · subst j
      simp
    · have hne : i ≠ j := Ne.symm he
      simp [he, hne]
  rw [h, bsum_and, ey, bsum_delta xs hn i (fun j => x i && y j)]
  simp [hi]

theorem common_defect_support_orthogonal [DecidableEq V] (xs : List V) (hn : xs.Nodup)
    (A : V → V → Bool)
    (skew : ∀ i j, (A i j ^^ A j i) = (if i = j then false else true))
    (x y W : V → Bool) (cx cy : Bool)
    (ex : even xs x) (ey : even xs y)
    (xoutside : ∀ i ∈ xs, W i = true → x i = false)
    (youtside : ∀ i ∈ xs, W i = true → y i = false)
    (xerror : ∀ i ∈ xs, W i = false → defect xs A x cx i = false)
    (yerror : ∀ i ∈ xs, W i = false → defect xs A y cy i = false) :
    bsum xs (fun i => x i && y i) = false := by
  rw [intersection_defect_identity xs hn A skew x y cx cy ex ey]
  have hx : bsum xs (fun i => y i && defect xs A x cx i) = false := by
    rw [← bsum_zero xs]
    apply bsum_congr
    intro i hi
    cases h : W i
    · simp [xerror i hi h]
    · simp [youtside i hi h]
  have hy : bsum xs (fun i => x i && defect xs A y cy i) = false := by
    rw [← bsum_zero xs]
    apply bsum_congr
    intro i hi
    cases h : W i
    · simp [yerror i hi h]
    · simp [xoutside i hi h]
  rw [hx, hy]
  rfl

#print axioms bilinear_defect
#print axioms intersection_defect_identity
#print axioms common_defect_support_orthogonal
end NearRelation115
