import Std

namespace CapBond47

def bit (b : Bool) : Nat := if b then 1 else 0

def aligned (B t : Bool) : Fin 4 :=
  ⟨2*bit B+bit t, by cases B <;> cases t <;> decide⟩

def opposite (B t : Bool) : Fin 4 := aligned (!B) (!t)

def residue (B t i : Bool) : Fin 4 :=
  ⟨(2*bit B+3+2*bit t+bit i)%4, Nat.mod_lt _ (by decide)⟩

def safe (B t : Bool) (x y : Fin 4) : Prop :=
  ∃ i : Bool, residue B t i ≠ x ∧ residue B t i ≠ y

instance (B t : Bool) (x y : Fin 4) : Decidable (safe B t x y) :=
  inferInstanceAs (Decidable (∃ i : Bool, residue B t i ≠ x ∧ residue B t i ≠ y))

def middle (r : Fin 4) : Bool := r.val % 2 == 1

def boundarySafe (genuine B t : Bool) (x y : Fin 4) : Prop :=
  if genuine then x ≠ y else safe B t x y

instance (genuine B t : Bool) (x y : Fin 4) : Decidable (boundarySafe genuine B t x y) := by
  unfold boundarySafe
  cases genuine <;> simp only [Bool.false_eq_true, if_false, if_true] <;> infer_instance

def reference (genuine B t : Bool) : Fin 4 :=
  if genuine then aligned B t else opposite B t

/-- The cap's two possible root residues are exactly its aligned and
opposite references. -/
theorem residue_partition : ∀ B t : Bool, ∀ x : Fin 4,
    (∃ i : Bool, residue B t i = x) ↔ x = aligned B t ∨ x = opposite B t := by decide

/-- Equal middle bits always give an allowed cap-root choice. -/
theorem equal_middle_safe : ∀ B t : Bool, ∀ x y : Fin 4,
    middle x = middle y → safe B t x y := by decide

/-- At a rigid terminal of a signed two-edge cut, cap failure is exact:
the terminal B equals the cap B and the far residue is the opposite
reference. A genuine edge uses the aligned reference instead. -/
theorem rigid_cap_failure : ∀ B D t : Bool, ∀ x : Fin 4,
    ¬ safe D t (aligned B t) x ↔ B = D ∧ x = opposite D t := by decide

theorem rigid_genuine_failure : ∀ B t : Bool, ∀ x : Fin 4,
    ¬ boundarySafe true B t (aligned B t) x ↔ x = aligned B t := by decide

theorem reference_middle : ∀ genuine B t : Bool,
    middle (reference genuine B t) = (t ^^ !genuine) := by decide

/-- If both possible exposing orientations fail at their rigid endpoints,
then the exterior middle relation differs from the prescribed relation
only if the sign differs from the prescribed terminal relation. -/
theorem matching_sign_not_double_failure : ∀ (g h B D t s delta : Bool),
    (t ^^ s) = delta →
    (middle (reference g B t) ^^ middle (reference h D s)) = (delta ^^ g ^^ h) := by decide

/-- Negative and positive reference pairs at equal B are distinct. -/
theorem reference_distinct : ∀ B t : Bool,
    aligned B t ≠ opposite B t := by decide

/-- If two caps of the same type share their internal port edge, their
root residues must be distinct; at least one is the opposite reference.
Consequently two external vertices cannot both equal that reference. -/
theorem double_cap_connector : ∀ B t i j : Bool, ∀ x y : Fin 4,
    residue B t i ≠ residue B t j →
    x ≠ residue B t i → y ≠ residue B t j →
    x ≠ opposite B t ∨ y ≠ opposite B t := by decide

/-- A single cap connecting two ports forbids simultaneous occurrence of
the aligned and opposite reference of its own type. -/
theorem mixed_connector : ∀ B t i : Bool, ∀ x y : Fin 4,
    x ≠ residue B t i → y ≠ residue B t i →
    x ≠ aligned B t ∨ y ≠ opposite B t := by decide

/-- Matching independent leaf gadgets suffice to avoid both collision
references at a cap-cap cut. -/
theorem matching_leaves_safe : ∀ B D t s : Bool, ∀ x y : Fin 4,
    x ≠ aligned B t → y ≠ aligned D s →
    safe B t x (opposite B t) ∧ safe D s y (opposite D s) := by decide

/-- If C is the common intrinsic side color parity, failure at both
orientations gives delta=1-C. Mixed leaf types contribute one more
unit of color parity, making the closure elementary-feasible. -/
theorem mixed_leaf_color_sum (C delta B D : Nat)
    (hC : C ≤ 1) (hd : delta ≤ 1) (hB : B ≤ 1) (hD : D ≤ 1)
    (hrel : delta ≠ C) (htype : B ≠ D) :
    (C+delta+B+D)%2 = 0 := by omega

/-- No three even-size cyclic intervals with intrinsic color parity one
can partition the even global proper-color sum. -/
theorem triple_interval_obstruction (a b c : Nat)
    (ha : a%2=1) (hb : b%2=1) (hc : c%2=1) :
    (a+b+c)%2 = 1 := by omega

#print axioms residue_partition
#print axioms equal_middle_safe
#print axioms rigid_cap_failure
#print axioms rigid_genuine_failure
#print axioms reference_middle
#print axioms matching_sign_not_double_failure
#print axioms reference_distinct
#print axioms double_cap_connector
#print axioms mixed_connector
#print axioms matching_leaves_safe
#print axioms mixed_leaf_color_sum
#print axioms triple_interval_obstruction

end CapBond47
