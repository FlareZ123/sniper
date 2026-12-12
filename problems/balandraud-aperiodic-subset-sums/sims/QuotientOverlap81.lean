import Mathlib

/-!
The quotient-overlap estimate |X| + |Y| >= |Q| + 2 implies that every
quotient element has at least two representations as x + y. This is the
elementary inclusion-exclusion step used before the Kemperman/KST repair.
-/

open Finset

def quotientRepresentations {G : Type*} [AddCommGroup G] [Fintype G]
    [DecidableEq G] (X Y : Finset G) (z : G) : Finset G :=
  X ∩ Y.image (fun y => z - y)

theorem quotient_overlap_two_representations
    {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]
    (X Y : Finset G)
    (hXY : X.card + Y.card >= Fintype.card G + 2)
    (z : G) :
    (quotientRepresentations X Y z).card >= 2 := by
  let Z : Finset G := Y.image (fun y => z - y)
  have hInj : Function.Injective (fun y : G => z - y) := by
    intro a b hab
    apply neg_injective
    exact add_left_cancel (by simpa [sub_eq_add_neg] using hab)
  have hZ : Z.card = Y.card := by
    dsimp [Z]
    exact card_image_iff.mpr hInj
  have hCard := card_inter_add_card_union X Z
  have hUnionSub : X ∪ Z ⊆ (univ : Finset G) := by
    intro x hx
    simp
  have hUnion : (X ∪ Z).card <= Fintype.card G := by
    calc
      (X ∪ Z).card <= (univ : Finset G).card := card_le_card hUnionSub
      _ = Fintype.card G := card_univ
  have hRep : quotientRepresentations X Y z = X ∩ Z := by
    rfl
  rw [hRep]
  omega
