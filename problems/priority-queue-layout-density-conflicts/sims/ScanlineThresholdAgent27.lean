import Lean

namespace ScanlineThreshold

structure Obj where
  l : Nat
  r : Nat
  h : Nat
  side : Bool
  lr : l < r

def anchor (v : Obj) : Nat := if v.side then v.r else v.l

theorem anchor_range (v : Obj) : v.l ≤ anchor v ∧ anchor v ≤ v.r := by
  have h := v.lr
  unfold anchor
  split <;> omega

-- Literal closed L intersection, including equal-height tooth overlap and
-- coincident stems. After distinct endpoint perturbation anchor equality drops.
def Edge (u v : Obj) : Prop :=
  anchor u = anchor v ∨
  (u.l ≤ anchor v ∧ anchor v ≤ u.r ∧ u.h ≤ v.h) ∨
  (v.l ≤ anchor u ∧ anchor u ≤ v.r ∧ v.h ≤ u.h) ∨
  (u.h = v.h ∧ u.l ≤ v.r ∧ v.l ≤ u.r)

def Inside (v : Obj) (a b : Nat) : Prop := a < v.l ∧ v.r ≤ b

def Cover (v : Obj) (a b : Nat) : Prop := v.l ≤ a ∧ b < v.r

def Boundary (v : Obj) (a b : Nat) : Prop :=
  ((a < v.l ∧ v.l ≤ b) ∧ ¬(a < v.r ∧ v.r ≤ b)) ∨
  ((a < v.r ∧ v.r ≤ b) ∧ ¬(a < v.l ∧ v.l ≤ b))

theorem outside_classification (v : Obj) {a b : Nat} (_hab : a ≤ b)
    (hi : ¬ Inside v a b) (hb : ¬ Boundary v a b) :
    v.r ≤ a ∨ b < v.l ∨ Cover v a b := by
  have hlr := v.lr
  unfold Inside at hi
  unfold Boundary at hb
  unfold Cover
  omega

theorem disjoint_nonedge {u v : Obj} (hd : u.r < v.l) : ¬ Edge u v := by
  obtain ⟨ul,ur⟩ := anchor_range u
  obtain ⟨vl,vr⟩ := anchor_range v
  have h1 := u.lr; have h2 := v.lr
  unfold Edge
  omega

theorem nested_edge {u v : Obj} (hl : u.l < v.l) (hr : v.r < u.r) :
    Edge u v ↔ u.h ≤ v.h := by
  obtain ⟨ul,ur⟩ := anchor_range u
  obtain ⟨vl,vr⟩ := anchor_range v
  have h1 := u.lr; have h2 := v.lr
  cases hu : u.side <;> cases hv : v.side <;> simp [Edge, anchor, hu, hv] <;> omega

theorem cover_inside_edge {u v : Obj} {a b : Nat}
    (hc : Cover u a b) (hi : Inside v a b) : Edge u v ↔ u.h ≤ v.h := by
  unfold Cover at hc
  unfold Inside at hi
  exact nested_edge (by omega) (by omega)

theorem child_disjoint {u v : Obj} {a c b : Nat}
    (hu : Inside u a c) (hv : Inside v c b) : ¬ Edge u v := by
  unfold Inside at hu hv
  exact disjoint_nonedge (by omega)

-- All parent-internal intervals either stay in one child or split across.
theorem split_inside (v : Obj) {a c b : Nat} (_hac : a < c) (_hcb : c < b)
    (h : Inside v a b) :
    Inside v a c ∨ Inside v c b ∨ (Boundary v a c ∧ Boundary v c b) := by
  have hlr := v.lr
  unfold Inside at *
  unfold Boundary
  omega

-- Parent boundary chords are in the union of child boundary chords; they
-- cannot be internal to either child. This is the exact triangle bag relation.
theorem parent_boundary (v : Obj) {a c b : Nat} (hac : a < c) (hcb : c < b)
    (h : Boundary v a b) :
    (Boundary v a c ∨ Boundary v c b) ∧ ¬ Inside v a c ∧ ¬ Inside v c b := by
  have hlr := v.lr
  unfold Boundary at *
  unfold Inside
  omega

theorem child_boundary (v : Obj) {a c b : Nat} (hac : a < c) (hcb : c < b)
    (h : Boundary v a c ∨ Boundary v c b) :
    Boundary v a b ∨ (Inside v a b ∧ ¬ Inside v a c ∧ ¬ Inside v c b) := by
  have hlr := v.lr
  unfold Boundary at *
  unfold Inside
  omega

theorem min_threshold (h a b : Nat) : h < min a b ↔ h < a ∧ h < b := by omega

theorem min_threshold_assoc (a b c : Nat) : min (min a b) c = min a (min b c) := by omega

#print axioms outside_classification
#print axioms nested_edge
#print axioms cover_inside_edge
#print axioms child_disjoint
#print axioms split_inside
#print axioms parent_boundary
#print axioms child_boundary
#print axioms min_threshold
#print axioms min_threshold_assoc
end ScanlineThreshold
