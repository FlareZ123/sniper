import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem shift_collision {α : Type} (x x' v : List α) :
    (x ++ v) ++ x' = x ++ (v ++ x') := by
  simp [List.append_assoc]

theorem shift_first_different {α : Type} (x v : List α) (h : v ≠ []) :
    x ++ v ≠ x := by
  intro e
  have hl := congrArg List.length e
  simp only [List.length_append] at hl
  cases v with
  | nil => exact h rfl
  | cons a t => simp at hl

theorem cutoffs52 :
    13 * 2^1 * (3*88233)^2 > 3^3*250000^2 ∧
    58 * 2^2 * (3*88233)^2 > 3^5*250000^2 ∧
    82 * 2^3 * (3*88233)^2 > 3^6*250000^2 ∧
    374 * 2^4 * (3*88233)^2 > 3^8*250000^2 ∧
    1704 * 2^5 * (3*88233)^2 > 3^10*250000^2 := by decide

theorem cutoffs63 :
    40 * 2^1 * (3*89747)^3 > 3^4*250000^3 ∧
    58 * 2^2 * (3*89747)^3 > 3^5*250000^3 ∧
    82 * 2^3 * (3*89747)^3 > 3^6*250000^3 ∧
    113 * 2^4 * (3*89747)^3 > 3^7*250000^3 ∧
    526 * 2^5 * (3*89747)^3 > 3^9*250000^3 ∧
    2430 * 2^6 * (3*89747)^3 > 3^11*250000^3 := by decide

theorem cutoffs73 :
    40 * 2^1 * (3*34921)^3 > 3^4*100000^3 ∧
    58 * 2^2 * (3*34921)^3 > 3^5*100000^3 ∧
    82 * 2^3 * (3*34921)^3 > 3^6*100000^3 ∧
    374 * 2^4 * (3*34921)^3 > 3^8*100000^3 ∧
    1704 * 2^5 * (3*34921)^3 > 3^10*100000^3 ∧
    2430 * 2^6 * (3*34921)^3 > 3^11*100000^3 ∧
    11166 * 2^7 * (3*34921)^3 > 3^13*100000^3 := by decide

theorem exceptional_bounds :
    20861722036316511870445883 < 114 * 183079819765110555000000 ∧
    32482526455038943241902538263576753 < 726 * 44742944785793034708825051646250 ∧
    820454219090922653509388969509 < 727 * 1128567941213113913765625000 := by decide

#print axioms shift_collision
#print axioms shift_first_different
#print axioms cutoffs52
#print axioms cutoffs63
#print axioms cutoffs73
#print axioms exceptional_bounds
