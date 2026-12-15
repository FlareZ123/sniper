import Std

namespace ProfileCapacity98

theorem capacity_from_either_case {q d w : Nat}
    (h : d = w ∨ d = w + 1) :
    (if d = w then q - d else d) ≤ max (q - w) (w + 1) := by
  rcases h with h | h
  · simp [h]
    omega
  · simp [h]
    omega

theorem plus_layer_one_capacity {q d : Nat}
    (hq : 5 ≤ q) (hd : d ≤ q - 3) :
    (if d = q - 3 then q - d else if d = q - 2 then d else 0) ≤ 3 := by
  by_cases h : d = q - 3
  · simp [h]
    omega
  · have h' : d ≠ q - 2 := by omega
    simp [h, h']

theorem two_adjacent_weights_exclusive {d w : Nat} :
    ¬ (d = w ∧ d = w + 1) := by
  omega

end ProfileCapacity98
