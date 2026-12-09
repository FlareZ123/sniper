import Std

namespace LogSpeed49

-- The permutation direct-sum cut at k: both position and value are in
-- the first k entries or both are outside.  For a permutation this is
-- equivalent to its first k values forming {0,...,k-1}.
def SumCut {n : Nat} (p : Fin n → Fin n) (k : Nat) : Prop :=
  0 < k ∧ k < n ∧ ∀ i : Fin n, i.val < k ↔ (p i).val < k

-- A block containing its maximum before its minimum has no internal
-- sum cut.  The bounds a,b are global indices, so this applies directly
-- to the translated components of a direct sum.
theorem inverted_extrema_exclude_internal_cut {n : Nat} (p : Fin n → Fin n)
    (a b k : Nat) (i j : Fin n) (hkL : a < k) (hkR : k < b)
    (hij : i.val < j.val) (hmax : (p i).val = b-1) (hmin : (p j).val = a) :
    ¬ SumCut p k := by
  intro cut
  have h := cut.2.2
  by_cases hi : i.val < k
  · have H := (h i).mp hi
    omega
  · have H := (h j).mpr (by omega)
    omega

theorem inverted_global_extrema_indecomposable {n : Nat} (p : Fin n → Fin n)
    (i j : Fin n) (hij : i.val < j.val)
    (hmax : (p i).val = n-1) (hmin : (p j).val = 0) :
    ∀ k, ¬ SumCut p k := by
  intro k cut
  exact inverted_extrema_exclude_internal_cut p 0 n k i j cut.1 cut.2.1 hij hmax hmin cut

-- If all declared boundaries are cuts and each other proper position
-- lies inside a block with inverted extrema, the cut set is EXACTLY the
-- declared boundary set.  This is the unique-decomposition argument
-- used to avoid polynomial overcounting between different length vectors.
theorem exact_sum_boundaries {n : Nat} (p : Fin n → Fin n) (B : Nat → Prop)
    (declared : ∀ k, B k → SumCut p k)
    (witness : ∀ k, 0 < k → k < n → ¬ B k →
       ∃ (a b : Nat) (i j : Fin n), a < k ∧ k < b ∧ i.val < j.val ∧
          (p i).val = b-1 ∧ (p j).val = a) :
    ∀ k, SumCut p k ↔ B k := by
  intro k
  constructor
  · intro cut
    by_cases hb : B k
    · exact hb
    · exfalso
      obtain ⟨a,b,i,j,h1,h2,h3,h4,h5⟩ := witness k cut.1 cut.2.1 hb
      exact inverted_extrema_exclude_internal_cut p a b k i j h1 h2 h3 h4 h5 cut
  · exact declared k

-- Every ascent of a decreasing-block permutation must be a cut (and
-- vice versa for forced descents of increasing blocks).  Once the
-- forced breaks already use all d-1 available slots, no extra cut or
-- empty block is possible.  This set-theoretic lemma does not assume
-- the competing representation is canonical.
theorem forced_boundaries_exact {B C : List Nat}
    (nodupB : B.Nodup) (contained : B ⊆ C) (bound : C.length ≤ B.length) :
    ∀ x, x ∈ B ↔ x ∈ C := by
  intro x
  constructor
  · intro hx; exact contained hx
  · intro hC
    by_cases hB : x ∈ B
    · exact hB
    · exfalso
      have hnd : (x::B).Nodup := List.nodup_cons.mpr ⟨hB,nodupB⟩
      have hsub : x::B ⊆ C := by
        intro y hy
        rcases List.mem_cons.mp hy with h | h
        · simpa [h] using hC
        · exact contained h
      have H := hnd.length_le_of_subset hsub
      simp at H
      omega

-- A strictly monotone pattern taking at most one point from each of m
-- opposite-direction segments can have length at most m.  The labels
-- are the segment identifiers, all in [0,m).
theorem opposite_segment_capacity (m : Nat) (labels : List Nat)
    (distinct : labels.Nodup) (bounded : ∀ x ∈ labels, x < m) :
    labels.length ≤ m := by
  have hs : labels ⊆ List.range m := by
    intro x hx
    exact List.mem_range.mpr (bounded x hx)
  simpa using distinct.length_le_of_subset hs

-- Complete the first r-1 block lengths by the last length.  The sum
-- and recovery identities justify independent choices in a box inside
-- the simplex without collision of the resulting compositions.
def completeLengths (n : Nat) (xs : List Nat) : List Nat := xs ++ [n-xs.sum]

theorem completeLengths_sum (n : Nat) (xs : List Nat) (h : xs.sum ≤ n) :
    (completeLengths n xs).sum = n := by
  simp [completeLengths, List.sum_append]
  omega

theorem completeLengths_length (n : Nat) (xs : List Nat) :
    (completeLengths n xs).length = xs.length+1 := by
  simp [completeLengths]

theorem completeLengths_injective (n : Nat) {xs ys : List Nat}
    (h : completeLengths n xs = completeLengths n ys) : xs = ys := by
  have hl := congrArg List.length h
  simp [completeLengths] at hl
  have htake := congrArg (List.take xs.length) h
  simp [completeLengths, ← hl] at htake
  exact htake

#print axioms inverted_extrema_exclude_internal_cut
#print axioms inverted_global_extrema_indecomposable
#print axioms exact_sum_boundaries
#print axioms forced_boundaries_exact
#print axioms opposite_segment_capacity
#print axioms completeLengths_sum
#print axioms completeLengths_length
#print axioms completeLengths_injective
end LogSpeed49
