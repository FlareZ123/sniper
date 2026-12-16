import Std

namespace SparseDoubles100

-- Discrete length accounting for the selected-double expansion.
theorem sum_succ (gs : List Nat) : (gs.map (fun x => x+1)).sum = gs.sum + gs.length := by
  induction gs with
  | nil => rfl
  | cons g gs ih => simp [ih, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem gap_total (gs : List Nat) (j n : Nat)
    (hlen : gs.length = j+1) (hn : n = 2*j + gs.sum) :
    (gs.map (fun x => x+1)).sum + j = n+1 := by
  rw [sum_succ, hlen, hn]
  omega

-- A selected gap spanning d original run intervals.
theorem gap_distance (P d g : Nat) (hd : 1 <= d)
    (h : (P+1)*d <= g+2) : P*d <= g+1 := by
  rw [Nat.add_mul] at h
  simp at h
  omega

-- Omitting one gap from a positive tuple with prescribed sum is injective.
theorem omitted_coordinate_unique (left right : List Nat) (a b : Nat)
    (h : (left ++ a :: right).sum = (left ++ b :: right).sum) : a = b := by
  simp [List.sum_append] at h
  omega

theorem count_factor (j : Nat) : j+1 <= 2^j := by
  induction j with
  | zero => decide
  | succ j ih => rw [Nat.pow_succ]; omega

-- Rational arithmetic guards, with denominators cleared.
theorem zeta_guard : (9:Nat)^2 * 8 > 25^2 ∧
    27 > 5^2 ∧ 2*200 + 72 + 40 + 25 < 27*20 := by decide
theorem trig_guard : (22:Nat)^2 * 14 < 49 * 7^2 * 3 ∧
    2*(7+22) < 9*7 ∧ 42 < 49 := by decide
theorem series_guard : (17:Nat)^2 > 8*6^2 ∧
    2*7*732*31^2 < 15*731*30^2 ∧ 30^3 > 164^2 ∧
    20*15*459 < 19*2*(4100-459) := by decide

#print axioms sum_succ
#print axioms gap_total
#print axioms gap_distance
#print axioms omitted_coordinate_unique
#print axioms count_factor
#print axioms zeta_guard
#print axioms trig_guard
#print axioms series_guard
end SparseDoubles100
