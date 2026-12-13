import Std

namespace RootedCut23

-- A complete-graph cut is exactly the disagreement of the two side labels.
def cut {V : Type} (c : V → Bool) (u v : V) : Bool := c u ^^ c v

private theorem xor_true_of_ne {a b : Bool} (h : a ≠ b) : a ^^ b = true := by
  cases a <;> cases b <;> simp_all

-- Every vertex of a nonconstant complete-graph cut is incident to an edge.
theorem touches {V : Type} (c : V → Bool)
    (h : ∃ a b, c a ≠ c b) (u : V) : ∃ v, cut c u v = true := by
  obtain ⟨a,b,hab⟩ := h
  by_cases hu : c u = c a
  · exact ⟨b, xor_true_of_ne (by rw [hu]; exact hab)⟩
  · exact ⟨a, xor_true_of_ne hu⟩

-- The nonempty cut graph has diameter at most two.
theorem connected_two_step {V : Type} (c : V → Bool)
    (h : ∃ a b, c a ≠ c b) (u v : V) :
    cut c u v = true ∨ ∃ w, cut c u w = true ∧ cut c w v = true := by
  by_cases huv : c u = c v
  · obtain ⟨w, hw⟩ := touches c h u
    right
    refine ⟨w,hw,?_⟩
    unfold cut at *
    rw [← huv, Bool.xor_comm]
    exact hw
  · exact Or.inl (xor_true_of_ne huv)

-- Fix one exterior vertex, with color false. Star coordinates determine every
-- normalized coloring, even after deleting all root-root edges.
theorem star_recovers {V : Type} (c d : V → Bool) (u0 : V)
    (hc : c u0 = false) (hd : d u0 = false)
    (h : ∀ v, cut c u0 v = cut d u0 v) : c = d := by
  funext v
  simpa [cut, hc, hd] using h v

-- For a cut using an exterior-exterior edge, EVERY root vertex has at least
-- one crossing root-exterior edge; distinct root sets therefore cannot have
-- identical full exterior-coordinate supports.
theorem mixed_touches_root {R U : Type} (c : Sum R U → Bool)
    (h : ∃ a b : U, c (.inr a) ≠ c (.inr b)) (r : R) :
    ∃ u : U, cut c (.inl r) (.inr u) = true := by
  obtain ⟨a,b,hab⟩ := h
  by_cases hr : c (.inl r) = c (.inr a)
  · exact ⟨b, xor_true_of_ne (by rw [hr]; exact hab)⟩
  · exact ⟨a, xor_true_of_ne hr⟩

-- The root-only branch is precisely the set of normalized colorings whose
-- exterior color is identically false. Their crossing root-exterior bits are
-- the same root mask for every exterior vertex.
theorem root_only {R U : Type} (c : Sum R U → Bool) (u0 : U)
    (h0 : c (.inr u0) = false) :
    (∀ u v : U, cut c (.inr u) (.inr v) = false) ↔
    (∀ u : U, c (.inr u) = false) := by
  constructor
  · intro h u
    simpa [cut,h0] using h u0 u
  · intro h u v
    simp [cut,h u,h v]

theorem root_mask {R U : Type} (c : Sum R U → Bool)
    (h : ∀ u : U, c (.inr u) = false) (r : R) (u : U) :
    cut c (.inl r) (.inr u) = c (.inl r) := by
  simp [cut,h u]

-- Nonzero rooted residuals come from nonconstant exterior labels.
theorem mixed_exterior {R U : Type} (c : Sum R U → Bool) (u0 : U)
    (h0 : c (.inr u0) = false) (h : ∃ u : U, c (.inr u) = true) :
    ∀ x : U, ∃ y : U, cut c (.inr x) (.inr y) = true := by
  obtain ⟨u,hu⟩ := h
  have hn : ∃ a b : U, c (.inr a) ≠ c (.inr b) := ⟨u0,u,by simp [h0,hu]⟩
  exact touches (fun x : U => c (.inr x)) hn

-- A common exterior cut with the same fixed exterior anchor has the same
-- normalized exterior labels. This identifies the conditional coefficients.
theorem same_exterior {R U : Type} (c d : Sum R U → Bool) (u0 : U)
    (hc : c (.inr u0) = false) (hd : d (.inr u0) = false)
    (h : ∀ u v : U, cut c (.inr u) (.inr v) = cut d (.inr u) (.inr v)) :
    ∀ u : U, c (.inr u) = d (.inr u) := by
  intro u
  simpa [cut,hc,hd] using h u0 u

-- All cut masks have 2^(r+h-1) normalized labels, of which 2^r are
-- root-only including the zero cut. This checks the arithmetic partition.
theorem count_split (r h : Nat) (hh : 1 ≤ h) :
    2^(r+h-1) = 2^r + 2^r * (2^(h-1)-1) := by
  have he : r+h-1 = r+(h-1) := by omega
  rw [he, Nat.pow_add]
  have hp : 1 ≤ 2^(h-1) := Nat.one_le_pow _ _ (by decide)
  have hsub : 2^(h-1) = 1 + (2^(h-1)-1) := by omega
  conv => lhs; rw [hsub, Nat.mul_add, Nat.mul_one]

-- The no-private triple sign: the sum of target-root degree discrepancies
-- is r mod 2 when m = w+2*r and w is odd. Avoid division via w=2*a+1.
theorem triple_sign (a r : Nat) :
    ((2*a+1)*(a+r) - (2*a+1)*a) % 2 = r % 2 := by
  rw [Nat.mul_add, Nat.add_sub_cancel_left]
  rw [Nat.add_mul, Nat.one_mul, Nat.add_mod, Nat.mul_assoc]
  simp

#print axioms touches
#print axioms connected_two_step
#print axioms star_recovers
#print axioms mixed_touches_root
#print axioms root_only
#print axioms root_mask
#print axioms mixed_exterior
#print axioms same_exterior
#print axioms count_split
#print axioms triple_sign
end RootedCut23
