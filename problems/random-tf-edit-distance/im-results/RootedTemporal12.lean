import Std

/-! Independent finite structural certificate for the all-rooted overlap argument.
The predicates are actual label sets.  Event indices identify normalized point
identities (rather than occurrences in queries).  No probability or asymptotic
claim is encoded here. -/
namespace RootedTemporal12

universe u v
abbrev LabelSet (α : Type u) := α → Prop

def Included {α : Type u} (A B : LabelSet α) : Prop :=
  ∀ x, A x → B x

def Disjoint {α : Type u} (A B : LabelSet α) : Prop :=
  ∀ x, A x → B x → False

structure Event (α : Type u) where
  newLabels : LabelSet α
  anchors : LabelSet α
  feature : LabelSet α → Prop
  feature_support : ∀ F, feature F → ∀ x, F x → newLabels x ∨ anchors x
  feature_new : ∀ F, feature F → ∃ x, F x ∧ newLabels x

/-- First-accident incidence lemma: a shared feature's earlier new labels
cannot be anchors of the later event.  Every witness identity lies entirely
inside the later prefix; disjoint earlier new-label sets give unique ownership. -/
theorem shared_feature_new {α : Type u} {ι : Type v}
    (early : ι → Event α) (b : Event α) (pre : LabelSet α)
    (witness : ι → Prop)
    (hdisj : ∀ i j, i ≠ j → Disjoint (early i).newLabels (early j).newLabels)
    (hba : Included b.anchors pre)
    (hbn : Disjoint b.newLabels pre)
    (hwcov : ∀ x, pre x → ∃ j, witness j ∧ (early j).newLabels x)
    (hwfeat : ∀ i, witness i → ∀ F, (early i).feature F → Included F pre)
    (i : ι) (F : LabelSet α)
    (hA : (early i).feature F) (hB : b.feature F) :
    ∀ x, (early i).newLabels x → F x → b.newLabels x := by
  intro x hnew hx
  rcases b.feature_support F hB x hx with hb | ha
  · exact hb
  · obtain ⟨j, hw, hj⟩ := hwcov x (hba x ha)
    have heq : i = j := by
      apply Classical.byContradiction
      intro hne
      exact hdisj i j hne x hnew hj
    subst j
    obtain ⟨y, hy, hynew⟩ := b.feature_new F hB
    exact False.elim (hbn y hynew (hwfeat i hw F hA y hy))

/-- In a disjoint earlier diagram, the earliest owner of any later-new
label cannot use another later-new label as an anchor. -/
theorem earliest_piece {α : Type u}
    (early : Nat → Event α) (b : Event α) (i : Nat)
    (hanchors : ∀ j x, (early j).anchors x →
       ∃ h, h < j ∧ (early h).newLabels x)
    (hmin : ∀ j, (∃ x, (early j).newLabels x ∧ b.newLabels x) → i ≤ j)
    (F : LabelSet α) (hF : (early i).feature F) :
    ∀ x, F x → b.newLabels x → (early i).newLabels x := by
  intro x hx hb
  rcases (early i).feature_support F hF x hx with hn | ha
  · exact hn
  · obtain ⟨j, hj, hjnew⟩ := hanchors i x ha
    have hle := hmin j ⟨x, hjnew, hb⟩
    exact False.elim (by omega)

/-- A feature with all later-new members in a single earlier new block must
have that earlier block as its retained owner. -/
theorem piece_owner_unique {α : Type u} {ι : Type v}
    (early : ι → Event α) (b : Event α) (i j : ι)
    (hdisj : ∀ a c, a ≠ c → Disjoint (early a).newLabels (early c).newLabels)
    (F : LabelSet α) (hF : (early j).feature F)
    (hinc : ∀ x, (early j).newLabels x → F x → b.newLabels x)
    (hsub : ∀ x, F x → b.newLabels x → (early i).newLabels x) :
    i = j := by
  obtain ⟨x, hx, hj⟩ := (early j).feature_new F hF
  have hi := hsub x hx (hinc x hj hx)
  apply Classical.byContradiction
  intro hne
  exact hdisj i j hne x hi hj

/-- Exact feature-set equality for the earliest piece.  This is the set
identity used before applying the proper critical-subset cap in the full
overlap equality case.  `owner` is the first-retention map. -/
theorem earliest_piece_exact {α : Type u}
    (early : Nat → Event α) (b : Event α) (i : Nat)
    (owner : LabelSet α → Nat)
    (hdisj : ∀ a c, a ≠ c → Disjoint (early a).newLabels (early c).newLabels)
    (hanchors : ∀ j x, (early j).anchors x →
       ∃ h, h < j ∧ (early h).newLabels x)
    (hmin : ∀ j, (∃ x, (early j).newLabels x ∧ b.newLabels x) → i ≤ j)
    (hown : ∀ F, b.feature F → (early (owner F)).feature F)
    (hinc : ∀ F, b.feature F → ∀ x, (early (owner F)).newLabels x →
       F x → b.newLabels x)
    (F : LabelSet α) (hF : b.feature F) :
    owner F = i ↔ ∀ x, F x → b.newLabels x → (early i).newLabels x := by
  constructor
  · intro heq
    have hown' := hown F hF
    rw [heq] at hown'
    exact earliest_piece early b i hanchors hmin F hown'
  · intro hsub
    exact (piece_owner_unique early b i (owner F) hdisj F (hown F hF)
      (hinc F hF) hsub).symm

/-- The squared correlation of standardized nested Bernoulli bits. -/
def corrSq (p q : Rat) : Rat := p * (1 - q) / (q * (1 - p))

theorem corrSq_gap (p q : Rat) (hnz : q * (1 - p) ≠ 0) :
    (1 - corrSq p q) * (q * (1 - p)) = q - p := by
  unfold corrSq
  rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.one_mul, Rat.neg_mul,
    Rat.div_mul_cancel hnz]
  grind

/-- The squared nested-correlation kernel is multiplicative at ordered
probabilities; the assumptions exclude only singular denominators. -/
theorem corrSq_multiplicative (p q r : Rat)
    (hq : q ≠ 0) (hqc : 1 - q ≠ 0)
    :
    corrSq p q * corrSq q r = corrSq p r := by
  have mulLeftComm (a b c : Rat) : a * (b * c) = b * (a * c) := by
    rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]
  simp only [corrSq, Rat.div_def, Rat.inv_mul_rev]
  calc
    _ = (q * q⁻¹) * ((1 - q) * (1 - q)⁻¹) *
        (p * (1 - r) * ((1 - p)⁻¹ * r⁻¹)) := by simp only [Rat.mul_assoc, Rat.mul_comm, mulLeftComm]
    _ = _ := by rw [Rat.mul_inv_cancel q hq, Rat.mul_inv_cancel (1 - q) hqc, Rat.one_mul, Rat.one_mul]

#print axioms shared_feature_new
#print axioms earliest_piece
#print axioms piece_owner_unique
#print axioms earliest_piece_exact
#print axioms corrSq_gap
#print axioms corrSq_multiplicative
end RootedTemporal12
