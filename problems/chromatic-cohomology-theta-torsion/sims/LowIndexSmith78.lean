import Std

namespace LowIndexSmith78

/-- The nonzero Smith diagonal entries of a finitely generated abelian group. -/
structure SmithProfile where
  freeRank : Nat
  diagonal : List Nat
  deriving Repr, DecidableEq

/-- Smith inflation by m: the free rank is unchanged and every nonzero
    diagonal entry is multiplied by m. -/
def inflateProfile (m : Nat) (p : SmithProfile) : SmithProfile :=
  { freeRank := p.freeRank
    diagonal := p.diagonal.map (fun d => m * d) }

/-- If the lower quotient has only unit entries and entries q, its
    Smith-inflation has only entries m and m*q. -/
theorem inflatedFactors_two_levels
    (m q : Nat) (ds : List Nat)
    (h : ∀ d, d ∈ ds → d = 1 ∨ d = q) :
    ∀ e, e ∈ ds.map (fun d => m * d) → e = m ∨ e = m * q := by
  intro e he
  simp only [List.mem_map] at he
  rcases he with ⟨d, hd, rfl⟩
  rcases h d hd with h1 | hq
  · left
    simp [h1]
  · right
    simp [hq]

/-- The exact two-level consequence for m=4, once the lower Smith
    diagonal is known to consist of 1 and 2. -/
theorem d4_two_levels
    (ds : List Nat)
    (h : ∀ d, d ∈ ds → d = 1 ∨ d = 2) :
    ∀ e, e ∈ ds.map (fun d => 4 * d) → e = 4 ∨ e = 8 := by
  intro e he
  exact inflatedFactors_two_levels 4 2 ds h e he

/-- The exact two-level consequence for m=5, once the lower Smith
    diagonal is known to consist of 1 and 3. -/
theorem d5_two_levels
    (ds : List Nat)
    (h : ∀ d, d ∈ ds → d = 1 ∨ d = 3) :
    ∀ e, e ∈ ds.map (fun d => 5 * d) → e = 5 ∨ e = 15 := by
  intro e he
  exact inflatedFactors_two_levels 5 3 ds h e he

/-- Smith inflation preserves the rational rank. -/
theorem inflateProfile_freeRank (m : Nat) (p : SmithProfile) :
    (inflateProfile m p).freeRank = p.freeRank := rfl

end LowIndexSmith78
