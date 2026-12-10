import Std

/-! Logical core of the all-exponent zero primitive W2, d=5 theorem.
The Fourier reduction, slab rigidity, and the degree bounds are analytic.
All statements here concern their explicit finite residue/count consequences. -/
namespace ZeroFiveResidue42

inductive Part3 where
  | discrete | ab | ac | bc | all
  deriving DecidableEq

def isoA : Part3 -> Prop
  | .discrete | .bc => True
  | _ => False

def isoB : Part3 -> Prop
  | .discrete | .ac => True
  | _ => False

def isoC : Part3 -> Prop
  | .discrete | .ab => True
  | _ => False

theorem distinct_partition_patterns (p q r : Part3)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (hp : p ≠ .all) (hq : q ≠ .all) (hr : r ≠ .all) :
    ((isoC p ∧ isoC q) ∨ (isoC p ∧ isoC r) ∨ (isoC q ∧ isoC r)) ∨
    ((isoC p ∧ isoB q ∧ isoA r) ∨ (isoC p ∧ isoB r ∧ isoA q) ∨
     (isoC q ∧ isoB p ∧ isoA r) ∨ (isoC q ∧ isoB r ∧ isoA p) ∨
     (isoC r ∧ isoB p ∧ isoA q) ∨ (isoC r ∧ isoB q ∧ isoA p)) := by
  cases p <;> cases q <;> cases r <;> simp_all [isoA, isoB, isoC]

def nz {X Y Z : Type} (zx : X) (zy : Y) (zz : Z) (x : X) (y : Y) (z : Z) : Prop :=
  x ≠ zx ∨ y ≠ zy ∨ z ≠ zz

/-- The terminal label is absent on axes. If its multiplicity is invariant
in two primary directions, transport to an axis forces it to vanish. -/
theorem two_directions_vanish {X Y Z : Type} (zx : X) (zy : Y) (zz : Z)
    (x0 : X) (hx0 : x0 ≠ zx) (c : X -> Y -> Z -> Nat)
    (cx : ∀ x x' y z, nz zx zy zz x y z -> nz zx zy zz x' y z -> c x y z = c x' y z)
    (cy : ∀ x y y' z, nz zx zy zz x y z -> nz zx zy zz x y' z -> c x y z = c x y' z)
    (axisX : ∀ x, c x zy zz = 0) (axisZ : ∀ z, c zx zy z = 0) :
    ∀ x y z, nz zx zy zz x y z -> c x y z = 0 := by
  intro x y z hn
  have h1 := cx x x0 y z hn (Or.inl hx0)
  have h2 := cy x0 y zy z (Or.inl hx0) (Or.inl hx0)
  by_cases hz : z = zz
  · subst z
    exact h1.trans (h2.trans (axisX x0))
  · have h3 := cx x0 zx zy z (Or.inl hx0) (Or.inr (Or.inr hz))
    exact h1.trans (h2.trans (h3.trans (axisZ z)))

/-- Three distinct residue classes with multiplicities summing to two.
The complementary invariances imply a rectangular additive identity for
C on a nonzero anchored slice. Axis vanishing then eliminates C. -/
theorem three_directions_vanish {X Y Z : Type} (zx : X) (zy : Y) (zz : Z)
    (x0 : X) (hx0 : x0 ≠ zx) (a b c : X -> Y -> Z -> Nat)
    (cx : ∀ x x' y z, nz zx zy zz x y z -> nz zx zy zz x' y z -> c x y z = c x' y z)
    (byInv : ∀ x y y' z, nz zx zy zz x y z -> nz zx zy zz x y' z -> b x y z = b x y' z)
    (az : ∀ x y z z', nz zx zy zz x y z -> nz zx zy zz x y z' -> a x y z = a x y z')
    (total : ∀ x y z, nz zx zy zz x y z -> a x y z + b x y z + c x y z = 2)
    (axisX : ∀ x, c x zy zz = 0) (axisY : ∀ y, c zx y zz = 0)
    (axisZ : ∀ z, c zx zy z = 0) :
    ∀ x y z, nz zx zy zz x y z -> c x y z = 0 := by
  intro x y z hn
  have cy0 : c x0 y zz = 0 := by
    by_cases hy : y = zy
    · rw [hy]; exact axisX x0
    · exact (cx x0 zx y zz (Or.inl hx0) (Or.inr (Or.inl hy))).trans (axisY y)
  have cz0 : c x0 zy z = 0 := by
    by_cases hz : z = zz
    · rw [hz]; exact axisX x0
    · exact (cx x0 zx zy z (Or.inl hx0) (Or.inr (Or.inr hz))).trans (axisZ z)
  have h00 := total x0 zy zz (Or.inl hx0)
  have h10 := total x0 y zz (Or.inl hx0)
  have h01 := total x0 zy z (Or.inl hx0)
  have h11 := total x0 y z (Or.inl hx0)
  have ha0 := az x0 zy z zz (Or.inl hx0) (Or.inl hx0)
  have ha1 := az x0 y z zz (Or.inl hx0) (Or.inl hx0)
  have hb0 := byInv x0 y zy zz (Or.inl hx0) (Or.inl hx0)
  have hb1 := byInv x0 y zy z (Or.inl hx0) (Or.inl hx0)
  have hc00 := axisX x0
  have hc11 : c x0 y z = 0 := by omega
  exact (cx x x0 y z hn (Or.inl hx0)).trans hc11

/-- Trace equality of (1,2) and (2,3) is impossible for distinct labels. -/
theorem unequal_consecutive_traces (l1 l2 l3 : Int) (h : l1 ≠ l3) :
    l1 + l2 ≠ l2 + l3 := by omega

/-- In the full-W3 branch a W2-containing coatom has pair (2,x),
with x from grades 2,3,4. Exact trace equality with (3,3) forces x=4. -/
theorem coatom_trace_forces_four (l : Nat -> Int) (x : Nat)
    (hx : 2 ≤ x ∧ x ≤ 4) (h23 : l 2 ≠ l 3)
    (ht : l 2 + l x = 2 * l 3) : x = 4 := by
  have hs : x = 2 ∨ x = 3 ∨ x = 4 := by omega
  rcases hs with rfl | rfl | rfl <;> omega

/-- The equality forced by comparable residue partitions identifies the
fourth residue with the third whenever the second equals the third. -/
theorem trace_collapses_four (a b c p : Int) (ht : a + c = 2*b)
    (hab : a % p = b % p) : c % p = b % p := by
  have h : p ∣ a-b := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hab |> Int.dvd_iff_emod_eq_zero.mpr
  have he : c-b = -(a-b) := by omega
  have hd : p ∣ c-b := by
    obtain ⟨k,hk⟩ := h
    refine ⟨-k, ?_⟩
    rw [he,hk,Int.mul_neg]
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.dvd_iff_emod_eq_zero.mp hd)

/-- With low labels 1,2,3 merged and label 4 separated, a non-isolated
label 5 has exactly two possible locations. -/
theorem fifth_location {R : Type} (r : Fin 5 -> R)
    (h12 : r 0 = r 1) (h23 : r 1 = r 2) (h34 : r 2 ≠ r 3)
    (h5 : r 4 = r 0 ∨ r 4 = r 1 ∨ r 4 = r 2 ∨ r 4 = r 3) :
    (r 4 = r 0 ∧ r 4 ≠ r 3) ∨ (r 4 = r 3 ∧ r 4 ≠ r 0) := by
  rcases h5 with h | h | h | h
  · exact Or.inl ⟨h, fun he => h34 ((h12.trans h23).symm.trans (h.symm.trans he))⟩
  · have h' := h.trans h12.symm
    exact Or.inl ⟨h', fun he => h34 (h23.symm.trans (h.symm.trans he))⟩
  · exact Or.inl ⟨h.trans (h12.trans h23).symm, fun he => h34 (h.symm.trans he)⟩
  · exact Or.inr ⟨h, fun he => h34 ((h12.trans h23).symm.trans (he.symm.trans h))⟩

/-- Final two-step transport in the full-W3 case: the q-unit replacement
preserves the combined multiplicity of grades 4,5, and contains no 5;
the p-unit replacement preserves grade 4 and must contain no 4. -/
theorem full_transport (a4 a5 b4 b5 c4 : Nat)
    (h5 : a5 > 0) (hq : a4 + a5 = b4 + b5) (hb : b5 = 0)
    (hp : b4 = c4) (hc : c4 = 0) : False := by omega

#print axioms distinct_partition_patterns
#print axioms two_directions_vanish
#print axioms three_directions_vanish
#print axioms unequal_consecutive_traces
#print axioms coatom_trace_forces_four
#print axioms trace_collapses_four
#print axioms fifth_location
#print axioms full_transport
end ZeroFiveResidue42
