import RomanBurning16

namespace CoreLift16
open RomanBurning16

variable {V W : Type} (A : V → V → Prop) (B : W → W → Prop)
variable (f : W → V) (hf : ∀ x y, B x y → A (f x) (f y))

include hf

theorem walk_map {l : Nat} {x y : W} (h : Walk B l x y) :
    Walk A l (f x) (f y) := by
  induction h with
  | nil v => exact Walk.nil _
  | cons he _ ih => exact Walk.cons (hf _ _ he) ih

theorem ball_map {r : Nat} {x y : W} (h : Ball B r x y) :
    Ball A r (f x) (f y) := by
  obtain ⟨l,hl,hw⟩ := h
  exact ⟨l,hl,walk_map A B f hf hw⟩

-- A connected core need not be induced: preserving edges suffices. Every
-- vertex of the larger graph is within distance r of some core vertex.
-- The map may be noninjective. Extra rounds fill the smallest radii.
theorem core_lift (fallback : V) {r k : Nat}
    (dom : ∀ v, ∃ w, Ball A r (f w) v) (cover : BurnCover B k) :
    BurnCover A (k+r) := by
  obtain ⟨c,hc⟩ := cover
  let d : Fin (k+r) → V := fun i =>
    if h : r ≤ i.val then f (c ⟨i.val-r,by omega⟩) else fallback
  refine ⟨d,?_⟩
  intro v
  obtain ⟨w,hw⟩ := dom v
  obtain ⟨i,hi⟩ := hc w
  let j : Fin (k+r) := ⟨i.val+r,by omega⟩
  refine ⟨j,?_⟩
  have he : d j = f (c i) := by
    have hj : r ≤ j.val := by dsimp [j]; omega
    dsimp [d]
    rw [dite_eq_left hj]
    congr 2
    apply Fin.ext
    dsimp [j]; omega
  rw [he]
  exact ball_trans A (ball_map A B f hf hi) hw

theorem burning_core_bound (fallback : V) {r k b : Nat}
    (dom : ∀ v, ∃ w, Ball A r (f w) v) (cover : BurnCover B k)
    (minimal : ∀ j, BurnCover A j → b ≤ j) : b ≤ k+r :=
  minimal _ (core_lift A B f hf fallback dom cover)

-- Counting the auxiliary tree on the 2-labelled vertices and retained
-- singleton 1-labelled vertices. Every retained singleton has degree >=2,
-- and no two singleton vertices are adjacent. In particular at least 2s'
-- of the tree edges have only one potential zero connector (not two).
-- Each discarded 1-vertex can be dominated by adding one zero neighbor,
-- so n counts all s singleton labels or their replacement zero neighbors.
-- The combinatorial tree construction is proved in the manuscript.
omit hf in
theorem roman_tree_budget {a s s' e z n : Nat}
    (_ha : 1 ≤ a) (_hs : s' ≤ s) (tree : e+1=a+s')
    (charge : z+2*s' ≤ 2*e) (hn : n ≤ a+s+z) :
    2*(n+2) ≤ 3*(2*a+s) := by omega

omit hf in
theorem roman_tree_budget_no_ones {a e z n : Nat}
    (_ha : 1 ≤ a) (tree : e+1=a) (charge : z ≤ 2*e)
    (hn : n ≤ a+z) : n+2 ≤ 3*a := by omega

-- Double Roman: qD components containing a 3, qF other components.
-- A spanning tree in each positive component uses at most a+c-q zeros.
-- A spanning tree of the quotient uses at most 2(q-1) zero endpoints.
-- At least one endpoint per nonroot 3-free component is already an
-- internal connector. Root at a component containing a 3 when possible.
omit hf in
theorem double_tree_budget_with_three {a c qD qF zInternal zExtra n : Nat}
    (_ha : 1 ≤ qD) (hd : qD ≤ a)
    (hi : zInternal+qD+qF ≤ a+c)
    (he : zExtra+qF+2 ≤ 2*(qD+qF))
    (hn : n ≤ a+c+zInternal+zExtra) :
    n+2 ≤ 3*a+2*c := by omega

omit hf in
theorem double_tree_budget_no_three {c q zInternal zExtra n : Nat}
    (_hq : 2 ≤ q) (hi : zInternal+q ≤ c)
    (he : zExtra+2 ≤ q) (hn : n ≤ c+zInternal+zExtra) :
    n+2 ≤ 2*c := by omega

-- Single component of 2-labelled vertices only: either a spanning-tree
-- path uses fewer than c-1 distinct zero connectors, or deleting a leaf
-- positive from the expanded tree decreases its order by one.
omit hf in
theorem double_tree_budget_single_component {c z n : Nat}
    (hz : z+1 ≤ c) (hn : n ≤ c+z)
    (trim : z+2 ≤ c ∨ n+1 ≤ c+z) : n+2 ≤ 2*c := by omega

#print axioms double_tree_budget_single_component
#print axioms walk_map
#print axioms ball_map
#print axioms core_lift
#print axioms burning_core_bound
#print axioms roman_tree_budget
#print axioms roman_tree_budget_no_ones
#print axioms double_tree_budget_with_three
#print axioms double_tree_budget_no_three
end CoreLift16
