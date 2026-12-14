import Std

namespace PureB0DegreeCap25

def compositions : Nat → Nat → List (List Nat)
  | n, 0 => if n = 0 then [[]] else []
  | n, k + 1 => (List.range (n + 1)).flatMap fun a =>
      (compositions (n - a) k).map (a :: ·)

def boundedVectors : Nat → List (List Nat)
  | 0 => [[]]
  | k + 1 => (List.range 3).flatMap fun a =>
      (boundedVectors k).map (a :: ·)

def leVector : List Nat → List Nat → Bool
  | [], [] => true
  | a :: as, b :: bs => decide (a ≤ b) && leVector as bs
  | _, _ => false

def chargeThree (colors : Nat) (z : List Nat) : Nat :=
  ((compositions 3 colors).filter fun u => leVector u z).length

theorem five_colors_mass_at_least_nine_has_26_subvectors :
    ∀ z ∈ boundedVectors 5, 9 ≤ z.sum → 26 ≤ chargeThree 5 z := by
  native_decide

theorem six_colors_mass_at_least_nine_has_26_subvectors :
    ∀ z ∈ boundedVectors 6, 9 ≤ z.sum → 26 ≤ chargeThree 6 z := by
  native_decide

theorem five_color_mass_three_universe : (compositions 3 5).length = 35 := by
  native_decide

theorem six_color_mass_three_universe : (compositions 3 6).length = 56 := by
  native_decide

theorem six_label_neighbor_pack_contradiction : 2 * 26 + 5 > 35 := by
  decide

theorem seven_label_neighbor_pack_contradiction : 2 * 26 + 6 > 56 := by
  decide

end PureB0DegreeCap25
