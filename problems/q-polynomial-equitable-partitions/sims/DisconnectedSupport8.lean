import Std

set_option warningAsError true
namespace DisconnectedSupport8

-- Equality of unordered pairs with multiplicity, without any field assumption.
def PairEq {a : Type} (x y u v : a) : Prop :=
  (x = u ∧ y = v) ∨ (x = v ∧ y = u)

theorem pair_cancel {a : Type} (x y z : a) (h : PairEq x y y z) : x = z := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,_⟩
  · exact h1.trans h2
  · exact h1

-- Two consecutive two-step shifts cannot use a crossed matching
-- without identifying the first and third residues.
theorem two_shifts {a : Type} (a1 a2 a3 a4 a5 : a)
    (h1 : PairEq a1 a2 a3 a4) (h2 : PairEq a2 a3 a4 a5) : a1 = a3 := by
  rcases h1 with ⟨h,_⟩ | ⟨h14,h23⟩
  · exact h
  · rcases h2 with ⟨h24,_⟩ | ⟨_,h34⟩
    · exact h14.trans (h24.symm.trans h23)
    · exact h14.trans h34.symm

theorem pair_swap_left {a : Type} (x y u v : a) (h : PairEq x y u v) : PairEq y x u v := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inr ⟨h2,h1⟩
  · exact Or.inl ⟨h2,h1⟩

-- The mixed-prefix lemma supplies the two-step identities for every
-- k in an initial interval, not merely for a sparse set of grades.
theorem alternating_pairs {a : Type} (f : Nat → a) (M : Nat)
    (hm : ∀ i, 1 ≤ i → i ≤ M → f i = f (i+2)) :
    ∀ i, 1 ≤ i → i ≤ M+1 → PairEq (f i) (f (i+1)) (f 1) (f 2) := by
  intro i
  induction i with
  | zero => omega
  | succ i ih =>
    intro hi hib
    by_cases hz : i = 0
    · subst i
      exact Or.inl ⟨rfl,rfl⟩
    · have hstep := hm i (by omega) (by omega)
      have hp := pair_swap_left _ _ _ _ (ih (by omega) (by omega))
      simpa only [Nat.succ_eq_add_one, ← hstep] using hp

theorem adjacent_collapse {a : Type} (f : Nat → a) (M i : Nat)
    (hm : ∀ k, 1 ≤ k → k ≤ M → f k = f (k+2))
    (hi : 1 ≤ i) (hb : i ≤ M+1) (he : f i = f (i+1)) : f 1 = f 2 := by
  rcases alternating_pairs f M hm i hi hb with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact h1.symm.trans (he.trans h2)
  · exact h2.symm.trans (he.symm.trans h1)

-- A coinciding low pair propagates through the mixed prefix and the
-- adjacent equalities supplied by all later sheetwise minimum grades.
theorem collapsed_range {a : Type} (f : Nat → a) (M L : Nat)
    (_hML : M ≤ L)
    (hm : ∀ k, 1 ≤ k → k ≤ M → f k = f (k+2))
    (ht : ∀ k, M < k → k ≤ L → f k = f (k+1))
    (he : f 1 = f 2) : ∀ i, 1 ≤ i → i ≤ max (M+2) (L+1) → f i = f 1 := by
  have hp : ∀ i, 1 ≤ i → i ≤ M+2 → f i = f 1 := by
    intro i hi hib
    by_cases h : i ≤ M+1
    · rcases alternating_pairs f M hm i hi h with ⟨h1,_⟩ | ⟨h1,_⟩
      · exact h1
      · exact h1.trans he.symm
    · have htop : i = M+2 := by omega
      subst i
      rcases alternating_pairs f M hm (M+1) (by omega) (by omega) with ⟨_,h2⟩ | ⟨_,h2⟩
      · exact h2.trans he.symm
      · exact h2
  intro i
  induction i with
  | zero => omega
  | succ i ih =>
    intro hi hib
    by_cases h : i+1 ≤ M+2
    · exact hp (i+1) hi h
    · have htail := ht i (by omega) (by omega)
      exact htail.symm.trans (ih (by omega) (by omega))

-- If the low residues differ, the adjacent-tail cannot exist.
theorem no_tail_when_distinct {a : Type} (f : Nat → a) (M L : Nat)
    (hML : M ≤ L)
    (hm : ∀ k, 1 ≤ k → k ≤ M → f k = f (k+2))
    (ht : ∀ k, M < k → k ≤ L → f k = f (k+1))
    (hne : f 1 ≠ f 2) : L = M := by
  by_cases h : L = M
  · exact h
  · exact False.elim (hne (adjacent_collapse f M (M+1) hm (by omega) (by omega) (ht (M+1) (by omega) (by omega))))

-- Uniform component: all mixed-shifted blocks have the low pair.
theorem mixed_shift_pair {a : Type} (f : Nat → a) (M i : Nat)
    (hm : ∀ k, 1 ≤ k → k ≤ M → f k = f (k+2))
    (hi : 1 ≤ i) (hb : i ≤ M) :
    PairEq (f (i+1)) (f (i+2)) (f 1) (f 2) := by
  exact alternating_pairs f M hm (i+1) (by omega) (by omega)

-- Scalar and pure shifts supply adjacent identities for both labels.
-- Their shifted pair is also the low pair; if the latter were distinct,
-- the first adjacent identity would contradict the mixed prefix.
theorem nonmixed_shift_pair {a : Type} (f : Nat → a) (M L i j : Nat)
    (hML : M ≤ L)
    (hm : ∀ k, 1 ≤ k → k ≤ M → f k = f (k+2))
    (ht : ∀ k, M < k → k ≤ L → f k = f (k+1))
    (hi : 1 ≤ i) (hbi : i ≤ L) (hj : 1 ≤ j) (hbj : j ≤ L)
    (ei : f i = f (i+1)) (_ej : f j = f (j+1)) :
    PairEq (f (i+1)) (f (j+1)) (f 1) (f 2) := by
  by_cases h : f 1 = f 2
  · have hc := collapsed_range f M L hML hm ht h
    exact Or.inl ⟨hc (i+1) (by omega) (by omega), (hc (j+1) (by omega) (by omega)).trans h⟩
  · have hl := no_tail_when_distinct f M L hML hm ht h
    exact False.elim (h (adjacent_collapse f M i hm hi (by omega) ei))

#print axioms pair_cancel
#print axioms two_shifts
#print axioms alternating_pairs
#print axioms adjacent_collapse
#print axioms collapsed_range
#print axioms no_tail_when_distinct
#print axioms mixed_shift_pair
#print axioms nonmixed_shift_pair
end DisconnectedSupport8
