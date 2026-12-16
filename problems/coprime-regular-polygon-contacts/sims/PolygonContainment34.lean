import ContactTransfer34
import CircleIncidence34

/-!
# Literal four-coordinate containment and contact model

This module depends only on the two local Std-only certificates named above.
It identifies their finite affine inequalities with explicit coordinate
containment of vertices under c+M(w)eta, proves exact agreement of contact-label
counts, and derives injectivity and positive squared radius from noncollapse.

No regular-polygon hypothesis is assumed or hidden: the equivalences hold for
arbitrary explicit vertices, normals and support bounds.  To apply them to the
original regular-polygon problem one must still supply the geometric support
description, the appropriate vertex decomposition, and the bound on its
noncollapsed constituents.  Those existence/classification results, including
Smilansky's theorem, are outside this certificate.
-/

namespace PolygonContainment34

open Lean.Grind
open CircleIncidence34

set_option maxRecDepth 4096

def center {K : Type} (x : Fin 4 → K) : Point K := (x 0,x 1)
def multiplier {K : Type} (x : Fin 4 → K) : Point K := (x 2,x 3)

def pack {K : Type} (c w : Point K) : Fin 4 → K := fun i =>
  match i.val with
  | 0 => c.1
  | 1 => c.2
  | 2 => w.1
  | _ => w.2

def supportRow {K : Type} [Field K] (eta normal : Point K) : Fin 4 → K := fun i =>
  match i.val with
  | 0 => normal.1
  | 1 => normal.2
  | 2 => normal.1*eta.1+normal.2*eta.2
  | _ => -normal.1*eta.2+normal.2*eta.1

theorem center_pack {K : Type} (c w : Point K) : center (pack c w)=c := by
  cases c
  rfl

theorem multiplier_pack {K : Type} (c w : Point K) : multiplier (pack c w)=w := by
  cases w
  rfl

/-- The four explicit support coefficients evaluate to the literal geometric
support value, using ContactTransfer34's actual recursively defined sum. -/
theorem supportRow_eval {K : Type} [Field K]
    (eta normal : Point K) (x : Fin 4 → K) :
    ContactTransfer34.affineEval 4 (supportRow eta normal) 0 x =
      dot normal (similarity (center x) (multiplier x) eta) := by
  rw [similarity_support_placement_row]
  change 0 + (normal.1*x 0 + (normal.2*x 1 +
    ((normal.1*eta.1+normal.2*eta.2)*x 2 +
     ((-normal.1*eta.2+normal.2*eta.1)*x 3 + 0)))) =
    normal.1*x 0 + normal.2*x 1 +
      (normal.1*eta.1+normal.2*eta.2)*x 2 +
      (-normal.1*eta.2+normal.2*eta.1)*x 3
  grind

def GeometricContainment {K : Type} [Field K] [LE K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) : Prop :=
  ∀ i j, dot (normals j) (similarity (center x) (multiplier x) (vertices i)) ≤ bounds j

def AffineContainment {K : Type} [Field K] [LE K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) : Prop :=
  ∀ i j, ContactTransfer34.affineEval 4 (supportRow (vertices i) (normals j)) 0 x ≤ bounds j

/-- Literal containment equivalence: no hypothesis of correspondence is used. -/
theorem containment_iff {K : Type} [Field K] [LE K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) :
    AffineContainment N M vertices normals bounds x ↔
      GeometricContainment N M vertices normals bounds x := by
  unfold AffineContainment GeometricContainment
  simp only [supportRow_eval]

def GeometricContact {K : Type} [Field K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) (i : Fin N) : Prop :=
  ∃ j, dot (normals j) (similarity (center x) (multiplier x) (vertices i)) = bounds j

noncomputable def geometricContactCount {K : Type} [Field K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) : Nat :=
  ContactTransfer34.finiteCount N (GeometricContact N M vertices normals bounds x)

/-- Each vertex label contacts some geometric support line exactly when the
corresponding affine constraint family has a contact in ContactTransfer34. -/
theorem contact_iff {K : Type} [Field K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) (i : Fin N) :
    ContactTransfer34.HasContact 4 N M
      (fun p q => supportRow (vertices p) (normals q)) (fun _ _ => 0)
      (fun _ q => bounds q) x i ↔
      GeometricContact N M vertices normals bounds x i := by
  unfold ContactTransfer34.HasContact GeometricContact
  simp only [supportRow_eval]

/-- Exact equality of finite contact-vertex counts, including vertices that
contact more than one support line. -/
theorem contactCount_eq {K : Type} [Field K] (N M : Nat)
    (vertices : Fin N → Point K) (normals : Fin M → Point K)
    (bounds : Fin M → K) (x : Fin 4 → K) :
    ContactTransfer34.contactCount 4 N M
      (fun p q => supportRow (vertices p) (normals q)) (fun _ _ => 0)
      (fun _ q => bounds q) x = geometricContactCount N M vertices normals bounds x := by
  unfold ContactTransfer34.contactCount geometricContactCount
  congr 1
  funext i
  exact propext (contact_iff N M vertices normals bounds x i)

theorem noncollapsed_iff {K : Type} [Field K] (x : Fin 4 → K) :
    ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4) x ↔
      (multiplier x).1 ≠ 0 ∨ (multiplier x).2 ≠ 0 := by
  rfl

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

/-- The actual squared similarity scale is strictly positive in every
noncollapsed placement. -/
theorem noncollapsed_positive_radius (x : Fin 4 → K)
    (h : ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4) x) :
    0 < normSq (multiplier x) := by
  have hn := normSq_nonzero (multiplier x) ((noncollapsed_iff x).mp h)
  have hx : 0 ≤ (multiplier x).1^2 := OrderedRing.sq_nonneg
  have hy : 0 ≤ (multiplier x).2^2 := OrderedRing.sq_nonneg
  unfold normSq at *
  grind

/-- A nonzero complex multiplier gives an injective literal planar similarity. -/
theorem noncollapsed_similarity_injective (x : Fin 4 → K)
    (h : ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4) x)
    (p q : Point K)
    (heq : similarity (center x) (multiplier x) p =
      similarity (center x) (multiplier x) q) : p=q := by
  have hn := normSq_nonzero (multiplier x) ((noncollapsed_iff x).mp h)
  have hx := congrArg Prod.fst heq
  have hy := congrArg Prod.snd heq
  have hxp : normSq (multiplier x)*(p.1-q.1)=0 := by
    unfold normSq similarity at *
    grind
  have hyp : normSq (multiplier x)*(p.2-q.2)=0 := by
    unfold normSq similarity at *
    grind
  apply Prod.ext <;> grind

/-- Pairwise distinct original vertices remain pairwise distinct, so the
finite label count really counts distinct geometric image vertices. -/
theorem noncollapsed_distinct_vertices (N : Nat) (vertices : Fin N → Point K)
    (x : Fin 4 → K)
    (h : ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4) x)
    (hv : ∀ i j, i ≠ j → vertices i ≠ vertices j) :
    ∀ i j, i ≠ j →
      similarity (center x) (multiplier x) (vertices i) ≠
        similarity (center x) (multiplier x) (vertices j) := by
  intro i j hij heq
  exact hv i j hij (noncollapsed_similarity_injective x h (vertices i) (vertices j) heq)

/-- The actual image of every unit-circle vertex lies on the same circle
of strictly positive squared radius for noncollapsed placements. -/
theorem noncollapsed_unit_image (x : Fin 4 → K) (eta : Point K)
    (h : ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4) x)
    (heta : UnitCircle eta) :
    0 < normSq (multiplier x) ∧
      distanceSq (similarity (center x) (multiplier x) eta) (center x) =
        normSq (multiplier x) :=
  ⟨noncollapsed_positive_radius x h,
   similarity_unit_circle (center x) (multiplier x) eta heta⟩

/-- Full literal-coordinate version of the finite transfer theorem.  It
assumes geometric containment only for the actual constituent placements and
a contact-count bound only for their noncollapsed members.  The active-contact
inheritance and agreement of the geometric and affine counts are proved. -/
theorem geometric_all_placement_bound (n N M B : Nat)
    (weights : Fin n → K) (parts : Fin n → Fin 4 → K)
    (vertices : Fin N → Point K) (normals : Fin M → Point K) (bounds : Fin M → K)
    (hpositive : ∀ i, 0 < weights i) (hnormalized : ContactTransfer34.finiteSum n weights=1)
    (hfeasible : ∀ i, GeometricContainment N M vertices normals bounds (parts i))
    (hshape : ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4)
      (ContactTransfer34.mixture n 4 weights parts))
    (hbound : ∀ i, ContactTransfer34.Noncollapsed (2 : Fin 4) (3 : Fin 4) (parts i) →
      geometricContactCount N M vertices normals bounds (parts i) ≤ B) :
    geometricContactCount N M vertices normals bounds
      (ContactTransfer34.mixture n 4 weights parts) ≤ B := by
  have haf (i) := (containment_iff N M vertices normals bounds (parts i)).mpr (hfeasible i)
  have h := ContactTransfer34.all_placement_contact_bound n 4 N M B weights parts
    (fun p q => supportRow (vertices p) (normals q)) (fun _ _ => 0)
    (fun _ q => bounds q) 2 3 hpositive hnormalized
    (fun i p q => haf i p q) hshape (fun i hi => by
      rw [contactCount_eq]
      exact hbound i hi)
  rw [contactCount_eq] at h
  exact h

end Ordered

end PolygonContainment34

#print axioms PolygonContainment34.supportRow_eval
#print axioms PolygonContainment34.containment_iff
#print axioms PolygonContainment34.contact_iff
#print axioms PolygonContainment34.contactCount_eq
#print axioms PolygonContainment34.noncollapsed_iff
#print axioms PolygonContainment34.noncollapsed_positive_radius
#print axioms PolygonContainment34.noncollapsed_similarity_injective
#print axioms PolygonContainment34.noncollapsed_distinct_vertices
#print axioms PolygonContainment34.noncollapsed_unit_image
#print axioms PolygonContainment34.geometric_all_placement_bound
#check PolygonContainment34.geometric_all_placement_bound
