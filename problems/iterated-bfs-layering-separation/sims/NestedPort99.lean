import Std

namespace NestedPort99

-- Support-equitable adjacency for cells indexed by an arbitrary label map.
-- An inter-cell edge can be lifted from every vertex of its starting cell.
def Support {V C : Type} (adj : V → V → Prop) (lab : V → C) : Prop :=
  ∀ x y u, adj x y → lab x ≠ lab y → lab u = lab x →
    ∃ v, adj u v ∧ lab v = lab y

def QAdj {V C : Type} (adj : V → V → Prop) (lab : V → C) (a b : C) : Prop :=
  a ≠ b ∧ ∃ x y, lab x = a ∧ lab y = b ∧ adj x y

-- Walks of length at most n (padding is harmless).
inductive WalkLE {V : Type} (adj : V → V → Prop) : Nat → V → V → Prop where
  | refl (n : Nat) (x : V) : WalkLE adj n x x
  | step {n : Nat} {x y z : V} (h : adj x y) (p : WalkLE adj n y z) :
      WalkLE adj (n+1) x z

namespace WalkLE

theorem weaken {V : Type} {adj : V → V → Prop} {n : Nat} {x y : V}
    (p : WalkLE adj n x y) : WalkLE adj (n+1) x y := by
  induction p with
  | refl n x => exact WalkLE.refl (n+1) x
  | step h p ih => exact WalkLE.step h ih

theorem project {V C : Type} {adj : V → V → Prop} (lab : V → C)
    {n : Nat} {x y : V} (p : WalkLE adj n x y) :
    WalkLE (QAdj adj lab) n (lab x) (lab y) := by
  induction p with
  | refl n x => exact WalkLE.refl n (lab x)
  | @step n x y z h p ih =>
    by_cases hl : lab x = lab y
    · rw [hl]
      exact weaken ih
    · exact WalkLE.step ⟨hl, x, y, rfl, rfl, h⟩ ih

theorem liftFrom {V C : Type} {adj : V → V → Prop} {lab : V → C}
    (sup : Support adj lab) {n : Nat} {a b : C}
    (p : WalkLE (QAdj adj lab) n a b) :
    ∀ x, lab x = a → ∃ y, lab y = b ∧ WalkLE adj n x y := by
  induction p with
  | refl n a =>
    intro x h
    exact ⟨x, h, WalkLE.refl n x⟩
  | @step n a b c h p ih =>
    intro x hx
    obtain ⟨hne, u, v, hu, hv, huv⟩ := h
    have hne' : lab u ≠ lab v := by rw [hu,hv]; exact hne
    obtain ⟨w, hw, hwl⟩ := sup u v x huv hne' (hx.trans hu.symm)
    obtain ⟨y, hy, py⟩ := ih w (hwl.trans hv)
    exact ⟨y, hy, WalkLE.step hw py⟩

end WalkLE

-- A walk into the singleton root cell has exactly the same minimum length
-- as its projected walk into the quotient. Hence BFS distances are constant
-- on every cell. No rank-monotonicity axiom is used here.
theorem singletonDistance {V C : Type} {adj : V → V → Prop} {lab : V → C}
    (sup : Support adj lab) (r : V) (sing : ∀ v, lab v = lab r → v = r)
    (n : Nat) (x : V) :
    WalkLE adj n x r ↔ WalkLE (QAdj adj lab) n (lab x) (lab r) := by
  constructor
  · exact WalkLE.project lab
  · intro p
    obtain ⟨y, hy, py⟩ := WalkLE.liftFrom sup p x rfl
    simpa [sing y hy] using py

theorem equalCellDistance {V C : Type} {adj : V → V → Prop} {lab : V → C}
    (sup : Support adj lab) (r : V) (sing : ∀ v, lab v = lab r → v = r)
    (n : Nat) (x y : V) (h : lab x = lab y) :
    WalkLE adj n x r ↔ WalkLE adj n y r := by
  rw [singletonDistance sup r sing n x, singletonDistance sup r sing n y, h]

-- Restricting to any union of partition cells keeps support-equitability.
def InducedAdj {V : Type} (adj : V → V → Prop) (W : V → Prop) (x y : V) : Prop :=
  W x ∧ W y ∧ adj x y

theorem unionRestriction {V C : Type} {adj : V → V → Prop} {lab : V → C}
    (sup : Support adj lab) (W : V → Prop)
    (union : ∀ x y, lab x = lab y → W x → W y) :
    Support (InducedAdj adj W) lab := by
  intro x y u h hne hl
  obtain ⟨hx,hy,hxy⟩ := h
  obtain ⟨v,huv,hv⟩ := sup x y u hxy hne hl
  exact ⟨v, ⟨union x u hl.symm hx, union y v hv.symm hy, huv⟩, hv⟩

-- Restriction to one connected component after the union restriction.
-- The retained vertices are adjacent-closed inside the intermediate graph.
-- Use subtype vertices to avoid including removed vertices as empty cells.
theorem componentRestriction {V C : Type} {adj : V → V → Prop} {lab : V → C}
    (sup : Support adj lab) (W : V → Prop)
    (closed : ∀ x y, W x → adj x y → W y) :
    Support (fun x y : {v : V // W v} => adj x.val y.val)
      (fun x : {v : V // W v} => lab x.val) := by
  intro x y u h hne hl
  obtain ⟨v, huv, hv⟩ := sup x.val y.val u.val h hne hl
  exact ⟨⟨v, closed u.val v u.property huv⟩, huv, hv⟩

-- If distances to a root are constant by cell, a whole BFS window is a union
-- of cells and can be used in unionRestriction.
theorem windowUnion {V C : Type} (lab : V → C) (dist : V → Nat)
    (same : ∀ x y, lab x = lab y → dist x = dist y) (D w : Nat) :
    ∀ x y, lab x = lab y → (D ≤ dist x ∧ dist x < D+w) →
      D ≤ dist y ∧ dist y < D+w := by
  intro x y h hx
  rw [← same x y h]
  exact hx

-- Disjoint sibling regions guarantee that a chosen deletion/root vertex
-- misses at least one of the two regions.
theorem chooseSibling {V : Type} (A B : V → Prop)
    (disj : ∀ x, A x → ¬ B x) (r : V) : ¬ A r ∨ ¬ B r := by
  by_cases h : A r
  · exact Or.inr (disj r h)
  · exact Or.inl h

#print axioms WalkLE.weaken
#print axioms WalkLE.project
#print axioms WalkLE.liftFrom
#print axioms singletonDistance
#print axioms equalCellDistance
#print axioms unionRestriction
#print axioms componentRestriction
#print axioms windowUnion
#print axioms chooseSibling

end NestedPort99
