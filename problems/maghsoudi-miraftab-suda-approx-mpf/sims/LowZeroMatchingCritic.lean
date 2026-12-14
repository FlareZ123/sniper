import Lean

set_option autoImplicit false

/-!
The genuinely new matrix step of the low-zero degree-sum obstruction.

`corrected B f u z i j` is the (i,j) entry of B times the permutation
matrix of a matching involution f, plus a correction supported on row u.
Symmetry of this corrected matrix, the zero diagonal of B, and z u = 0
force the entire correction to vanish. Consequently f conjugates B to
itself and preserves every finite row sum.

The theorem does NOT assume correction vanishing or conjugacy. The finite
row-sum theorem uses the complete list `List.finRange n`, whose invariance
under f is proved from involutivity. There is no `sorry`, `native_decide`,
external checker, extra axiom, or abstract degree-preservation premise.
-/

namespace LowZeroMatchingCritic

universe v

def corrected {V : Type v} [DecidableEq V]
    (B : V → V → Nat) (f : V → V) (u : V) (z : V → Nat)
    (i j : V) : Nat :=
  B i (f j) + if i = u then z j else 0

theorem matching_row_correction
    {V : Type v} [DecidableEq V]
    (B : V → V → Nat) (f : V → V) (u : V) (z : V → Nat)
    (hf : ∀ i, f (f i) = i)
    (hfix : ∀ i, f i ≠ i)
    (hB : ∀ i j, B i j = B j i)
    (hdiag : ∀ i, B i i = 0)
    (hzu : z u = 0)
    (hs : ∀ i j, corrected B f u z i j = corrected B f u z j i) :
    (∀ y, z y = 0) ∧ (∀ i j, B (f i) (f j) = B i j) := by
  have hzero : ∀ y, z y = 0 := by
    intro y
    by_cases hy : y = u
    · subst y
      exact hzu
    by_cases hyf : y = f u
    · subst y
      have h := hs u (f u)
      simpa [corrected, hf u, hfix u, hdiag] using h
    have hfy : f y ≠ u := by
      intro he
      apply hyf
      calc
        y = f (f y) := (hf y).symm
        _ = f u := congrArg f he
    have hp : B (f u) y = B (f y) u := by
      have h := hs (f u) (f y)
      simpa [corrected, hf, hfix u, hfy] using h
    have hcross : B u (f y) + z y = B y (f u) := by
      have h := hs u y
      simpa [corrected, hy] using h
    have hbase : B u (f y) = B y (f u) := by
      calc
        B u (f y) = B (f y) u := hB u (f y)
        _ = B (f u) y := hp.symm
        _ = B y (f u) := hB (f u) y
    omega
  refine ⟨hzero, ?_⟩
  have hcomm : ∀ i j, B i (f j) = B j (f i) := by
    intro i j
    have h := hs i j
    simpa [corrected, hzero] using h
  intro i j
  calc
    B (f i) (f j) = B j (f (f i)) := hcomm (f i) j
    _ = B j i := by rw [hf i]
    _ = B i j := hB j i

def rowSum {V : Type v} (B : V → V → Nat) (i : V) : List V → Nat
  | [] => 0
  | j :: js => B i j + rowSum B i js

theorem rowSum_perm
    {V : Type v} (B : V → V → Nat) (i : V)
    {xs ys : List V} (h : List.Perm xs ys) :
    rowSum B i xs = rowSum B i ys := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp only [rowSum, ih]
  | swap a b xs => simp only [rowSum]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem rowSum_map_conjugacy
    {V : Type v} (B : V → V → Nat) (f : V → V)
    (hconj : ∀ i j, B (f i) (f j) = B i j)
    (i : V) (xs : List V) :
    rowSum B (f i) (xs.map f) = rowSum B i xs := by
  induction xs with
  | nil => rfl
  | cons j xs ih => simp only [List.map_cons, rowSum, hconj, ih]

theorem finRange_nodup (n : Nat) : (List.finRange n).Nodup := by
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  have hv := congrArg (fun x : Fin n => x.val) he
  simpa using hv

theorem involution_finRange_perm
    {n : Nat} (f : Fin n → Fin n) (hf : ∀ i, f (f i) = i) :
    List.Perm ((List.finRange n).map f) (List.finRange n) := by
  have hinj : ∀ i j, f i = f j → i = j := by
    intro i j he
    calc
      i = f (f i) := (hf i).symm
      _ = f (f j) := congrArg f he
      _ = j := hf j
  have hm : ((List.finRange n).map f).Nodup := by
    exact List.Pairwise.map f
      (fun a b hab he => hab (hinj a b he)) (finRange_nodup n)
  apply (List.perm_ext_iff_of_nodup hm (finRange_nodup n)).mpr
  intro a
  constructor
  · intro _
    exact List.mem_finRange a
  · intro _
    exact List.mem_map.mpr ⟨f a, List.mem_finRange (f a), hf a⟩

def degree {n : Nat} (B : Fin n → Fin n → Nat) (i : Fin n) : Nat :=
  rowSum B i (List.finRange n)

theorem matching_preserves_finite_degree
    {n : Nat}
    (B : Fin n → Fin n → Nat) (f : Fin n → Fin n)
    (u : Fin n) (z : Fin n → Nat)
    (hf : ∀ i, f (f i) = i)
    (hfix : ∀ i, f i ≠ i)
    (hB : ∀ i j, B i j = B j i)
    (hdiag : ∀ i, B i i = 0)
    (hzu : z u = 0)
    (hs : ∀ i j, corrected B f u z i j = corrected B f u z j i)
    (i : Fin n) : degree B (f i) = degree B i := by
  have hconj := (matching_row_correction B f u z hf hfix hB hdiag hzu hs).2
  have hp := involution_finRange_perm f hf
  change rowSum B (f i) (List.finRange n) = rowSum B i (List.finRange n)
  calc
    rowSum B (f i) (List.finRange n)
        = rowSum B (f i) ((List.finRange n).map f) := (rowSum_perm B (f i) hp).symm
    _ = rowSum B i (List.finRange n) := rowSum_map_conjugacy B f hconj i _

/-- The actual finite-degree contradiction at the exceptional matching pair.
The row-correction and symmetry hypotheses are unchanged; degree invariance
is derived above and is not an assumption of this statement. -/
theorem matching_degree_drop_impossible
    {n : Nat}
    (B : Fin n → Fin n → Nat) (f : Fin n → Fin n)
    (u : Fin n) (z : Fin n → Nat)
    (hf : ∀ i, f (f i) = i)
    (hfix : ∀ i, f i ≠ i)
    (hB : ∀ i j, B i j = B j i)
    (hdiag : ∀ i, B i i = 0)
    (hzu : z u = 0)
    (hs : ∀ i j, corrected B f u z i j = corrected B f u z j i)
    (t m : Nat) (hm : 0 < m)
    (hdu : degree B u + m = t)
    (hmate : degree B (f u) = t) : False := by
  have hp := matching_preserves_finite_degree B f u z hf hfix hB hdiag hzu hs u
  omega

end LowZeroMatchingCritic

#print axioms LowZeroMatchingCritic.matching_row_correction
#print axioms LowZeroMatchingCritic.involution_finRange_perm
#print axioms LowZeroMatchingCritic.matching_preserves_finite_degree
#print axioms LowZeroMatchingCritic.matching_degree_drop_impossible
