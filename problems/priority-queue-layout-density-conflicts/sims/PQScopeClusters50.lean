import Std

namespace PQScopeClusters50

-- All X anchors precede the right queries. The remaining literal edge test is
-- reach and strict height comparison. Component indices increase with height.
def Touch (h ep : Nat → Nat) (u x : Nat) : Prop :=
  u ≤ ep x ∧ h x < h u

def Overlap (h ep idx : Nat → Nat) (u v : Nat) : Prop :=
  ∃ x y, Touch h ep u x ∧ Touch h ep v y ∧ idx x = idx y

theorem later_subset_of_lower_height (h ep : Nat → Nat) (u v x : Nat)
    (huv : u ≤ v) (hh : h v ≤ h u) (hx : Touch h ep v x) :
    Touch h ep u x := by
  exact ⟨Nat.le_trans huv hx.1, Nat.lt_of_lt_of_le hx.2 hh⟩

theorem disjoint_height_order (h ep idx : Nat → Nat) (u v y : Nat)
    (huv : u ≤ v) (hy : Touch h ep v y)
    (hd : ¬ Overlap h ep idx u v) : h u < h v := by
  by_cases hh : h u < h v
  · exact hh
  · have ht : h v ≤ h u := by omega
    exact False.elim (hd ⟨y, y, later_subset_of_lower_height h ep u v y huv ht hy, hy, rfl⟩)

theorem disjoint_component_order (h ep idx : Nat → Nat) (u v x y : Nat)
    (huv : u ≤ v) (hx : Touch h ep u x) (hy : Touch h ep v y)
    (ordered : idx y < idx x → h y < h x)
    (hd : ¬ Overlap h ep idx u v) : idx x < idx y := by
  by_cases hh : idx x < idx y
  · exact hh
  · have hle : idx y ≤ idx x := by omega
    rcases Nat.eq_or_lt_of_le hle with heq | hlt
    · exact False.elim (hd ⟨x, y, hx, hy, heq.symm⟩)
    · have hyu : Touch h ep u y :=
        ⟨Nat.le_trans huv hy.1, Nat.lt_trans (ordered hlt) hx.2⟩
      exact False.elim (hd ⟨y, y, hyu, hy, rfl⟩)

-- If endpoints overlap and the intermediate query has any X-neighbor,
-- it overlaps at least one endpoint. Connected overlap classes are intervals.
theorem overlap_intermediate (h ep idx : Nat → Nat) (u v w x y z : Nat)
    (huv : u ≤ v) (hvw : v ≤ w)
    (hx : Touch h ep u x) (hy : Touch h ep w y) (hz : Touch h ep v z)
    (heq : idx x = idx y)
    (ord1 : idx z < idx x → h z < h x)
    (ord2 : idx y < idx z → h y < h z) :
    Overlap h ep idx u v ∨ Overlap h ep idx v w := by
  rcases Nat.lt_trichotomy (idx z) (idx x) with hlt | he | hgt
  · have hzu : Touch h ep u z :=
      ⟨Nat.le_trans huv hz.1, Nat.lt_trans (ord1 hlt) hx.2⟩
    exact Or.inl ⟨z, z, hzu, hz, rfl⟩
  · exact Or.inl ⟨x, z, hx, hz, he.symm⟩
  · have h_yz : idx y < idx z := by omega
    have hyv : Touch h ep v y :=
      ⟨Nat.le_trans hvw hy.1, Nat.lt_trans (ord2 h_yz) hz.2⟩
    exact Or.inr ⟨y, y, hyv, hy, rfl⟩

-- Canonical max-expiry-parent closure for active prefixes.
def ActivePrefix (E : Nat → Nat) (cut time i : Nat) : Prop :=
  i ≤ cut ∧ time ≤ E i

theorem record_parent_closure (E : Nat → Nat) (cut time i j par : Nat)
    (hi : ActivePrefix E cut time i) (hj : ActivePrefix E cut time j)
    (hpi : par < i) (hmax : E j ≤ E par) : ActivePrefix E cut time par := by
  exact ⟨Nat.le_trans (Nat.le_of_lt hpi) hi.1, Nat.le_trans hj.2 hmax⟩

-- A later block is all higher, so its least same-color anchor is an exact
-- test for an edge from an earlier vertex. The sentinel case is separate.
theorem min_reach_iff (S : Nat → Prop) (m e : Nat)
    (hm : S m) (least : ∀ a, S a → m ≤ a) :
    (∃ a, S a ∧ a ≤ e) ↔ m ≤ e := by
  constructor
  · rintro ⟨a, ha, he⟩
    exact Nat.le_trans (least a ha) he
  · intro he
    exact ⟨m, hm, he⟩

theorem no_later_anchor_reach (n e : Nat) (he : e < n) : ¬ n ≤ e := by omega

-- The exact outgoing minimum is characterized by exclusion of earlier
-- anchors and a witness at the proposed minimum (or unchanged incoming min).
theorem exact_min_update (S : Nat → Prop) (old new : Nat) :
    (new ≤ old ∧ (∀ a, S a → new ≤ a) ∧ (new = old ∨ S new)) ↔
    ((new = old ∨ S new) ∧ ∀ a, (a = old ∨ S a) → new ≤ a) := by
  constructor
  · rintro ⟨ho, hs, hw⟩
    refine ⟨hw, ?_⟩
    intro a ha
    rcases ha with rfl | ha
    · exact ho
    · exact hs a ha
  · rintro ⟨hw, hs⟩
    exact ⟨hs old (Or.inl rfl), fun a ha => hs a (Or.inr ha), hw⟩

#print axioms later_subset_of_lower_height
#print axioms disjoint_height_order
#print axioms disjoint_component_order
#print axioms overlap_intermediate
#print axioms record_parent_closure
#print axioms min_reach_iff
#print axioms no_later_anchor_reach
#print axioms exact_min_update

end PQScopeClusters50
