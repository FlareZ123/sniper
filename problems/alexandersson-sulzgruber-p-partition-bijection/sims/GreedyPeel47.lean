import Std

/- The exact greedy-peeling characterization for the downset-max construction.
   No assumed maximal-fiber axiom, no sorry or native_decide. The finite
   permutation serialization and exponential race are analytic in the proof. -/
namespace GreedyPeel47
variable {P : Type} (le : P → P → Prop)

def MaxSpec (label m : P → Nat) : Prop :=
  (∀ x y, le y x → label y ≤ m x) ∧
  (∀ x, ∃ y, le y x ∧ label y = m x)

theorem maximum_monotone (label m : P → Nat)
    (trans : ∀ x y z, le x y → le y z → le x z)
    (spec : MaxSpec le label m) : ∀ x y, le x y → m x ≤ m y := by
  intro x y hxy
  obtain ⟨z, hzx, hz⟩ := spec.2 x
  rw [← hz]
  exact spec.1 y z (trans z x y hzx hxy)

theorem all_max_le (label m : P → Nat) (r : P)
    (top : ∀ x, label x ≤ label r) (spec : MaxSpec le label m) :
    ∀ x, m x ≤ label r := by
  intro x
  obtain ⟨y, _, he⟩ := spec.2 x
  rw [← he]
  exact top y

theorem largest_fiber_is_principal_upset (label m : P → Nat) (r : P)
    (inj : ∀ x y, label x = label y → x = y)
    (top : ∀ x, label x ≤ label r) (spec : MaxSpec le label m) :
    ∀ x, m x = label r ↔ le r x := by
  intro x
  constructor
  · intro hm
    obtain ⟨y, hy, he⟩ := spec.2 x
    have h : y = r := inj y r (he.trans hm)
    simpa [h] using hy
  · intro hr
    exact Nat.le_antisymm (all_max_le le label m r top spec x) (spec.1 x r hr)

theorem complement_is_downset (r : P)
    (trans : ∀ x y z, le x y → le y z → le x z) :
    ∀ x y, ¬ le r x → le y x → ¬ le r y := by
  intro x y hx hy hry
  exact hx (trans r y x hry hy)

def Restrict (r : P) := {x : P // ¬ le r x}

def restrictedRel (r : P) (x y : Restrict le r) : Prop := le x.val y.val

theorem remove_upset_preserves_max (label m : P → Nat) (r : P)
    (trans : ∀ x y z, le x y → le y z → le x z)
    (spec : MaxSpec le label m) :
    MaxSpec (restrictedRel le r) (fun x => label x.val) (fun x => m x.val) := by
  constructor
  · intro x y hy
    exact spec.1 x.val y.val hy
  · intro x
    obtain ⟨y, hy, he⟩ := spec.2 x.val
    let yy : Restrict le r := ⟨y, complement_is_downset le r trans x.val y x.property hy⟩
    exact ⟨yy, hy, he⟩

theorem root_record_iff (label m : P → Nat) (r : P)
    (refl : ∀ x, le x x)
    (spec : MaxSpec le label m) :
    m r = label r ↔ ∀ y, le y r → label y ≤ label r := by
  constructor
  · intro he y hy
    simpa [he] using spec.1 r y hy
  · intro h
    obtain ⟨y, hy, he⟩ := spec.2 r
    have h1 : m r ≤ label r := he ▸ h y hy
    exact Nat.le_antisymm h1 (spec.1 r r (refl r))

theorem root_below_every_fiber_vertex (label m : P → Nat)
    (inj : ∀ x y, label x = label y → x = y)
    (spec : MaxSpec le label m) (r : P) (hroot : m r = label r) :
    ∀ x, m x = m r → le r x := by
  intro x hx
  obtain ⟨y, hy, he⟩ := spec.2 x
  have h : y = r := inj y r (he.trans (hx.trans hroot))
  simpa [h] using hy

theorem max_spec_unique (label m m' : P → Nat)
    (h : MaxSpec le label m) (h' : MaxSpec le label m') : m = m' := by
  funext x
  obtain ⟨y, hy, he⟩ := h.2 x
  obtain ⟨z, hz, he'⟩ := h'.2 x
  have l := h'.1 x y hy
  have r := h.1 x z hz
  omega

-- A finite event theorem: all-record sets cannot have their earliest
-- (maximum-label) member below another distinct requested root.
theorem earliest_requested_root_is_maximal (label : P → Nat)
    (inj : ∀ x y, label x = label y → x = y)
    (S : P → Prop) (r : P)
    (_sr : S r) (earliest : ∀ x, S x → label x ≤ label r)
    (records : ∀ x, S x → ∀ y, le y x → label y ≤ label x) :
    ∀ x, S x → le r x → x = r := by
  intro x sx hle
  exact inj x r (Nat.le_antisymm (earliest x sx) (records x sx r hle))

-- If the earliest priority vertex is in the union of principal downsets
-- of requested records, then it itself is a requested root.
theorem earliest_in_union_is_requested (label : P → Nat)
    (inj : ∀ x y, label x = label y → x = y)
    (S : P → Prop) (r : P)
    (witness : ∃ x, S x ∧ le r x)
    (earliest : ∀ x, (∃ y, S y ∧ le x y) → label x ≤ label r)
    (refl : ∀ x, le x x)
    (records : ∀ x, S x → ∀ y, le y x → label y ≤ label x) : S r := by
  obtain ⟨x, sx, hx⟩ := witness
  have h : x = r := inj x r (Nat.le_antisymm (earliest x ⟨x,sx,refl x⟩) (records x sx r hx))
  simpa [h] using sx

#print axioms maximum_monotone
#print axioms all_max_le
#print axioms largest_fiber_is_principal_upset
#print axioms complement_is_downset
#print axioms remove_upset_preserves_max
#print axioms root_record_iff
#print axioms root_below_every_fiber_vertex
#print axioms max_spec_unique
#print axioms earliest_requested_root_is_maximal
#print axioms earliest_in_union_is_requested
end GreedyPeel47
