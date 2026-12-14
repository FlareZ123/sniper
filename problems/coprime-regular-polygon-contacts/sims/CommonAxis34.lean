import PolygonContainment34

/-!
# Literal reflection transfer for a four-contact placement

The planar reflection is T_a(z)=2(a dot z)a-z for an actual unit vector a.
For outer axis a and inner axis b, the multiplier-coordinate axis is the actual
complex product gamma=a*conj(b).  The four-coordinate reflection sends
(c,w) to (T_a(c),T_gamma(w)).  Its action on literal support rows is proved
algebraically.  A unique solution of four explicit contact equalities, whose
vertices/normals/bounds are closed under these actual reflections, is fixed.
The resulting similarity then intertwines the actual two planar reflections.

External: a regular vertex-set's reflection invariance, the support-system
uniqueness supplied by the selected vertex, and Smilansky's lattice-axis
classification.  No common-axis conclusion or incidence transport is assumed.
-/

namespace CommonAxis34

open Lean.Grind CircleIncidence34 PolygonContainment34

set_option maxHeartbeats 0
set_option maxRecDepth 4096

def reflection {K : Type} [Field K] (a z : Point K) : Point K :=
  (2*dot a z*a.1-z.1, 2*dot a z*a.2-z.2)

/-- The multiplier axis is a*conj(b), in literal real coordinates. -/
def multiplierAxis {K : Type} [Field K] (a b : Point K) : Point K :=
  (a.1*b.1+a.2*b.2, a.2*b.1-a.1*b.2)

def placementReflection {K : Type} [Field K] (a b : Point K)
    (x : Fin 4 → K) : Fin 4 → K :=
  pack (reflection a (center x)) (reflection (multiplierAxis a b) (multiplier x))

theorem reflection_dot {K : Type} [Field K] (a z t : Point K)
    (ha : UnitCircle a) : dot (reflection a z) (reflection a t)=dot z t := by
  unfold reflection dot UnitCircle normSq at *
  grind

theorem reflection_involution {K : Type} [Field K] (a z : Point K)
    (ha : UnitCircle a) : reflection a (reflection a z)=z := by
  apply Prod.ext <;> unfold reflection dot UnitCircle normSq at * <;> grind

theorem reflection_normSq {K : Type} [Field K] (a z : Point K)
    (ha : UnitCircle a) : normSq (reflection a z)=normSq z := by
  have h := reflection_dot a z z ha
  unfold normSq dot at *
  grind

theorem multiplierAxis_unit {K : Type} [Field K] (a b : Point K)
    (ha : UnitCircle a) (hb : UnitCircle b) : UnitCircle (multiplierAxis a b) := by
  unfold UnitCircle normSq multiplierAxis at *
  grind

/-- Fundamental literal covariance of c+M(w)eta under the two reflections. -/
theorem reflection_similarity {K : Type} [Field K] (a b c w eta : Point K)
    (ha : UnitCircle a) (hb : UnitCircle b) :
    reflection a (similarity c w eta) =
      similarity (reflection a c) (reflection (multiplierAxis a b) w) (reflection b eta) := by
  apply Prod.ext <;>
    unfold reflection similarity dot multiplierAxis UnitCircle normSq at * <;> grind

/-- Reflection of both the support normal and its image point preserves the
support value, with the placement reflection computed from coordinates. -/
theorem reflected_support_value {K : Type} [Field K]
    (a b normal c w eta : Point K) (ha : UnitCircle a) (hb : UnitCircle b) :
    dot (reflection a normal)
      (similarity (reflection a c) (reflection (multiplierAxis a b) w) (reflection b eta)) =
        dot normal (similarity c w eta) := by
  rw [← reflection_similarity a b c w eta ha hb]
  exact reflection_dot a normal (similarity c w eta) ha

/-- Equivalent transport with the original support row on the left. -/
theorem support_value_transport {K : Type} [Field K]
    (a b normal c w eta : Point K) (ha : UnitCircle a) (hb : UnitCircle b) :
    dot normal (similarity (reflection a c) (reflection (multiplierAxis a b) w) eta) =
      dot (reflection a normal) (similarity c w (reflection b eta)) := by
  have h := reflected_support_value a b (reflection a normal) c w (reflection b eta) ha hb
  rw [reflection_involution a normal ha,reflection_involution b eta hb] at h
  exact h

/-- Exact support-row identity in the existing four-coordinate formalization. -/
theorem supportRow_transport {K : Type} [Field K]
    (a b normal eta : Point K) (x : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b) :
    ContactTransfer34.affineEval 4 (supportRow eta normal) 0 (placementReflection a b x) =
      ContactTransfer34.affineEval 4 (supportRow (reflection b eta) (reflection a normal)) 0 x := by
  rw [supportRow_eval,supportRow_eval]
  unfold placementReflection
  rw [center_pack,multiplier_pack]
  exact support_value_transport a b normal (center x) (multiplier x) eta ha hb

theorem pack_center_multiplier {K : Type} (x : Fin 4 → K) :
    pack (center x) (multiplier x)=x := by
  funext i
  obtain ⟨k,hk⟩ := i
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> rfl

/-- The actual map on the four placement coordinates is an involution. -/
theorem placementReflection_involution {K : Type} [Field K]
    (a b : Point K) (x : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b) :
    placementReflection a b (placementReflection a b x)=x := by
  have hg := multiplierAxis_unit a b ha hb
  unfold placementReflection
  rw [center_pack,multiplier_pack,reflection_involution a (center x) ha,
    reflection_involution (multiplierAxis a b) (multiplier x) hg]
  exact pack_center_multiplier x

/-- Actual four-coordinate inner product, using the existing finite sum. -/
def placementDot {K : Type} [Field K] (x y : Fin 4 → K) : K :=
  ContactTransfer34.finiteSum 4 (fun i => x i*y i)

theorem placementDot_split {K : Type} [Field K] (x y : Fin 4 → K) :
    placementDot x y = dot (center x) (center y) + dot (multiplier x) (multiplier y) := by
  change x 0*y 0+(x 1*y 1+(x 2*y 2+(x 3*y 3+0))) =
    (x 0*y 0+x 1*y 1)+(x 2*y 2+x 3*y 3)
  grind

/-- The actual four-coordinate row map is orthogonal, in addition to being
involutive; this follows from the literal two planar dot-product identities. -/
theorem placementReflection_dot {K : Type} [Field K]
    (a b : Point K) (x y : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b) :
    placementDot (placementReflection a b x) (placementReflection a b y)=placementDot x y := by
  have hg := multiplierAxis_unit a b ha hb
  simp only [placementDot_split,placementReflection,center_pack,multiplier_pack]
  rw [reflection_dot a (center x) (center y) ha,
    reflection_dot (multiplierAxis a b) (multiplier x) (multiplier y) hg]

/-- Four actual vertex/normal contact equations, not an abstract invariant-set
predicate.  The bounds may differ between the four contact rows. -/
def FourContacts {K : Type} [Field K]
    (vertices normals : Fin 4 → Point K) (bounds : Fin 4 → K) (x : Fin 4 → K) : Prop :=
  ∀ i, ContactTransfer34.affineEval 4 (supportRow (vertices i) (normals i)) 0 x = bounds i

/-- Explicit geometric closure of the four rows suffices to preserve their
solutions.  A pre-supplied support-row invariance identity is not assumed. -/
theorem fourContacts_preserved {K : Type} [Field K]
    (a b : Point K) (vertices normals : Fin 4 → Point K) (bounds : Fin 4 → K)
    (sigma : Fin 4 → Fin 4) (x : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b)
    (hvertices : ∀ i, vertices (sigma i)=reflection b (vertices i))
    (hnormals : ∀ i, normals (sigma i)=reflection a (normals i))
    (hbounds : ∀ i, bounds (sigma i)=bounds i) (hx : FourContacts vertices normals bounds x) :
    FourContacts vertices normals bounds (placementReflection a b x) := by
  intro i
  rw [supportRow_transport a b (normals i) (vertices i) x ha hb]
  rw [← hvertices i,← hnormals i]
  exact (hx (sigma i)).trans (hbounds i)

/-- Uniqueness of the literal four-equation solution forces it to be fixed
by the actual coordinate reflection. -/
theorem unique_four_contact_solution_fixed {K : Type} [Field K]
    (a b : Point K) (vertices normals : Fin 4 → Point K) (bounds : Fin 4 → K)
    (sigma : Fin 4 → Fin 4) (x : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b)
    (hvertices : ∀ i, vertices (sigma i)=reflection b (vertices i))
    (hnormals : ∀ i, normals (sigma i)=reflection a (normals i))
    (hbounds : ∀ i, bounds (sigma i)=bounds i) (hx : FourContacts vertices normals bounds x)
    (hunique : ∀ y, FourContacts vertices normals bounds y → y=x) :
    placementReflection a b x=x :=
  hunique _ (fourContacts_preserved a b vertices normals bounds sigma x ha hb
    hvertices hnormals hbounds hx)

/-- A fixed four-coordinate placement intertwines the two literal planar
reflections, on every point of the plane. -/
theorem fixed_placement_intertwines {K : Type} [Field K]
    (a b : Point K) (x : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b)
    (hfixed : placementReflection a b x=x) (eta : Point K) :
    reflection a (similarity (center x) (multiplier x) eta) =
      similarity (center x) (multiplier x) (reflection b eta) := by
  have hc := congrArg center hfixed
  have hw := congrArg multiplier hfixed
  unfold placementReflection at hc hw
  rw [center_pack] at hc
  rw [multiplier_pack] at hw
  rw [reflection_similarity a b (center x) (multiplier x) eta ha hb,hc,hw]

/-- Complete unique-contact-to-intertwining transfer.  The geometric row closure
and linear-system uniqueness are the remaining external inputs. -/
theorem unique_four_contacts_intertwine {K : Type} [Field K]
    (a b : Point K) (vertices normals : Fin 4 → Point K) (bounds : Fin 4 → K)
    (sigma : Fin 4 → Fin 4) (x : Fin 4 → K) (ha : UnitCircle a) (hb : UnitCircle b)
    (hvertices : ∀ i, vertices (sigma i)=reflection b (vertices i))
    (hnormals : ∀ i, normals (sigma i)=reflection a (normals i))
    (hbounds : ∀ i, bounds (sigma i)=bounds i) (hx : FourContacts vertices normals bounds x)
    (hunique : ∀ y, FourContacts vertices normals bounds y → y=x) :
    ∀ eta, reflection a (similarity (center x) (multiplier x) eta) =
      similarity (center x) (multiplier x) (reflection b eta) := by
  have hf := unique_four_contact_solution_fixed a b vertices normals bounds sigma x ha hb
    hvertices hnormals hbounds hx hunique
  exact fixed_placement_intertwines a b x ha hb hf

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

/-- Over an ordered field, fixedness means actual alignment with the unit axis,
expressed by the vanishing coordinate cross product. -/
theorem reflection_fixed_iff_axis (a z : Point K) (ha : UnitCircle a) :
    reflection a z=z ↔ a.1*z.2-a.2*z.1=0 := by
  have htwo : (2 : K) ≠ 0 := by grind
  constructor
  · intro h
    have hx := congrArg Prod.fst h
    have hy := congrArg Prod.snd h
    unfold reflection dot at hx hy
    grind
  · intro h
    apply Prod.ext <;> unfold reflection dot UnitCircle normSq at * <;> grind

/-- The fixed placement yields the literal two axis-alignment equations for
its center and multiplier; the latter axis is a*conj(b), as required. -/
theorem fixed_placement_axes (a b : Point K) (x : Fin 4 → K)
    (ha : UnitCircle a) (hb : UnitCircle b) (hfixed : placementReflection a b x=x) :
    a.1*(center x).2-a.2*(center x).1=0 ∧
      (multiplierAxis a b).1*(multiplier x).2-
        (multiplierAxis a b).2*(multiplier x).1=0 := by
  have hc := congrArg center hfixed
  have hw := congrArg multiplier hfixed
  unfold placementReflection at hc hw
  rw [center_pack] at hc
  rw [multiplier_pack] at hw
  exact ⟨(reflection_fixed_iff_axis a (center x) ha).mp hc,
    (reflection_fixed_iff_axis (multiplierAxis a b) (multiplier x)
      (multiplierAxis_unit a b ha hb)).mp hw⟩

/-- Literal alignment assumptions also directly yield intertwining.  The
multiplier axis is computed as a*conj(b), rather than postulated as a common-axis
property of the whole similarity. -/
theorem axes_intertwine (a b c w : Point K) (ha : UnitCircle a) (hb : UnitCircle b)
    (hc : a.1*c.2-a.2*c.1=0)
    (hw : (multiplierAxis a b).1*w.2-(multiplierAxis a b).2*w.1=0)
    (eta : Point K) :
    reflection a (similarity c w eta)=similarity c w (reflection b eta) := by
  have hcf := (reflection_fixed_iff_axis a c ha).mpr hc
  have hwf := (reflection_fixed_iff_axis (multiplierAxis a b) w
    (multiplierAxis_unit a b ha hb)).mpr hw
  rw [reflection_similarity a b c w eta ha hb,hcf,hwf]

end Ordered

end CommonAxis34

#print axioms CommonAxis34.reflection_dot
#print axioms CommonAxis34.reflection_involution
#print axioms CommonAxis34.reflection_normSq
#print axioms CommonAxis34.multiplierAxis_unit
#print axioms CommonAxis34.reflection_similarity
#print axioms CommonAxis34.supportRow_transport
#print axioms CommonAxis34.placementReflection_involution
#print axioms CommonAxis34.fourContacts_preserved
#print axioms CommonAxis34.unique_four_contact_solution_fixed
#print axioms CommonAxis34.fixed_placement_intertwines
#print axioms CommonAxis34.unique_four_contacts_intertwine
#print axioms CommonAxis34.reflection_fixed_iff_axis
#print axioms CommonAxis34.fixed_placement_axes
#check CommonAxis34.unique_four_contacts_intertwine

#print axioms CommonAxis34.placementReflection_dot
#print axioms CommonAxis34.axes_intertwine
