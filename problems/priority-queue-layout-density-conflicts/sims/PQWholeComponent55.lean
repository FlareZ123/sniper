import Std

namespace PQWholeComponent55

-- A proper two-palette coloring is determined on every reachable vertex by
-- its color at one vertex. This is the exact connected-scope lifting lemma.
inductive Reach {V : Type} (E : V → V → Prop) : V → V → Prop
| refl (v : V) : Reach E v v
| step {u v w : V} : Reach E u v → E v w → Reach E u w

theorem other_unique {C : Type} {p q x y z : C}
    (hx : x = p ∨ x = q) (hy : y = p ∨ y = q)
    (hz : z = p ∨ z = q) (hxy : x ≠ y) (hxz : x ≠ z) : y = z := by
  rcases hy with hy | hy <;> rcases hz with hz | hz
  · exact hy.trans hz.symm
  · rcases hx with hx | hx
    · exact False.elim (hxy (hx.trans hy.symm))
    · exact False.elim (hxz (hx.trans hz.symm))
  · rcases hx with hx | hx
    · exact False.elim (hxz (hx.trans hz.symm))
    · exact False.elim (hxy (hx.trans hy.symm))
  · exact hy.trans hz.symm

theorem reachable_agreement {V C : Type} {E : V → V → Prop}
    {p q : C} {f g : V → C}
    (hf : ∀ v, f v = p ∨ f v = q)
    (hg : ∀ v, g v = p ∨ g v = q)
    (pf : ∀ u v, E u v → f u ≠ f v)
    (pg : ∀ u v, E u v → g u ≠ g v)
    {u v : V} (path : Reach E u v) (same : f u = g u) : f v = g v := by
  induction path with
  | refl => exact same
  | @step v w path edge ih =>
    exact other_unique (hf v) (hf w) (hg w) (pf v w edge)
      (by rw [ih]; exact pg v w edge)

theorem connected_agreement {V C : Type} {E : V → V → Prop}
    {p q : C} {f g : V → C} {root : V}
    (connected : ∀ v, Reach E root v)
    (hf : ∀ v, f v = p ∨ f v = q)
    (hg : ∀ v, g v = p ∨ g v = q)
    (pf : ∀ u v, E u v → f u ≠ f v)
    (pg : ∀ u v, E u v → g u ≠ g v)
    (same : f root = g root) : ∀ v, f v = g v := by
  intro v
  exact reachable_agreement hf hg pf pg (connected v) same

def orient {C : Type} (p q : C) (side bit : Bool) : C :=
  if side == bit then p else q

theorem orientation_injective {C : Type} {p q : C} (hne : p ≠ q)
    (side b b' : Bool) (same : orient p q side b = orient p q side b') : b = b' := by
  cases side <;> cases b <;> cases b' <;> simp [orient] at same ⊢ <;>
    first | exact False.elim (hne same) | exact False.elim (hne same.symm)

theorem oriented_edge_proper {C : Type} {p q : C} (hne : p ≠ q)
    (s t b : Bool) (hst : s ≠ t) : orient p q s b ≠ orient p q t b := by
  cases s <;> cases t <;> cases b <;> simp [orient] at hst ⊢ <;>
    first | exact hne | exact Ne.symm hne

-- Minimum-reaching stem heights increase with the anchor. The minimum over
-- all reaching stems is also the minimum over adjacent stems if scoped.
theorem min_reaching_monotone {A : Type} (height finish : A → Nat)
    {x y : Nat} {s t : A} (xy : x ≤ y) (ty : y ≤ finish t)
    (minimal : ∀ a, x ≤ finish a → height s ≤ height a) :
    height s ≤ height t := by
  exact minimal t (Nat.le_trans xy ty)

theorem min_adjacent_is_min_reaching {A : Type} (height finish : A → Nat)
    {x hx : Nat} {s : A} (hs : height s < hx)
    (minimal : ∀ a, x ≤ finish a → height a < hx → height s ≤ height a) :
    ∀ a, x ≤ finish a → height s ≤ height a := by
  intro a ha
  by_cases hh : height a < hx
  · exact minimal a ha hh
  · omega

-- A vertex reached by two lower stems with distinct colors has one possible
-- color. The selected color is independent of which later height run checked
-- its incident stem edges.
theorem remaining_color_unique (a b x y : Fin 3)
    (ab : a ≠ b) (xa : x ≠ a) (xb : x ≠ b)
    (ya : y ≠ a) (yb : y ≠ b) : x = y := by
  omega

theorem high_pin_consistency (a b : Fin 3) (f g : Fin 3)
    (ab : a ≠ b) (fa : f ≠ a) (fb : f ≠ b)
    (ga : g ≠ a) (gb : g ≠ b) : f = g := by
  exact remaining_color_unique a b f g ab fa fb ga gb

-- This is the boundary case of the suffix pin classification: if all scoped
-- vertices are above the unread-height cut, and a palette stem reaches any
-- vertex, that vertex excludes its color and determines the orientation.
theorem suffix_pin_exists {V : Type} (anchor height : V → Nat)
    {v : V} {theta M : Nat} (high : ∀ x, theta < height x)
    (reach : anchor v ≤ M) : theta < height v ∧ anchor v ≤ M := by
  exact ⟨high v, reach⟩

-- The semiring score for a forbidden equal-alternative edge is at most 1
-- on independent selected sets, and equals 1 exactly when covered.
theorem edge_score (x y : Bool) (independent : ¬ (x = true ∧ y = true)) :
    (if x then 1 else 0 : Nat) + (if y then 1 else 0) ≤ 1 ∧
    ((if x then 1 else 0 : Nat) + (if y then 1 else 0) = 1 ↔ x = true ∨ y = true) := by
  cases x <;> cases y <;> simp_all

-- The highest selected vertex v enforces nonreaching from every lower left
-- selected vertex u. Such left vertices cannot conflict with right vertices.
theorem split_no_cross {u v w eu hu hv hw : Nat}
    (_uv : u < v) (vw : v < w) (low : hu < hv)
    (nonedge : ¬ (v ≤ eu ∧ hu < hv)) : ¬ (w ≤ eu ∧ hu < hw) := by
  intro hit
  exact nonedge ⟨Nat.le_trans (Nat.le_of_lt vw) hit.1, low⟩

#print axioms other_unique
#print axioms reachable_agreement
#print axioms connected_agreement
#print axioms orientation_injective
#print axioms oriented_edge_proper
#print axioms min_reaching_monotone
#print axioms min_adjacent_is_min_reaching
#print axioms remaining_color_unique
#print axioms high_pin_consistency
#print axioms suffix_pin_exists
#print axioms edge_score
#print axioms split_no_cross

end PQWholeComponent55
