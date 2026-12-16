import UnionIntersections13

namespace UnionIntersections13

-- A point in a non-intersection member is in at least two of its maximal intersections.
theorem pointTwoMax {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i : ι) (hp : PairCovered F i) (hD : F i ∉ L) (x : α) (hx : F i x) :
    ∃ A B, MaxIn L (F i) A ∧ MaxIn L (F i) B ∧ A x ∧ B x ∧ A ≠ B := by
  obtain ⟨A,ma,hAx,_⟩ := pairToMax F L closed i hp x x hx hx
  obtain ⟨y,hy,hAy⟩ := properWitness L (F i) A hD ma
  obtain ⟨B,mb,hBx,hBy⟩ := pairToMax F L closed i hp x y hx hy
  exact ⟨A,B,ma,mb,hAx,hBx,fun e => hAy (e.symm ▸ hBy)⟩

-- A maximal intersection missing x can belong to at most one member containing x.
theorem outsideCutUnique {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i j : ι) (M : S α) (hm : MaxIn L (F i) M) (hmj : Sub M (F j))
    (x : α) (hx : ¬ M x) (hix : F i x) (hjx : F j x) : i = j := by
  classical
  apply Classical.byContradiction
  intro hij
  have hI := closed i j hij
  have hIM : Sub (Inter (F i) (F j)) M := hm.2.2 _ hI (fun _ h => h.1)
    (fun y hy => ⟨hm.2.1 y hy, hmj y hy⟩)
  exact hx (hIM x ⟨hix,hjx⟩)

-- Each edge can be split by a point, and the inside side contains two vertices.
theorem splittable {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i : ι) (other : ∃ j, j ≠ i) (hp : PairCovered F i) (hD : F i ∉ L) :
    ∃ x A B C, MaxIn L (F i) A ∧ MaxIn L (F i) B ∧ MaxIn L (F i) C ∧
      ¬ A x ∧ B x ∧ C x ∧ B ≠ C := by
  obtain ⟨j,hji⟩ := other
  obtain ⟨A,hA,hIA,hAD,hmaxA⟩ := listMax L (F i) (Inter (F i) (F j))
    (closed i j (Ne.symm hji)) (fun _ h => h.1)
  have ma : MaxIn L (F i) A := ⟨hA,hAD,hmaxA⟩
  obtain ⟨x,hx,hAx⟩ := properWitness L (F i) A hD ma
  obtain ⟨B,C,mb,mc,hBx,hCx,hbc⟩ := pointTwoMax F L closed i hp hD x hx
  exact ⟨x,A,B,C,ma,mb,mc,hAx,hBx,hCx,hbc⟩

#print axioms pointTwoMax
#print axioms outsideCutUnique
#print axioms splittable
end UnionIntersections13
