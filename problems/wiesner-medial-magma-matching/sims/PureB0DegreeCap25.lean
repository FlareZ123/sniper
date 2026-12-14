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

def charge (mass colors : Nat) (z : List Nat) : Nat :=
  ((compositions mass colors).filter fun u => leVector u z).length

def allLe : List Nat → Nat → Bool
  | [], _ => true
  | x :: xs, b => decide (x ≤ b) && allLe xs b

def countGe : List Nat → Nat → Nat
  | [], _ => 0
  | x :: xs, b => (if b ≤ x then 1 else 0) + countGe xs b

theorem five_colors_mass_at_least_nine_has_26_subvectors :
    ∀ z ∈ boundedVectors 5, 9 ≤ z.sum → 26 ≤ charge 3 5 z := by
  native_decide

theorem six_colors_mass_at_least_nine_has_26_subvectors :
    ∀ z ∈ boundedVectors 6, 9 ≤ z.sum → 26 ≤ charge 3 6 z := by
  native_decide

theorem five_color_mass_three_universe : (compositions 3 5).length = 35 := by
  native_decide

theorem six_color_mass_three_universe : (compositions 3 6).length = 56 := by
  native_decide

theorem six_label_neighbor_pack_contradiction : 2 * 26 + 5 > 35 := by
  decide

theorem seven_label_neighbor_pack_contradiction : 2 * 26 + 6 > 56 := by
  decide

theorem seven_label_five_heavy_neighbor_pack_contradiction : 2 * 26 + 5 > 56 := by
  decide

theorem nonheavy_row_has_31_mass_four_subvectors :
    ∀ h ∈ compositions 12 7, allLe h 3 = true → 31 ≤ charge 4 7 h := by
  native_decide

theorem heavy_row_has_5_mass_four_subvectors :
    ∀ h ∈ compositions 12 7, allLe h 8 = true → 1 ≤ countGe h 4 →
      5 ≤ charge 4 7 h := by
  native_decide

theorem unique_heavy_coordinate_row_has_8_mass_four_subvectors :
    ∀ h ∈ compositions 12 7, allLe h 8 = true → countGe h 4 = 1 →
      8 ≤ charge 4 7 h := by
  native_decide

theorem seven_color_mass_four_universe : (compositions 4 7).length = 210 := by
  native_decide

def offownerCost (a b : Nat) : Nat :=
  a * (a + 1) / 2 + b * (b + 1) / 2

def maxOffownerMass : Nat → Nat → Nat
  | 0, _ => 0
  | n + 1, budget =>
      (List.range 6).foldl (fun best a =>
        (List.range (a + 1)).foldl (fun best' b =>
          if offownerCost a b <= budget then
            max best' (a + b + maxOffownerMass n (budget - offownerCost a b))
          else best') best
      ) 0

theorem six_label_offowner_mass_at_most_21 : maxOffownerMass 6 30 = 21 := by
  native_decide

theorem heavy_at_most_six_impossible : 6 * 5 + 6 * 31 > 210 := by
  decide

theorem seven_heavy_rows_impossible : 7 * 8 + 5 * 31 > 210 := by
  decide

end PureB0DegreeCap25
