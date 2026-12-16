import Std

namespace Arrangement45

def choices {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | l :: ls => l.flatMap fun x => (choices ls).map (List.cons x)

theorem sum_const_length {α : Type} (xs : List α) (m : Nat) :
    (xs.map (fun _ => m)).sum = xs.length * m := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem choices_length {α : Type} (ls : List (List α)) :
    (choices ls).length = (ls.map List.length).prod := by
  induction ls with
  | nil => simp [choices]
  | cons l ls ih =>
    simp [choices, List.length_flatMap, sum_const_length, ih]

theorem drop_extra_factor (j m x y z : Nat) (hm : 0 < m)
    (h : (j + 1) * (m + 1) * x * z ≤ j * m * y * y) :
    (j + 1) * x * z ≤ j * y * y := by
  apply Nat.le_of_mul_le_mul_right (c := m) _ hm
  calc
    (j + 1) * x * z * m = ((j + 1) * x * z) * m := rfl
    _ ≤ ((j + 1) * x * z) * (m + 1) := Nat.mul_le_mul_left _ (Nat.le_succ m)
    _ = (j + 1) * (m + 1) * x * z := by grind
    _ ≤ j * m * y * y := h
    _ = j * y * y * m := by grind

theorem rat_factor_drop (j m x y z : Rat) (hm : 0 < m)
    (hx : 0 ≤ (j + 1) * x * z)
    (h : (j + 1) * (m + 1) * x * z ≤ j * m * y * y) :
    (j + 1) * x * z ≤ j * y * y := by
  apply Rat.le_of_mul_le_mul_right (c := m) _ hm
  calc
    (j + 1) * x * z * m ≤ (j + 1) * x * z * (m + 1) := by
      apply Rat.mul_le_mul_of_nonneg_left _ hx
      grind
    _ = (j + 1) * (m + 1) * x * z := by grind
    _ ≤ j * m * y * y := h
    _ = j * y * y * m := by grind

theorem factorial_scale (j k b x y z : Rat) (hb : 0 < b) (hk : 0 < k)
    (h : (j + 1) * (k*x) * (k*b*b*z) ≤ j * (k*b*y) * (k*b*y)) :
    (j + 1) * x * z ≤ j * y * y := by
  have hpos : 0 < k*k*b*b := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hk hk) hb) hb
  apply Rat.le_of_mul_le_mul_right (c := k*k*b*b) _ hpos
  calc
    (j + 1) * x * z * (k*k*b*b) = (j + 1) * (k*x) * (k*b*b*z) := by grind
    _ ≤ j * (k*b*y) * (k*b*y) := h
    _ = j * y * y * (k*k*b*b) := by grind

theorem strict_lc (j x y z : Rat) (hj : 0 < j) (hx : 0 < x) (hz : 0 < z)
    (h : (j + 1) * x * z ≤ j * y * y) : x * z < y * y := by
  have hp := Rat.mul_pos hx hz
  have h1 : j * (x*z) < (j+1) * (x*z) := by
    apply Rat.mul_lt_mul_of_pos_right _ hp
    grind
  have h2 : (j+1) * (x*z) ≤ j * (y*y) := by
    simpa [Rat.mul_assoc] using h
  have h3 : j * (x*z) < j * (y*y) := by grind
  apply Rat.lt_of_mul_lt_mul_right (c := j) _ (Rat.le_of_lt hj)
  simpa [Rat.mul_comm] using h3

#print axioms choices_length
#print axioms drop_extra_factor
#print axioms rat_factor_drop
#print axioms factorial_scale
#print axioms strict_lc

end Arrangement45
