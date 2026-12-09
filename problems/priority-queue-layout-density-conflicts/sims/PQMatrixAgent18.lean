import Std
namespace PQMatrix
abbrev Cell := Nat × Nat

def diag (x : Cell) : Nat := x.1+x.2
def inRect (t R : Nat) (x : Cell) : Prop := x.1 < t ∧ x.2 < R

def earlier (xs : List Cell) (x : Cell) : List Cell :=
  xs.filter (fun y => diag y == diag x && decide (y.1 < x.1))
def onDiag (xs : List Cell) (d : Nat) : List Cell := xs.filter (fun y => diag y == d)
def rank (xs : List Cell) (x : Cell) : Nat := (earlier xs x).length

theorem mem_earlier {xs : List Cell} {x y : Cell} : y ∈ earlier xs x ↔ y ∈ xs ∧ diag y = diag x ∧ y.1 < x.1 := by
  simp [earlier]
theorem mem_onDiag {xs : List Cell} {d : Nat} {y : Cell} : y ∈ onDiag xs d ↔ y ∈ xs ∧ diag y = d := by
  simp [onDiag]

theorem rank_lt_diag_length (xs : List Cell) (x : Cell) (hn : xs.Nodup) (hx : x ∈ xs) :
    rank xs x < (onDiag xs (diag x)).length := by
  have hn' : (x :: earlier xs x).Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, ?_⟩
    · intro h
      have hh := mem_earlier.mp h
      omega
    · exact hn.filter _
  have hsub : x :: earlier xs x ⊆ onDiag xs (diag x) := by
    intro y hy
    rcases List.mem_cons.mp hy with h | h
    · subst y
      exact mem_onDiag.mpr ⟨hx, rfl⟩
    · have h' := mem_earlier.mp h
      exact mem_onDiag.mpr ⟨h'.1, h'.2.1⟩
  have hlen := hn'.length_le_of_subset hsub
  simp [rank] at *
  omega

theorem rank_strict (xs : List Cell) (x y : Cell) (hn : xs.Nodup) (hx : x ∈ xs)
    (hd : diag x = diag y) (hi : x.1 < y.1) : rank xs x < rank xs y := by
  have hn' : (x :: earlier xs x).Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, hn.filter _⟩
    intro h
    have hh := mem_earlier.mp h
    omega
  have hsub : x :: earlier xs x ⊆ earlier xs y := by
    intro z hz
    rcases List.mem_cons.mp hz with h | h
    · subst z
      exact mem_earlier.mpr ⟨hx,hd,hi⟩
    · have h' := mem_earlier.mp h
      exact mem_earlier.mpr ⟨h'.1, h'.2.1.trans hd, by omega⟩
  have hlen := hn'.length_le_of_subset hsub
  simp [rank] at *
  omega

def firstRow (R d : Nat) := d+1-R

theorem rank_le_row (xs : List Cell) (x : Cell) (R : Nat) (hn : xs.Nodup)
    (hr : ∀ y ∈ xs, y.2 < R) : rank xs x ≤ x.1 - firstRow R (diag x) := by
  let ys := earlier xs x
  have hn' : ys.Nodup := hn.filter _
  have hm : (ys.map Prod.fst).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    apply List.Pairwise.imp_of_mem ?_ hn'
    intro a b ha hb hab heq
    have hda := (mem_earlier.mp ha).2.1
    have hdb := (mem_earlier.mp hb).2.1
    unfold diag at hda hdb
    apply hab
    exact Prod.ext heq (by omega)
  have hsub : ys.map Prod.fst ⊆ List.range' (firstRow R (diag x)) (x.1 - firstRow R (diag x)) := by
    intro a ha
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp ha
    have h := mem_earlier.mp hy
    have hj := hr y h.1
    unfold diag at h
    unfold firstRow diag
    rw [List.mem_range'_1]
    omega
  have hlen := hm.length_le_of_subset hsub
  simpa [rank,ys] using hlen

def shift (xs : List Cell) (R : Nat) (x : Cell) : Cell :=
  let i := firstRow R (diag x) + rank xs x
  (i, diag x - i)

theorem shift_diag (xs : List Cell) (x : Cell) (R : Nat) (hn : xs.Nodup) (hx : x ∈ xs)
    (hr : ∀ y ∈ xs, y.2 < R) : diag (shift xs R x) = diag x := by
  have hb := rank_le_row xs x R hn hr
  have hj := hr x hx
  unfold firstRow diag at hb
  have h : x.1+x.2+1-R + rank xs x ≤ x.1+x.2 := by omega
  simp only [shift, diag, firstRow]
  omega

theorem shift_injective (xs : List Cell) (R : Nat) (hn : xs.Nodup)
    (hr : ∀ y ∈ xs, y.2 < R) (x y : Cell) (hx : x ∈ xs) (hy : y ∈ xs)
    (he : shift xs R x = shift xs R y) : x = y := by
  have hd : diag x = diag y := by rw [← shift_diag xs x R hn hx hr, he, shift_diag xs y R hn hy hr]
  have hi := congrArg Prod.fst he
  simp [shift,hd] at hi
  have hrow : x.1 = y.1 := by
    by_cases h : x.1 < y.1
    · have hh := rank_strict xs x y hn hx hd h
      omega
    · by_cases h' : y.1 < x.1
      · have hh := rank_strict xs y x hn hy hd.symm h'
        omega
      · omega
  unfold diag at hd
  exact Prod.ext hrow (by omega)

theorem shift_in_border (xs : List Cell) (t R k : Nat) (hn : xs.Nodup)
    (hr : ∀ y ∈ xs, inRect t R y) (hc : ∀ d, (onDiag xs d).length ≤ k)
    (x : Cell) (hx : x ∈ xs) :
    inRect t R (shift xs R x) ∧ ((shift xs R x).1 < k ∨ R-k ≤ (shift xs R x).2) := by
  have h := hr x hx
  have hrank := rank_le_row xs x R hn (fun y hy => (hr y hy).2)
  have hlen := rank_lt_diag_length xs x hn hx
  have hcap := hc (diag x)
  have hlt : rank xs x < k := by omega
  simp only [shift, inRect, firstRow, diag] at *
  omega

-- All rectangle cells, not assumed disjoint for counting: subset injection
-- only needs an upper bound on the length of this enumeration.
def box (i0 t j0 R : Nat) : List Cell :=
  (List.range' i0 t).flatMap (fun i => (List.range' j0 R).map (fun j => (i,j)))

theorem mem_box (i0 t j0 R : Nat) (x : Cell) : x ∈ box i0 t j0 R ↔
    i0 ≤ x.1 ∧ x.1 < i0+t ∧ j0 ≤ x.2 ∧ x.2 < j0+R := by
  unfold box
  simp only [List.mem_flatMap, List.mem_map, List.mem_range'_1]
  constructor
  · rintro ⟨i,hi,j,hj,h⟩
    rcases h with ⟨⟩
    omega
  · intro h
    exact ⟨x.1, ⟨h.1,h.2.1⟩, x.2, ⟨h.2.2.1,h.2.2.2⟩, rfl⟩

theorem length_box (i0 t j0 R : Nat) : (box i0 t j0 R).length = t*R := by
  unfold box
  rw [List.length_flatMap]
  simp
  induction t generalizing i0 with
  | zero => simp
  | succ t ih =>
    rw [List.range'_succ, List.map_cons, List.sum_cons, ih]
    rw [Nat.add_mul, Nat.one_mul]
    omega

-- The literal matrix bound for arbitrary distinct occupied cells.
theorem rectangular_chain_bound (xs : List Cell) (t R k : Nat) (hn : xs.Nodup)
    (hr : ∀ y ∈ xs, inRect t R y) (hc : ∀ d, (onDiag xs d).length ≤ k)
    (ht : k ≤ t) (hR : k ≤ R) : xs.length ≤ k*(t+R-k) := by
  let ys := xs.map (shift xs R)
  have hny : ys.Nodup := by
    unfold ys
    rw [List.Nodup, List.pairwise_map]
    apply List.Pairwise.imp_of_mem ?_ hn
    intro a b ha hb hab he
    exact hab (shift_injective xs R hn (fun y hy => (hr y hy).2) a b ha hb he)
  let border := box 0 k 0 R ++ box k (t-k) (R-k) k
  have hsub : ys ⊆ border := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    have h := shift_in_border xs t R k hn hr hc x hx
    unfold inRect at h
    simp only [border, List.mem_append, mem_box]
    omega
  have hlen := hny.length_le_of_subset hsub
  simp [ys,border,length_box] at hlen
  have ht' : t-k+k=t := by omega
  have hr' : t+R-k=(t-k)+R := by omega
  rw [hr', Nat.mul_add, Nat.mul_comm k (t-k)]
  omega

def Descending (a b : Cell) : Prop := a.1 < b.1 ∧ b.2 < a.2

-- The antecedent now literally forbids descending occupied chains, not merely
-- large diagonals. The chain may be in any list order (it is not restricted
-- to being a subsequence of the original enumeration).
theorem matrix_bound_from_chains (xs : List Cell) (t R k : Nat) (hn : xs.Nodup)
    (hr : ∀ y ∈ xs, inRect t R y)
    (hc : ∀ ys : List Cell, ys ⊆ xs → ys.Pairwise Descending → ys.length ≤ k)
    (ht : k ≤ t) (hR : k ≤ R) : xs.length ≤ k*(t+R-k) := by
  apply rectangular_chain_bound xs t R k hn hr ?_ ht hR
  intro d
  let ds := onDiag xs d
  let ys := ds.mergeSort (fun a b : Cell => decide (a.1 ≤ b.1))
  have hp := List.mergeSort_perm ds (fun a b : Cell => decide (a.1 ≤ b.1))
  have hnd : ys.Nodup := hp.symm.nodup (hn.filter _)
  have hs : ys.Pairwise (fun a b : Cell => decide (a.1 ≤ b.1)) := by
    apply List.pairwise_mergeSort
    · intro a b c
      simp; omega
    · intro a b
      simp; omega
  have hsub : ys ⊆ xs := by
    intro a ha
    exact (mem_onDiag.mp (hp.mem_iff.mp ha)).1
  have hpair : ys.Pairwise Descending := by
    apply List.Pairwise.imp_of_mem ?_ (hs.and hnd)
    intro a b ha hb h
    have hda := (mem_onDiag.mp (hp.mem_iff.mp ha)).2
    have hdb := (mem_onDiag.mp (hp.mem_iff.mp hb)).2
    have hle : a.1 ≤ b.1 := by simpa using h.1
    have hneq := h.2
    unfold diag at hda hdb
    unfold Descending
    have hlt : a.1 < b.1 := by
      by_cases hh : a.1 = b.1
      · exact False.elim (hneq (Prod.ext hh (by omega)))
      · omega
    omega
  have hcap := hc ys hsub hpair
  simpa [ys,ds] using hcap

#print axioms rectangular_chain_bound
#print axioms matrix_bound_from_chains
end PQMatrix
