import Std
import Init.Data.List.Perm

/-!
# Exact vertex connectivity of a complete join with disconnected sides

Agent 40 author-team formal support. The finite vertex set is the union of
two explicit lists, left and right. Lists are used as finite enumerations;
the two side lists are duplicate-free and disjoint. A deletion is an arbitrary
list: duplicates and entries outside the graph are permitted, which only
makes the lower-bound assertion stronger.

RemainingWalk is an actual inductively defined walk whose EVERY vertex is
in the graph and outside the deleted list. ConnectedAfterDeletion requires
such a walk for every pair of surviving vertices. ExactListConnectivity k
states that every deletion of fewer than k entries leaves this graph
connected, and an explicit deletion of exactly k entries leaves two
surviving vertices with no walk between them.

The theorem applies to each K_(m,m)[Delta] construction. Both side lists
have size k=ma, all cross-side edges occur in both directions, and within
the right side adjacency preserves the atom index. Two distinct nonempty
right-side atoms supply the separated vertices after deleting the left.
No graph-connectivity conclusion is assumed. The proof does not need the
extra symmetry/irreflexivity properties possessed by the simple undirected
graphs to which it is applied.
-/

namespace JoinConnectivity40

def Alive {V : Type} (left right deleted : List V) (x : V) : Prop :=
  (x ∈ left ∨ x ∈ right) ∧ x ∉ deleted

inductive RemainingWalk {V : Type} (Adj : V → V → Prop)
    (left right deleted : List V) : V → V → Prop where
  | nil (x : V) (hx : Alive left right deleted x) :
      RemainingWalk Adj left right deleted x x
  | step (x y z : V) (hx : Alive left right deleted x)
      (hxy : Adj x y) (tail : RemainingWalk Adj left right deleted y z) :
      RemainingWalk Adj left right deleted x z

def ConnectedAfterDeletion {V : Type} (Adj : V → V → Prop)
    (left right deleted : List V) : Prop :=
  ∀ x y, Alive left right deleted x → Alive left right deleted y →
    RemainingWalk Adj left right deleted x y

def ExactListConnectivity {V : Type} (Adj : V → V → Prop)
    (left right : List V) (k : Nat) : Prop :=
  (∀ deleted : List V, deleted.length < k →
    ConnectedAfterDeletion Adj left right deleted) ∧
  ∃ deleted : List V, deleted.length = k ∧
    ∃ x y, Alive left right deleted x ∧ Alive left right deleted y ∧
      ¬ RemainingWalk Adj left right deleted x y

theorem side_survivor (V : Type) (side deleted : List V)
    (hnodup : side.Nodup) (hshort : deleted.length < side.length) :
    ∃ x, x ∈ side ∧ x ∉ deleted := by
  classical
  by_cases hex : ∃ x, x ∈ side ∧ x ∉ deleted
  · exact hex
  · have hsubset : side ⊆ deleted := by
      intro x hx
      by_cases hdeleted : x ∈ deleted
      · exact hdeleted
      · exact False.elim (hex ⟨x, hx, hdeleted⟩)
    have hlength := hnodup.length_le_of_subset hsubset
    omega

/-- Every deletion smaller than either side leaves explicit walks of
    length at most two between every pair of surviving vertices. -/
theorem join_connected_after_short_deletion (V : Type)
    (Adj : V → V → Prop) (left right deleted : List V)
    (hleft : left.Nodup) (hright : right.Nodup)
    (hshortL : deleted.length < left.length)
    (hshortR : deleted.length < right.length)
    (hcross : ∀ x, x ∈ left → ∀ y, y ∈ right → Adj x y ∧ Adj y x) :
    ConnectedAfterDeletion Adj left right deleted := by
  obtain ⟨l, hl, hld⟩ := side_survivor V left deleted hleft hshortL
  obtain ⟨r, hr, hrd⟩ := side_survivor V right deleted hright hshortR
  have hlive : Alive left right deleted l := ⟨Or.inl hl, hld⟩
  have hrive : Alive left right deleted r := ⟨Or.inr hr, hrd⟩
  intro x y hx hy
  rcases hx.1 with hxL | hxR
  · rcases hy.1 with hyL | hyR
    · exact RemainingWalk.step x r y hx (hcross x hxL r hr).1
        (RemainingWalk.step r y y hrive (hcross y hyL r hr).2
          (RemainingWalk.nil y hy))
    · exact RemainingWalk.step x y y hx (hcross x hxL y hyR).1
        (RemainingWalk.nil y hy)
  · rcases hy.1 with hyL | hyR
    · exact RemainingWalk.step x y y hx (hcross y hyL x hxR).2
        (RemainingWalk.nil y hy)
    · exact RemainingWalk.step x l y hx (hcross l hl x hxR).2
        (RemainingWalk.step l y y hlive (hcross l hl y hyR).1
          (RemainingWalk.nil y hy))

theorem walk_start_alive {V : Type} {Adj : V → V → Prop}
    {left right deleted : List V} {x y : V}
    (hwalk : RemainingWalk Adj left right deleted x y) :
    Alive left right deleted x := by
  cases hwalk with
  | nil x hx => exact hx
  | step x y z hx hxy tail => exact hx

theorem walk_preserves_label {V : Type} (Adj : V → V → Prop)
    (left right deleted : List V) (label : V → Nat)
    (hstep : ∀ x y, Alive left right deleted x →
      Alive left right deleted y → Adj x y → label x = label y)
    {x y : V} (hwalk : RemainingWalk Adj left right deleted x y) :
    label x = label y := by
  induction hwalk with
  | nil x hx => rfl
  | step x y z hx hxy tail ih =>
      exact (hstep x y hx (walk_start_alive tail) hxy).trans ih

theorem deleting_left_separates (V : Type) (Adj : V → V → Prop)
    (left right : List V) (label : V → Nat)
    (hdisjoint : ∀ x, x ∈ right → x ∉ left)
    (hinternal : ∀ x y, x ∈ right → y ∈ right → Adj x y →
      label x = label y)
    (x y : V) (hx : x ∈ right) (hy : y ∈ right)
    (hdifferent : label x ≠ label y) :
    Alive left right left x ∧ Alive left right left y ∧
      ¬ RemainingWalk Adj left right left x y := by
  refine ⟨⟨Or.inr hx, hdisjoint x hx⟩,
    ⟨Or.inr hy, hdisjoint y hy⟩, ?_⟩
  intro hwalk
  have honright : ∀ v, Alive left right left v → v ∈ right := by
    intro v hv
    rcases hv.1 with hvL | hvR
    · exact False.elim (hv.2 hvL)
    · exact hvR
  have hstep : ∀ u v, Alive left right left u →
      Alive left right left v → Adj u v → label u = label v := by
    intro u v hu hv huv
    exact hinternal u v (honright u hu) (honright v hv) huv
  exact hdifferent (walk_preserves_label Adj left right left label hstep hwalk)

/-- Exact minimum separating-list size. For finite simple undirected graphs
    with this explicit separating cut, this is precisely vertex connectivity. -/
theorem join_connectivity_exact (V : Type) (Adj : V → V → Prop)
    (left right : List V) (k : Nat)
    (hleft : left.Nodup) (hright : right.Nodup)
    (hlengthL : left.length = k) (hlengthR : right.length = k)
    (hcross : ∀ x, x ∈ left → ∀ y, y ∈ right → Adj x y ∧ Adj y x)
    (label : V → Nat) (hdisjoint : ∀ x, x ∈ right → x ∉ left)
    (hinternal : ∀ x y, x ∈ right → y ∈ right → Adj x y →
      label x = label y)
    (x y : V) (hx : x ∈ right) (hy : y ∈ right)
    (hdifferent : label x ≠ label y) :
    ExactListConnectivity Adj left right k := by
  constructor
  · intro deleted hshort
    exact join_connected_after_short_deletion V Adj left right deleted
      hleft hright (by omega) (by omega) hcross
  · exact ⟨left, hlengthL, x, y,
      deleting_left_separates V Adj left right label hdisjoint
        hinternal x y hx hy hdifferent⟩

end JoinConnectivity40
