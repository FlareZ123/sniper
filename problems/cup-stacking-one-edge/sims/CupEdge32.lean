import CupTarget32
namespace CupEdge32
open CupTarget32

/-- The assumptions used about the old graph's shortest-path distance. -/
structure DistMetric {V : Type} (D : V → V → Nat) : Prop where
  diag : ∀ x, D x x=0
  pos : ∀ x y, x≠y → 0<D x y
  sym : ∀ x y, D x y=D y x
  tri : ∀ x y z, D x z≤D x y+D y z

/-- Exact new distance after adding the undirected edge ab. -/
def newDist {V : Type} (D : V → V → Nat) (a b : V) (x y : V) : Nat :=
  min (D x y) (min (D x a+1+D b y) (D x b+1+D a y))

theorem dist_zero {V : Type} {D : V → V → Nat} (h : DistMetric D) {x y : V} (hz : D x y=0) : x=y := by
  by_cases he : x=y
  · exact he
  · have hp := h.pos x y he; omega

theorem one_preserved {V : Type} {D : V → V → Nat} (a b x y : V) (h : D x y=1) : newDist D a b x y=1 := by
  unfold newDist; omega

theorem balanced_target {V : Type} {D : V → V → Nat} (h : DistMetric D) (a b t : V)
    (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (x : V) :
    newDist D a b x t=D x t := by
  have h1 := h.tri x a t
  have h2 := h.tri x b t
  unfold newDist; omega

theorem changed_two {V : Type} {D : V → V → Nat} (h : DistMetric D) {a b x y : V}
    (hd : D x y=2) (hc : newDist D a b x y≠2) : (x=a ∧ y=b) ∨ (x=b ∧ y=a) := by
  unfold newDist at hc
  by_cases h1 : D x a+1+D b y < 2
  · exact Or.inl ⟨dist_zero h (by omega),(dist_zero h (show D b y=0 by omega)).symm⟩
  · have h2 : D x b+1+D a y < 2 := by omega
    exact Or.inr ⟨dist_zero h (by omega),(dist_zero h (show D a y=0 by omega)).symm⟩

theorem two_preserved_of_long {V : Type} {D : V → V → Nat} (h : DistMetric D) {a b x y : V}
    (hl : 3≤D a b) (hd : D x y=2) : newDist D a b x y=2 := by
  by_cases he : newDist D a b x y=2
  · exact he
  · rcases changed_two h hd he with ⟨hx,hy⟩ | ⟨hx,hy⟩
    · subst x; subst y; omega
    · subst x; subst y; have hsym := h.sym a b; omega

/-- A shortened length-three jump must end at most three away from an
    old shortest-path midpoint. This includes both shortcut orientations. -/
theorem changed_three_near {V : Type} {D : V → V → Nat} (h : DistMetric D) {a b t x y : V}
    (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    (hd : D x y=3) (hc : newDist D a b x y≠3) : D y t≤3 := by
  unfold newDist at hc
  by_cases h1 : D x a+1+D b y < 3
  · have ht1 := h.tri a x b
    have ht2 := h.tri x y b
    have ht3 := h.tri y b t
    have hs1 := h.sym a x
    have hs2 := h.sym y b
    omega
  · have h2 : D x b+1+D a y < 3 := by omega
    have ht1 := h.tri b x a
    have ht2 := h.tri x y a
    have ht3 := h.tri y a t
    have hs1 := h.sym b x
    have hs2 := h.sym y a
    have hs3 := h.sym b a
    omega

/-- All merges inside a pile of at most two labels have size one. -/
theorem transfer_two {V : Type} {D : V → V → Nat} (a b : V)
    {A : List V} {z : V} (h : Gather D A z) (hs : A.length≤2) :
    Gather (newDist D a b) A z := by
  induction h with
  | single v => exact Gather.single v
  | @merge A B x y hx hy hd ix iy =>
    have hp := gather_nonempty hx; have hq := gather_nonempty hy
    rw [List.length_append] at hs
    have hn : A.length=1 := by omega
    apply Gather.merge (ix (by omega)) (iy (by omega))
    rw [hn]; exact one_preserved a b x y (hd.trans hn)

/-- If the added edge has old distance at least three, all merges in a
    pile of at most three labels are preserved without any root constraint. -/
theorem transfer_three_long {V : Type} {D : V → V → Nat} (hM : DistMetric D) {a b : V}
    (hl : 3≤D a b) {A : List V} {z : V} (h : Gather D A z) (hs : A.length≤3) :
    Gather (newDist D a b) A z := by
  cases h with
  | single => exact Gather.single _
  | @merge A B x z hx hy hd =>
    have hp := gather_nonempty hx; have hq := gather_nonempty hy
    rw [List.length_append] at hs
    apply Gather.merge (transfer_two a b hx (by omega)) (transfer_two a b hy (by omega))
    by_cases hn : A.length=1
    · rw [hn]; exact one_preserved a b x z (hd.trans hn)
    · have h2 : A.length=2 := by omega
      rw [h2]; exact two_preserved_of_long hM hl (hd.trans h2)

/-- For a final group of size at most three, a changed length-two jump
    could only have the root at one endpoint of the added edge, and that
    endpoint would be at distance one from the midpoint target. Impossible. -/
theorem transfer_group_three {V : Type} {D : V → V → Nat} (hM : DistMetric D) {a b t : V}
    (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    {A : List V} {z : V} (h : Gather D A z) (hs : A.length≤3) (hr : D z t=A.length) :
    Gather (newDist D a b) A z := by
  cases h with
  | single => exact Gather.single _
  | @merge A B x z hx hy hd =>
    have hp := gather_nonempty hx; have hq := gather_nonempty hy
    rw [List.length_append] at hs hr
    apply Gather.merge (transfer_two a b hx (by omega)) (transfer_two a b hy (by omega))
    by_cases hn : A.length=1
    · rw [hn]; exact one_preserved a b x z (hd.trans hn)
    · have h2 : A.length=2 := by omega
      rw [h2]
      by_cases he : newDist D a b x z=2
      · exact he
      · rcases changed_two hM (hd.trans h2) he with ⟨hx',hy'⟩ | ⟨hx',hy'⟩
        · subst x; subst z; omega
        · subst x; subst z; have hsym := hM.sym a b; omega

/-- At eccentricity four, when the old shortcut length is >=3, the only
    further possibility is a changed length-three jump, which must be the
    last merge within its four-label group. Its root is too close to t. -/
theorem transfer_group_four_long {V : Type} {D : V → V → Nat} (hM : DistMetric D) {a b t : V}
    (hl : 3≤D a b) (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    {A : List V} {z : V} (h : Gather D A z) (hs : A.length≤4) (hr : D z t=A.length) :
    Gather (newDist D a b) A z := by
  cases h with
  | single => exact Gather.single _
  | @merge A B x z hx hy hd =>
    have hp := gather_nonempty hx; have hq := gather_nonempty hy
    rw [List.length_append] at hs hr
    apply Gather.merge (transfer_three_long hM hl hx (by omega)) (transfer_three_long hM hl hy (by omega))
    by_cases hn : A.length=1
    · rw [hn]; exact one_preserved a b x z (hd.trans hn)
    · by_cases h2 : A.length=2
      · rw [h2]; exact two_preserved_of_long hM hl (hd.trans h2)
      · have h3 : A.length=3 := by omega
        rw [h3]
        by_cases he : newDist D a b x z=3
        · exact he
        · have hh := changed_three_near hM ha hb hm (hd.trans h3) he
          omega

/-- Any all-group transfer at a balanced target lifts to a complete play. -/
theorem transfer_root {V : Type} {D E : V → V → Nat} {t : V}
    (hT : ∀ x, E x t=D x t)
    (hG : ∀ {A : List V} {z : V}, Gather D A z → D z t=A.length → Gather E A z)
    {A : List V} {z : V} (h : Gather D A z) (hz : z=t) : Gather E A t := by
  induction h with
  | single v => subst v; exact Gather.single t
  | @merge A B x y hx hy hd ix iy =>
    subst y
    apply Gather.merge (hG hx hd) (iy rfl)
    rw [hT]; exact hd

theorem midpoint_survives_three {V : Type} {D : V → V → Nat} (hM : DistMetric D) {a b t : V}
    (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    (he : ∀ x, newDist D a b x t≤3) {A : List V} :
    Stackable D A t → Stackable (newDist D a b) A t := by
  rintro ⟨L,hp,hg⟩
  have hT := balanced_target hM a b t ha hb
  refine ⟨L,hp,transfer_root hT ?_ hg rfl⟩
  intro B z h hr
  have hh := he z; rw [hT,hr] at hh
  exact transfer_group_three hM ha hb hm h hh hr

theorem midpoint_survives_four_long {V : Type} {D : V → V → Nat} (hM : DistMetric D) {a b t : V}
    (hl : 3≤D a b) (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    (he : ∀ x, newDist D a b x t≤4) {A : List V} :
    Stackable D A t → Stackable (newDist D a b) A t := by
  rintro ⟨L,hp,hg⟩
  have hT := balanced_target hM a b t ha hb
  refine ⟨L,hp,transfer_root hT ?_ hg rfl⟩
  intro B z h hr
  have hh := he z; rw [hT,hr] at hh
  exact transfer_group_four_long hM hl ha hb hm h hh hr

#print axioms balanced_target
#print axioms changed_two
#print axioms changed_three_near
#print axioms midpoint_survives_three
#print axioms midpoint_survives_four_long
end CupEdge32
