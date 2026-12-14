import Std

/-! Agent 57, cubic matching-transversal double-resolution theorem.
    Integer metric semantics and shadow-removal lemmas.  The graph-theoretic
    locating-transversal exchange, Petersen/Tutte, and six-vertex graph
    instantiation are proved in the accompanying manuscript, not assumed to be
    encoded by this file.  No axiom declarations or native_decide. -/
namespace Cubic57

abbrev Dist (V : Type) := V → V → Int
structure IntMetric {V : Type} (d : Dist V) : Prop where
  nonneg : ∀ u v, 0 ≤ d u v
  zero : ∀ u v, d u v = 0 ↔ u = v
  symm : ∀ u v, d u v = d v u
  triangle : ∀ u v w, d u w ≤ d u v + d v w

def Offset {V : Type} (d : Dist V) (S : V → Prop) (u v : V) (k : Int) : Prop :=
  ∀ r, S r → d r u = d r v + k

def BadPair {V : Type} (d : Dist V) (S : V → Prop) (u v : V) : Prop :=
  u ≠ v ∧ ∃ k, Offset d S u v k

def Dom {V : Type} (d : Dist V) (S : V → Prop) : Prop :=
  ∀ u, ¬ S u → ∃ r, S r ∧ d r u = 1

def OrdinaryResolving {V : Type} (d : Dist V) (S : V → Prop) : Prop :=
  ∀ u v, Offset d S u v 0 → u = v

def DoublyResolving {V : Type} (d : Dist V) (S : V → Prop) : Prop :=
  ∀ u v k, Offset d S u v k → u = v

theorem offset_reverse {V : Type} {d : Dist V} {S : V → Prop} {u v : V} {k : Int}
    (h : Offset d S u v k) : Offset d S v u (-k) := by
  intro r hr
  have h' := h r hr
  omega

theorem domination_minimum {V : Type} {d : Dist V} {S : V → Prop}
    (m : IntMetric d) (hd : Dom d S) (u : V) :
    ∃ r, S r ∧ (∀ s, S s → d r u ≤ d s u) ∧
      (S u → d r u = 0) ∧ (¬ S u → d r u = 1) := by
  classical
  by_cases hu : S u
  · refine ⟨u, hu, ?_, ?_, ?_⟩
    · intro s _
      have hz := (m.zero u u).2 rfl
      have hn := m.nonneg s u
      omega
    · intro _
      exact (m.zero u u).2 rfl
    · intro h
      exact False.elim (h hu)
  · obtain ⟨r, hr, h1⟩ := hd u hu
    refine ⟨r, hr, ?_, ?_, fun _ => h1⟩
    · intro s hs
      have hn := m.nonneg s u
      have hz : d s u ≠ 0 := by
        intro h
        have he := (m.zero s u).1 h
        exact hu (he ▸ hs)
      omega
    · intro h
      exact False.elim (hu h)

/-- The matching-transversal property supplies domination, not a gratuitous
    assertion that unequal distance vectors are already doubly resolved. -/
theorem offset_classification {V : Type} {d : Dist V} {S : V → Prop}
    (m : IntMetric d) (hd : Dom d S) {u v : V} {k : Int}
    (h : Offset d S u v k) :
    ((S u ↔ S v) ∧ k = 0) ∨ (¬ S u ∧ S v ∧ k = 1) ∨
      (S u ∧ ¬ S v ∧ k = -1) := by
  classical
  obtain ⟨r, hr, hru, hr0, hr1⟩ := domination_minimum m hd u
  obtain ⟨s, hs, hsv, hs0, hs1⟩ := domination_minimum m hd v
  have hmin := hru s hs
  have hmin' := hsv r hr
  have h1 := h r hr
  have h2 := h s hs
  have eq : d r u = d s v + k := by omega
  by_cases hu : S u <;> by_cases hv : S v
  · left
    exact ⟨⟨fun _ => hv, fun _ => hu⟩, by have := hr0 hu; have := hs0 hv; omega⟩
  · right; right
    exact ⟨hu, hv, by have := hr0 hu; have := hs1 hv; omega⟩
  · right; left
    exact ⟨hu, hv, by have := hr1 hu; have := hs0 hv; omega⟩
  · left
    exact ⟨⟨fun h => False.elim (hu h), fun h => False.elim (hv h)⟩,
      by have := hr1 hu; have := hs1 hv; omega⟩

/-- With a nonzero offset the outside vertex has exactly one possible marked
    neighbor: the vertex it shadows. -/
theorem shadow_neighbor {V : Type} {d : Dist V} {S : V → Prop}
    (m : IntMetric d) {u v r : V} (h : Offset d S u v 1)
    (hr : S r) (h1 : d r u = 1) : r = v := by
  have := h r hr
  exact (m.zero r v).1 (by omega)

/-- Replacing a mark by the vertices of its open neighborhood cannot create
    offsets between other vertices, if geodesics from that mark have a first
    edge.  This uses an attained min, with no finite-set or decidability axiom. -/
theorem recover_removed_mark {V : Type} {d : Dist V} {S T : V → Prop}
    (m : IntMetric d) {x u v : V} {k : Int}
    (hu : u ≠ x) (hv : v ≠ x)
    (near : ∀ r, d x r = 1 → T r)
    (geod : ∀ w, w ≠ x → ∃ r, d x r = 1 ∧ d x w = 1 + d r w)
    (keep : ∀ r, S r → r ≠ x → T r)
    (h : Offset d T u v k) : Offset d S u v k := by
  intro r hr
  classical
  by_cases hxr : r = x
  · subst r
    obtain ⟨a, ha, hau⟩ := geod u hu
    obtain ⟨b, hb, hbv⟩ := geod v hv
    have hat := near a ha
    have hbt := near b hb
    have h1 := h a hat
    have h2 := h b hbt
    have h3 := m.triangle x a v
    have h4 := m.triangle x b u
    omega
  · exact h r (keep r hr hxr)

/-- A vertex adjacent to two distinct selected vertices cannot shadow a mark. -/
theorem no_shadow_two_neighbors {V : Type} {d : Dist V} {S : V → Prop}
    (m : IntMetric d) {u v a b : V} (ha : S a) (hb : S b)
    (hna : d a u = 1) (hnb : d b u = 1) (hab : a ≠ b) :
    ¬ Offset d S u v 1 := by
  intro h
  have e1 := shadow_neighbor m h ha hna
  have e2 := shadow_neighbor m h hb hnb
  exact hab (e1.trans e2.symm)

/-- The six-vertex open-twin gadget has two ports p,q; these formulas are
    the exact distances to its two sides from any exterior vertex. -/
def sideX (P Q : Int) : Int := min (P + 1) (Q + 2)
def sideY (P Q : Int) : Int := min (P + 2) (Q + 1)

theorem gadget_shadow_direction (P Q : Int) :
    sideY P Q = sideX P Q + 1 ↔ P + 1 ≤ Q := by
  unfold sideX sideY
  omega

theorem gadget_exterior_port_recovery (P Q Pr Qr : Int)
    (hs : sideY Pr Qr = sideX Pr Qr + 1)
    (hp : P ≤ Pr + 1) (hq : Qr ≤ Q + 1) : sideX P Q = P + 1 := by
  have hs' := (gadget_shadow_direction Pr Qr).1 hs
  unfold sideX
  omega

theorem gadget_recover_uniform_offset (Pu Qu Pv Qv k : Int)
    (hu : sideX Pu Qu = Pu + 1) (hv : sideX Pv Qv = Pv + 1)
    (h : sideX Pu Qu = sideX Pv Qv + k) : Pu = Pv + k := by omega

/-- Under the old shadow every exterior mark is closer to the X side;
    it distinguishes z from w and p from x in the correct direction. -/
theorem gadget_no_new_internal_shadows (P Q : Int)
    (h : sideY P Q = sideX P Q + 1) :
    sideX P Q ≠ sideY P Q + 1 ∧ P ≠ sideX P Q + 1 := by
  have h' := (gadget_shadow_direction P Q).1 h
  unfold sideX sideY
  omega

/-- Exact three-coordinate table for the unselected internal vertices.
    k is d(p,q), at least two; an exterior vertex has both first coordinates
    at least two. -/
theorem gadget_internal_distinct (k A B C : Int) (hk : 2 ≤ k)
    (ha : 2 ≤ A) (hb : 2 ≤ B) :
    ((2, 1, 2) : Int × Int × Int) ≠ (1, 2, 1) ∧
    ((2, 1, 2) : Int × Int × Int) ≠ (1, 2, k) ∧
    ((1, 2, 1) : Int × Int × Int) ≠ (1, 2, k) ∧
    ((2, 1, 2) : Int × Int × Int) ≠ (A, B, C) ∧
    ((1, 2, 1) : Int × Int × Int) ≠ (A, B, C) ∧
    ((1, 2, k) : Int × Int × Int) ≠ (A, B, C) := by
  repeat' apply And.intro
  all_goals
    intro h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg (fun t => t.2.1) h
    have h3 := congrArg (fun t => t.2.2) h
    dsimp at h1 h2 h3
    omega

/-- A same-side matching neighbor forces any shadow's marked endpoint to
    remain on the same side of an arbitrary partition. -/
theorem shadow_stays_on_side {V : Type} {d : Dist V} {S I : V → Prop}
    (m : IntMetric d) {u v r : V} (h : Offset d S u v 1)
    (hr : S r) (hd : d r u = 1) (hi : I r ↔ I u) : I v ↔ I u := by
  have e := shadow_neighbor m h hr hd
  simpa [e] using hi

/-- On exterior pairs, removing the port marker p and retaining x whose
    distance is p+1 cannot introduce a bad pair (any integer offset). -/
theorem exterior_pair_transfer {V : Type} {d : Dist V} {S T I : V → Prop}
    {p x u v : V} {k : Int} (hu : ¬ I u) (hv : ¬ I v)
    (keep : ∀ r, S r → r ≠ p → T r) (hx : T x)
    (recover : ∀ w, ¬ I w → d x w = d p w + 1)
    (h : Offset d T u v k) : Offset d S u v k := by
  intro r hr
  classical
  by_cases he : r = p
  · subst r
    have h1 := recover u hu
    have h2 := recover v hv
    have h3 := h x hx
    omega
  · exact h r (keep r hr he)

/-- Uniform integer offsets cannot survive a width-one envelope. -/
theorem width_one_offset (a b k : Int) (ha0 : 0 ≤ a) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) (h : a = b + 2*k) : k = 0 := by omega

end Cubic57

#print axioms Cubic57.domination_minimum
#print axioms Cubic57.offset_classification
#print axioms Cubic57.shadow_neighbor
#print axioms Cubic57.recover_removed_mark
#print axioms Cubic57.no_shadow_two_neighbors
#print axioms Cubic57.gadget_shadow_direction
#print axioms Cubic57.gadget_exterior_port_recovery
#print axioms Cubic57.gadget_recover_uniform_offset
#print axioms Cubic57.gadget_no_new_internal_shadows
#print axioms Cubic57.gadget_internal_distinct
#print axioms Cubic57.shadow_stays_on_side
#print axioms Cubic57.exterior_pair_transfer
#print axioms Cubic57.width_one_offset
