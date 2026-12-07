import Std

namespace PQScopeSweep50

def Edge (h e : Nat → Nat) (u v : Nat) : Prop :=
  u < v ∧ v ≤ e u ∧ h u < h v

-- A left residual edge cannot jump over an X anchor when neither endpoint
-- touches X, and when exactly one endpoint is unscoped, all intervening X
-- vertices touch the other endpoint.
theorem left_gap_from_unscoped_right (h e : Nat → Nat) {u x v : Nat}
    (huv : Edge h e u v) (hux : u < x) (hxv : x < v)
    (hreaches : v ≤ e x) (hnot : ¬ Edge h e x v) : Edge h e u x := by
  have hh : h v ≤ h x := by
    apply Nat.le_of_not_gt
    intro hn
    exact hnot ⟨hxv, hreaches, hn⟩
  exact ⟨hux, by have := huv.2.1; omega, by have := huv.2.2; omega⟩

theorem left_gap_from_unscoped_left (h e : Nat → Nat) {u x v : Nat}
    (huv : Edge h e u v) (hux : u < x) (hxv : x < v)
    (hreaches : v ≤ e x) (hnot : ¬ Edge h e u x) : Edge h e x v := by
  have hh : h x ≤ h u := by
    apply Nat.le_of_not_gt
    intro hn
    exact hnot ⟨hux, by have := huv.2.1; omega, hn⟩
  exact ⟨hxv, hreaches, by have := huv.2.2; omega⟩

theorem left_no_edge_across_unscoped_gap (h e : Nat → Nat) {u x v : Nat}
    (hux : u < x) (hxv : x < v) (hreaches : v ≤ e x)
    (ha : ¬ Edge h e u x) (hb : ¬ Edge h e x v) : ¬ Edge h e u v := by
  intro huv
  exact ha (left_gap_from_unscoped_right h e huv hux hxv hreaches hb)

-- Within an X-anchor gap, a left residual vertex touching an earlier X
-- component also touches the closest preceding component; the symmetric
-- later-component property follows from the decreasing height bands.
theorem closest_preceding_component (h e : Nat → Nat) {x z u : Nat}
    (hxu : Edge h e x u) (hzu : z < u) (hreach : u ≤ e z)
    (hband : h z < h x) : Edge h e z u :=
  ⟨hzu, hreach, Nat.lt_trans hband hxu.2.2⟩

theorem closest_following_component (h e : Nat → Nat) {u z x : Nat}
    (hux : Edge h e u x) (huz : u < z) (hzx : z ≤ x)
    (hband : h x < h z) : Edge h e u z :=
  ⟨huz, Nat.le_trans hzx hux.2.1, Nat.lt_trans hux.2.2 hband⟩

-- Actual right scopes have an active-prefix representation. Pairwise
-- overlapping right scopes share the first live component of the latest
-- query. This local universal implication yields Helly for any finite clique.
def Scope (E : Nat → Nat) (a t i : Nat) : Prop :=
  i ≤ a ∧ t ≤ E i

theorem right_first_live_helly (E : Nat → Nat) {a b u v j k : Nat}
    (huv : u ≤ v) (hju : Scope E a u j) (hjv : Scope E b v j)
    (hkv : Scope E b v k) (hleast : ∀ i, Scope E b v i → k ≤ i) :
    Scope E a u k :=
  ⟨Nat.le_trans (hleast j hjv) hju.1, Nat.le_trans huv hkv.2⟩

-- For the right envelope, each coordinate is monotone in its own order.
-- Disjoint envelope spans force both strict anchor and height order.
theorem envelope_disjoint_order (f g h : Nat → Nat) {u v : Nat}
    (hf : ∀ a b, a ≤ b → f a ≤ f b)
    (hg : ∀ a b, h a ≤ h b → g a ≤ g b)
    (hsep : max (f u) (g u) < min (f v) (g v)) : u < v ∧ h u < h v := by
  have hff : f u < f v := by
    exact Nat.lt_of_le_of_lt (Nat.le_max_left _ _) (Nat.lt_of_lt_of_le hsep (Nat.min_le_left _ _))
  have hgg : g u < g v := by
    exact Nat.lt_of_le_of_lt (Nat.le_max_right _ _) (Nat.lt_of_lt_of_le hsep (Nat.min_le_right _ _))
  constructor
  · by_cases hh : u < v
    · exact hh
    · have hhh := hf v u (by omega)
      omega
  · by_cases hh : h u < h v
    · exact hh
    · have hhh := hg v u (by omega)
      omega

theorem envelope_contains_scope {f g i : Nat} (hfi : f ≤ i) (hig : i ≤ g) :
    min f g ≤ i ∧ i ≤ max f g :=
  ⟨Nat.le_trans (Nat.min_le_left _ _) hfi, Nat.le_trans hig (Nat.le_max_right _ _)⟩

-- Abstract grouped color-pattern pruning: a proper coloring on a set of
-- residual vertices sharing a bipartite X component uses one of the two
-- common orientations, and satisfies each vertex's at-most-two-color mask.
theorem common_orientation_prune {V : Type} (color : V → Fin 3)
    (ok : V → Bool → Fin 3 → Prop) (b : Bool)
    (h : ∀ v, ok v b (color v)) : ∃ bit, ∀ v, ok v bit (color v) := ⟨b,h⟩

#print axioms left_gap_from_unscoped_right
#print axioms left_gap_from_unscoped_left
#print axioms left_no_edge_across_unscoped_gap
#print axioms closest_preceding_component
#print axioms closest_following_component
#print axioms right_first_live_helly
#print axioms envelope_disjoint_order
#print axioms envelope_contains_scope
#print axioms common_orientation_prune

end PQScopeSweep50
