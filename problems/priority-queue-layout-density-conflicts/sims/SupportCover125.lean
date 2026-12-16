import Std

namespace SupportCover125

def ed (a b ra ha hb : Int) : Prop := a < b ∧ b ≤ ra ∧ ha < hb

def xx (i : Int) := 2*i
def yy (i : Int) := 2*i+1
def zz (r i : Int) := 3*r-1-i
def hx (i : Int) := -4*i
def hy (i : Int) := -4*i+1
def hz (i : Int) := -4*i+2

-- The x-reaches are at the end of the full suffix, and y_i ends at z_i.
theorem x_own_y (r m i : Int) (hi : 0 ≤ i) (hir : i < r) (hm : 1 ≤ m) :
    ed (xx i) (yy i) (3*r+m-1) (hx i) (hy i) := by
  unfold ed xx yy hx hy
  omega

theorem x_to_z (r m i j : Int) (_hi : 0 ≤ i) (hir : i < r)
    (hj : 0 ≤ j) (hjr : j < r) (hm : 1 ≤ m) :
    ed (xx i) (zz r j) (3*r+m-1) (hx i) (hz j) ↔ j ≤ i := by
  unfold ed xx zz hx hz
  omega

theorem y_to_z (r i j : Int) (_hi : 0 ≤ i) (hir : i < r)
    (_hj : 0 ≤ j) (_hjr : j < r) :
    ed (yy i) (zz r j) (zz r i) (hy i) (hz j) ↔ i = j := by
  unfold ed yy zz hy hz
  omega

theorem no_later_xy (r m i j : Int) (hij : i < j) :
    ¬ ed (xx i) (xx j) (3*r+m-1) (hx i) (hx j) ∧
    ¬ ed (xx i) (yy j) (3*r+m-1) (hx i) (hy j) ∧
    ¬ ed (yy i) (xx j) (zz r i) (hy i) (hx j) ∧
    ¬ ed (yy i) (yy j) (zz r i) (hy i) (hy j) := by
  unfold ed xx yy zz hx hy
  omega

theorem suffix_edges (r m i j : Int) (hi : 0 ≤ i) (hir : i < r)
    (hj : 0 ≤ j) (hjm : j < m) :
    ed (xx i) (3*r+j) (3*r+m-1) (hx i) 3 ∧
    ¬ ed (yy i) (3*r+j) (zz r i) (hy i) 3 := by
  unfold ed xx yy zz hx hy
  omega

theorem own_reach_no_edge (a b ha hb : Int) : ¬ ed a b a ha hb := by
  unfold ed
  omega

-- The exact two allowed colorings of a triangle with three distinct two-lists.
theorem triangle_models (x y z : Nat) :
    ((x = 0 ∨ x = 1) ∧ (y = 1 ∨ y = 2) ∧ (z = 0 ∨ z = 2) ∧
      x ≠ y ∧ x ≠ z ∧ y ≠ z) ↔
    ((x = 0 ∧ y = 1 ∧ z = 2) ∨ (x = 1 ∧ y = 2 ∧ z = 0)) := by
  omega

def xcol (b : Bool) : Nat := if b then 1 else 0
def zcol (b : Bool) : Nat := if b then 0 else 2

theorem cross_relation (b a : Bool) : xcol b ≠ zcol a ↔ ¬ (b = false ∧ a = true) := by
  cases b <;> cases a <;> decide

theorem false_owner_path (x y : Nat) (hx : x = 0 ∨ x = 1)
    (hy : y = 0 ∨ y = 1) (hne : x ≠ y) (ha : x ≠ 0) (hb : y ≠ 0) : False := by
  omega

def palette (c : Nat) : Prop := c = 0 ∨ c = 1 ∨ c = 2

theorem cover_demotes {V : Type} (full pinned : V → Prop) (adj : V → V → Prop)
    (col : V → Nat) (allowed : V → Nat → Prop)
    (hcol : ∀ u, pinned u → palette (col u))
    (hfix : ∀ u c, pinned u → c ≠ col u → ¬ allowed u c)
    (hban : ∀ u v, pinned u → adj u v → ¬ allowed v (col u))
    (hcov : ∀ v, full v → pinned v ∨ ∃ u, pinned u ∧ adj u v) :
    ∀ v, full v → ∃ c, palette c ∧ ¬ allowed v c := by
  intro v hv
  rcases hcov v hv with hp | ⟨u, hp, ha⟩
  · by_cases h : col v = 0
    · exact ⟨1, Or.inr (Or.inl rfl), hfix v 1 hp (by omega)⟩
    · exact ⟨0, Or.inl rfl, hfix v 0 hp (Ne.symm h)⟩
  · exact ⟨col u, hcol u hp, hban u v hp ha⟩

theorem remove_palette_color (c : Nat) (hc : palette c) :
    ([0,1,2].filter (fun d => d != c)).length = 2 := by
  rcases hc with rfl | rfl | rfl <;> decide

#print axioms x_own_y
#print axioms x_to_z
#print axioms y_to_z
#print axioms no_later_xy
#print axioms suffix_edges
#print axioms own_reach_no_edge
#print axioms triangle_models
#print axioms cross_relation
#print axioms false_owner_path
#print axioms cover_demotes
#print axioms remove_palette_color

end SupportCover125
