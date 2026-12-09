import Std

/-! Symbolic dimension and rank core for C55's paving case.
The ambient linear-algebra realization of `FlatData` is proved in
c55-paving-agent53.md; no field or finite-dimensional-submodule library
is assumed by this core. All geometric premises are explicit hypotheses. -/
namespace Paving53

/-- The restriction of a pairing has rank `p` and kernel dimension `k`.
    A nonzero kernel and at least r-1 independent image directions allow
    the linear construction of an r-space meeting the kernel in a line. -/
theorem circuit_cut_parameters (r h p k : Nat)
    (hr : 1 ≤ r) (_hh : r ≤ h) (hk : 0 < k) (hp : r - 1 ≤ p)
    (_hd : h = p + k) : 1 + (r - 1) = r ∧ 1 ≤ k ∧ r - 1 ≤ p := by
  omega

/-- The patch uses one prescribed zero difference and k independent
    differences in D/(D ∩ D'), with s outside-projection directions. -/
theorem patch_parameters (r h a s : Nat)
    (hr : 3 ≤ r) (hh : r ≤ h) (ha : r - 1 ≤ a)
    (hs : 1 ≤ s) (hs' : s ≤ r - 2) :
    let t := h - s
    let k := r - 1 - s
    1 ≤ k ∧ k + 1 ≤ r - 1 ∧ k + 1 ≤ t ∧
      k ≤ a - s ∧ s + k = r - 1 ∧ r - 1 < h := by
  dsimp
  omega

/-- All data refer to actual hyperplane flats in the analytic realization.
    `pairRank A B` is the rank of the restricted pairing A × B. -/
structure FlatData (F : Type) where
  dim : F → Nat
  meetDim : F → F → Nat
  pairRank : F → F → Nat

variable {F : Type}

/-- For a paving matroid of rank r, every r-space inside a hyperplane
    of dimension >= r is a circuit. The no-singleton-intersection
    condition rules out any restricted pairing of intermediate rank. -/
def NoIntermediate (G : FlatData F) (r : Nat) : Prop :=
  ∀ A B, r ≤ G.dim A →
    r - 1 ≤ G.pairRank A B → G.pairRank A B = G.dim A

/-- Derive the rank jump from kernel dimension and the explicit
    geometric circuit-cut implication. -/
theorem no_intermediate_of_cut (G : FlatData F) (r : Nat)
    (kernelDim : F → F → Nat)
    (hDim : ∀ A B, G.dim A = G.pairRank A B + kernelDim A B)
    (noCut : ∀ A B, r ≤ G.dim A → r - 1 ≤ G.pairRank A B →
      0 < kernelDim A B → False) : NoIntermediate G r := by
  intro A B hA hPair
  have hz : kernelDim A B = 0 := by
    by_cases hz : kernelDim A B = 0
    · exact hz
    · exact False.elim (noCut A B hA hPair (by omega))
  have he := hDim A B
  omega

/-- Maximal dimension forces a high-pairing flat to be another maximal
    graph flat. This uses the rank bound on the second argument. -/
theorem maximal_graph_flat (G : FlatData F) (r : Nat)
    (jump : NoIntermediate G r)
    (rankBound : ∀ A B, G.pairRank A B ≤ G.dim B)
    (H A : F) (hH : r ≤ G.dim H)
    (maxH : ∀ B, G.dim B ≤ G.dim H)
    (high : r - 1 ≤ G.pairRank H A) :
    G.pairRank H A = G.dim H ∧ G.dim A = G.dim H := by
  have hfull := jump H A hH high
  have hb := rankBound H A
  have hm := maxH A
  exact ⟨hfull, by omega⟩

/-- Abstract patch construction: a partial graph of dimension at most r-1
    extends to a hyperplane with high pairing against H. If this flat is
    a maximal graph, it has a nonzero intersection with K^perp and at least
    r-1 independent quotient directions. The geometric proof constructs
    the patch explicitly; the conditional interface prevents treating the
    geometric realization as kernel-checked linear algebra. -/
def Patch (G : FlatData F) (r : Nat) (H K : F) : Prop :=
  ∃ A, r - 1 ≤ G.pairRank H A ∧
    (G.pairRank H A = G.dim H → G.dim A = G.dim H →
       r - 1 ≤ G.pairRank A K ∧ G.pairRank A K < G.dim A)

/-- Key contradiction: an overlapping hyperplane produces a graph patch
    with nonzero kernel and high rank against a second hyperplane. -/
theorem maximal_flat_no_patch (G : FlatData F) (r : Nat)
    (jump : NoIntermediate G r)
    (rankBound : ∀ A B, G.pairRank A B ≤ G.dim B)
    (H K : F) (hH : r ≤ G.dim H)
    (maxH : ∀ B, G.dim B ≤ G.dim H)
    (patch : Patch G r H K) : False := by
  obtain ⟨A, hhigh, hpatch⟩ := patch
  obtain ⟨hfull, hdim⟩ := maximal_graph_flat G r jump rankBound H A hH maxH hhigh
  obtain ⟨hhigh', hproper⟩ := hpatch hfull hdim
  have hA : r ≤ G.dim A := by omega
  have hfull' := jump A K hA hhigh'
  omega

/-- If every oversized maximal flat has an overlapping flat (paving,
    rank >= 3), and that overlap supports the explicit partial graph
    patch, then all hyperplane flats have dimension at most r-1. -/
theorem all_hyperplanes_small (G : FlatData F) (r : Nat)
    (jump : NoIntermediate G r)
    (rankBound : ∀ A B, G.pairRank A B ≤ G.dim B)
    (maxExists : ∀ A, ∃ H, G.dim A ≤ G.dim H ∧ ∀ B, G.dim B ≤ G.dim H)
    (overlap : ∀ H, r ≤ G.dim H → ∃ K, 1 ≤ G.meetDim H K ∧ G.meetDim H K ≤ r - 2)
    (patchRealized : ∀ H K, r ≤ G.dim H → (∀ B, G.dim B ≤ G.dim H) →
       1 ≤ G.meetDim H K → G.meetDim H K ≤ r - 2 → Patch G r H K) :
    ∀ A, G.dim A ≤ r - 1 := by
  intro A
  by_cases hn : G.dim A ≤ r - 1
  · exact hn
  · have hA : r ≤ G.dim A := by omega
    obtain ⟨H, hAH, hMax⟩ := maxExists A
    have hH : r ≤ G.dim H := by omega
    obtain ⟨K, hpos, hsmall⟩ := overlap H hH
    exact False.elim (maximal_flat_no_patch G r jump rankBound H K hH hMax
      (patchRealized H K hH hMax hpos hsmall))

/-- The no-small-circuit conclusion plus paving forces the uniform rank
    function. This is the scalar final step of the analytic proof. -/
theorem uniform_rank_of_no_dependent_rspace (r d x : Nat)
    (_hBound : x ≤ d ∧ x ≤ r)
    (smallIndependent : d < r → x = d)
    (largeSpanning : r ≤ d → x = r) : x = min d r := by
  by_cases h : d < r
  · rw [smallIndependent h, Nat.min_eq_left (by omega)]
  · rw [largeSpanning (by omega), Nat.min_eq_right (by omega)]

#print axioms circuit_cut_parameters
#print axioms patch_parameters
#print axioms no_intermediate_of_cut
#print axioms maximal_graph_flat
#print axioms maximal_flat_no_patch
#print axioms all_hyperplanes_small
#print axioms uniform_rank_of_no_dependent_rspace
end Paving53
