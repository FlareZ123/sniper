import Std

namespace Polymer27

structure Span where
  lo : Nat
  hi : Nat
  proper : lo < hi

-- All interval endpoints in the event word are distinct.
def Inside (a b : Span) : Prop := b.lo < a.lo ∧ a.hi < b.hi
def Disjoint (a b : Span) : Prop := a.hi < b.lo ∨ b.hi < a.lo
def Cross (a b : Span) : Prop :=
  a.lo < b.lo ∧ b.lo < a.hi ∧ a.hi < b.hi ∨
  b.lo < a.lo ∧ a.lo < b.hi ∧ b.hi < a.hi
def InOpen (x : Nat) (a : Span) : Prop := a.lo < x ∧ x < a.hi

theorem inside_trans (a b c : Span) (hab : Inside a b) (hbc : Inside b c) : Inside a c := by
  unfold Inside at *
  omega

theorem disjoint_transport (a b c : Span) (hab : Inside a b) (hbc : Disjoint b c) : Disjoint a c := by
  unfold Inside at hab
  unfold Disjoint at *
  omega

theorem not_inside_outer (b v u : Span) (hb : Inside b v) (hu : ¬ Inside u v) : ¬ Inside u b := by
  intro h
  exact hu (inside_trans u b v h hb)

-- If an outsider cannot be inside v, and crosses a descendant
-- contained in v, then it crosses v itself. Endpoint ties are excluded.
theorem crossing_transport (b v u : Span) (hb : Inside b v)
    (hu : ¬ Inside u v) (hcross : Cross b u)
    (h1 : u.lo ≠ v.lo) (h2 : u.lo ≠ v.hi)
    (h3 : u.hi ≠ v.lo) (h4 : u.hi ≠ v.hi) : Cross v u := by
  unfold Inside at hb hu
  unfold Cross at *
  have hv := v.proper
  have hw := u.proper
  have hz := b.proper
  omega

theorem point_transport (x : Nat) (b v : Span) (hb : Inside b v)
    (hx : InOpen x b) : InOpen x v := by
  unfold Inside InOpen at *
  omega

theorem marker_transport (x : Nat) (b v : Span) (hb : Inside b v)
    (hx : ¬ InOpen x v) : ¬ InOpen x b := by
  intro h
  exact hx (point_transport x b v hb h)

-- Local shielding survives arbitrary replacements inside the cut block.
-- An outsider label is above the cut parent and all inner parents are
-- at most that parent. The reverse crossing test is therefore vacuous.
theorem reverse_label_vacuous (innerParent cutParent outside : Nat)
    (h1 : innerParent ≤ cutParent) (h2 : cutParent < outside) :
    ¬ outside < innerParent := by omega

theorem cut_crossing_shield (b v u : Span) (x : Nat)
    (hb : Inside b v) (hu : ¬ Inside u v)
    (h1 : u.lo ≠ v.lo) (h2 : u.lo ≠ v.hi)
    (h3 : u.hi ≠ v.lo) (h4 : u.hi ≠ v.hi)
    (hshield : Cross v u → ¬ InOpen x v) :
    Cross b u → ¬ InOpen x b := by
  intro hc
  exact marker_transport x b v hb (hshield (crossing_transport b v u hb hu hc h1 h2 h3 h4))

-- For the larger-label repair, an inner interval cannot extend the
-- closure beyond the containing cut-parent interval.
theorem inner_hull_redundant (b v h : Span) (hb : Inside b v)
    (hv : h.lo ≤ v.lo ∧ v.hi ≤ h.hi) :
    h.lo ≤ b.lo ∧ b.hi ≤ h.hi := by
  unfold Inside at hb
  omega

-- An inner witness overlapping an outer candidate is redundant: its
-- containing parent is also an overlapping witness.
theorem inner_overlap_redundant (b v u : Span) (hb : Inside b v)
    (hoverlap : u.lo < b.hi ∧ b.lo < u.hi) :
    u.lo < v.hi ∧ v.lo < u.hi := by
  unfold Inside at hb
  omega

#print axioms inside_trans
#print axioms disjoint_transport
#print axioms not_inside_outer
#print axioms crossing_transport
#print axioms point_transport
#print axioms marker_transport
#print axioms reverse_label_vacuous
#print axioms cut_crossing_shield
#print axioms inner_hull_redundant
#print axioms inner_overlap_redundant

end Polymer27
