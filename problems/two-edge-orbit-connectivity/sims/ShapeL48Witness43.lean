import Std

/-!
Literal 48-vertex degree-14 graph: two copies of K_3 x K_7, and six
hubs in three pairs. A core vertex meets the hub pair indexed by its row.
The generic deletion theorem proves actual surviving paths after arbitrary
deletion lists of length at most five; connectivity is not an input.
-/

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace ShapeL48Witness43

universe u

/-- Finite walks whose vertices all avoid the deletion list. -/
inductive SurvivingPath {V : Type u} (adj : V → V → Prop) (cut : List V) : V → V → Prop where
  | refl (x : V) (hx : x ∉ cut) : SurvivingPath adj cut x x
  | edge {x y : V} (hx : x ∉ cut) (hy : y ∉ cut) (hxy : adj x y) :
      SurvivingPath adj cut x y
  | append {x y z : V} (p : SurvivingPath adj cut x y) (q : SurvivingPath adj cut y z) :
      SurvivingPath adj cut x z

theorem path_reverse {V : Type u} {adj : V → V → Prop} {cut : List V}
    (hs : ∀ x y, adj x y → adj y x) {x y : V}
    (p : SurvivingPath adj cut x y) : SurvivingPath adj cut y x := by
  induction p with
  | refl x hx => exact .refl x hx
  | edge hx hy hxy => exact .edge hy hx (hs _ _ hxy)
  | append p q ihp ihq => exact .append ihq ihp

theorem path_preserves {V : Type u} {adj : V → V → Prop} {cut : List V}
    (f : V → Nat)
    (hstep : ∀ x y, x ∉ cut → y ∉ cut → adj x y → f x = f y)
    {x y : V} (p : SurvivingPath adj cut x y) : f x = f y := by
  induction p with
  | refl x hx => rfl
  | edge hx hy hxy => exact hstep _ _ hx hy hxy
  | append p q ihp ihq => exact ihp.trans ihq

theorem surviving_member {V : Type u} (pool cut : List V)
    (hnd : pool.Nodup) (hlen : cut.length < pool.length) :
    ∃ x, x ∈ pool ∧ x ∉ cut := by
  classical
  apply Classical.byContradiction
  intro hnone
  have hsub : pool ⊆ cut := by
    intro x hx
    apply Classical.byContradiction
    intro hxc
    exact hnone ⟨x, hx, hxc⟩
  have hle := hnd.length_le_of_subset hsub
  omega

/-- A generic path construction using actual adjacent witness lists.
`none` labels the hubs, and the two `some` labels the two core copies. -/
theorem deletion_bridge {V : Type u}
    (adj : V → V → Prop) (label : V → Option Bool)
    (hubs : List V) (neighbors : V → Bool → List V) (common : V → V → List V)
    (hsym : ∀ x y, adj x y → adj y x)
    (hhubs : 6 ≤ hubs.length ∧ hubs.Nodup ∧ ∀ h, h ∈ hubs → label h = none)
    (hneighbors : ∀ h, label h = none → ∀ b,
      6 ≤ (neighbors h b).length ∧ (neighbors h b).Nodup ∧
        ∀ x, x ∈ neighbors h b → label x = some b ∧ adj h x)
    (hcommon : ∀ x y b, label x = some b → label y = some b → x ≠ y → ¬ adj x y →
      6 ≤ (common x y).length ∧ (common x y).Nodup ∧
        ∀ z, z ∈ common x y → adj x z ∧ adj z y)
    (cut : List V) (hcut : cut.length ≤ 5) :
    ∀ x y, x ∉ cut → y ∉ cut → SurvivingPath adj cut x y := by
  classical
  have hinside : ∀ x y b, label x = some b → label y = some b →
      x ∉ cut → y ∉ cut → SurvivingPath adj cut x y := by
    intro x y b hxb hyb hx hy
    by_cases hxy : x = y
    · subst y
      exact .refl x hx
    · by_cases hedge : adj x y
      · exact .edge hx hy hedge
      · obtain ⟨hl, hn, hm⟩ := hcommon x y b hxb hyb hxy hedge
        obtain ⟨z, hz, hzc⟩ := surviving_member (common x y) cut hn (by omega)
        exact .append (.edge hx hzc (hm z hz).1) (.edge hzc hy (hm z hz).2)
  obtain ⟨anchor, ha, hac⟩ := surviving_member hubs cut hhubs.2.1 (by have := hhubs.1; omega)
  have hal : label anchor = none := hhubs.2.2 anchor ha
  have hcore : ∀ x b, label x = some b → x ∉ cut → SurvivingPath adj cut x anchor := by
    intro x b hxb hx
    obtain ⟨hl, hn, hm⟩ := hneighbors anchor hal b
    obtain ⟨z, hz, hzc⟩ := surviving_member (neighbors anchor b) cut hn (by omega)
    exact .append (hinside x z b hxb (hm z hz).1 hx hzc)
      (.edge hzc hac (hsym _ _ (hm z hz).2))
  have hto : ∀ x, x ∉ cut → SurvivingPath adj cut x anchor := by
    intro x hx
    cases hlab : label x with
    | some b => exact hcore x b hlab hx
    | none =>
      obtain ⟨hl, hn, hm⟩ := hneighbors x hlab false
      obtain ⟨z, hz, hzc⟩ := surviving_member (neighbors x false) cut hn (by omega)
      exact .append (.edge hx hzc (hm z hz).2) (hcore z false (hm z hz).1 hzc)
  intro x y hx hy
  exact .append (hto x hx) (path_reverse hsym (hto y hy))

abbrev Vertex := Fin 48

def Adj (x y : Vertex) : Prop :=
  if x.val < 42 then
    if y.val < 42 then
      x.val / 21 = y.val / 21 ∧ x.val % 21 / 7 ≠ y.val % 21 / 7 ∧ x.val % 7 ≠ y.val % 7
    else x.val % 21 / 7 = (y.val - 42) / 2
  else
    if y.val < 42 then y.val % 21 / 7 = (x.val - 42) / 2 else False

instance (x y : Vertex) : Decidable (Adj x y) := inferInstanceAs (Decidable (
  if x.val < 42 then
    if y.val < 42 then
      x.val / 21 = y.val / 21 ∧ x.val % 21 / 7 ≠ y.val % 21 / 7 ∧ x.val % 7 ≠ y.val % 7
    else x.val % 21 / 7 = (y.val - 42) / 2
  else if y.val < 42 then y.val % 21 / 7 = (x.val - 42) / 2 else False))

def label (x : Vertex) : Option Bool :=
  if x.val < 42 then some (decide (21 ≤ x.val)) else none

def all : List Vertex := List.finRange 48

def hubs : List Vertex := all.filter (fun x => decide (42 ≤ x.val))

def neighbors (h : Vertex) (b : Bool) : List Vertex :=
  all.filter (fun x => decide (label x = some b ∧ Adj h x))

def common (x y : Vertex) : List Vertex :=
  all.filter (fun z => decide (label z = label x ∧ Adj x z ∧ Adj z y))

theorem literal_simple : (∀ x, ¬ Adj x x) ∧ (∀ x y, Adj x y ↔ Adj y x) := by
  decide +kernel

theorem literal_degree : ∀ x : Vertex, (all.filter (fun y => decide (Adj x y))).length = 14 := by
  decide +kernel

theorem literal_hubs : hubs.length = 6 ∧ hubs.Nodup ∧ ∀ h, h ∈ hubs → label h = none := by
  decide +kernel

theorem literal_hub_neighbors : ∀ h, label h = none → ∀ b,
    (neighbors h b).length = 7 ∧ (neighbors h b).Nodup ∧
      ∀ x, x ∈ neighbors h b → label x = some b ∧ Adj h x := by
  decide +kernel

theorem literal_common : ∀ x y b, label x = some b → label y = some b → x ≠ y → ¬ Adj x y →
    (common x y).length = (if x.val % 7 = y.val % 7 then 6 else 10) ∧
      (common x y).Nodup ∧ ∀ z, z ∈ common x y → Adj x z ∧ Adj z y := by
  decide +kernel

theorem literal_triangle_separation : ∀ x : Vertex,
    (∃ y z : Vertex, Adj x y ∧ Adj x z ∧ Adj y z) ↔ x.val < 42 := by
  decide +kernel

theorem survives_five_deletions (cut : List Vertex) (hcut : cut.length ≤ 5) :
    ∀ x y, x ∉ cut → y ∉ cut → SurvivingPath Adj cut x y := by
  apply deletion_bridge Adj label hubs neighbors common
  · intro x y h
    exact (literal_simple.2 x y).mp h
  · exact ⟨by have := literal_hubs.1; omega, literal_hubs.2⟩
  · intro h hh b
    obtain ⟨hl, hn, hm⟩ := literal_hub_neighbors h hh b
    exact ⟨by omega, hn, hm⟩
  · intro x y b hx hy hxy hno
    obtain ⟨hl, hn, hm⟩ := literal_common x y b hx hy hxy hno
    refine ⟨?_, hn, hm⟩
    split at hl <;> omega
  · exact hcut

theorem literal_no_cross_after_hubs : ∀ x y : Vertex,
    x ∉ hubs → y ∉ hubs → Adj x y → x.val / 21 = y.val / 21 := by
  decide +kernel

theorem six_hub_cut : hubs.length = 6 ∧ (0 : Vertex) ∉ hubs ∧ (21 : Vertex) ∉ hubs ∧
    ¬ SurvivingPath Adj hubs 0 21 := by
  refine ⟨literal_hubs.1, by decide +kernel, by decide +kernel, ?_⟩
  intro p
  have h := path_preserves (fun x : Vertex => x.val / 21) literal_no_cross_after_hubs p
  have hn : (0 : Vertex).val / 21 ≠ (21 : Vertex).val / 21 := by decide
  exact hn h

theorem connectivity_six_certificate :
    (∀ cut : List Vertex, cut.length ≤ 5 → ∀ x y, x ∉ cut → y ∉ cut → SurvivingPath Adj cut x y) ∧
      hubs.length = 6 ∧ (0 : Vertex) ∉ hubs ∧ (21 : Vertex) ∉ hubs ∧
        ¬ SurvivingPath Adj hubs 0 21 := by
  exact ⟨survives_five_deletions, six_hub_cut⟩

#print axioms deletion_bridge
#print axioms literal_degree
#print axioms literal_common
#print axioms literal_hub_neighbors
#print axioms literal_triangle_separation
#print axioms connectivity_six_certificate

end ShapeL48Witness43
