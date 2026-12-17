import Std

/-! Independent finite certificate for the order-eight CPDB 11 witness.
    Integer coefficients of the polynomial determinant are defined by
    signed cofactor expansion along the first remaining row. -/
namespace CPDB11Cofactor

abbrev Matrix8 := Fin 8 → Fin 8 → Int

def HollowNormalized (H : Matrix8) : Prop :=
  ∀ i j : Fin 8,
    if i.val = j.val + 1 then H i j = 1
    else if i.val < j.val then H i j = 0 ∨ H i j = 1 ∨ H i j = 2
    else H i j = 0

def witness : Matrix8 := fun i j =>
  if i.val = j.val + 1 then 1
  else if j.val = i.val + 1 ∨ j.val = i.val + 2 ∨ j.val = i.val + 6 then 2
  else 0

/-- Coefficient of x^k in the determinant of the submatrix of xI-H
    with ordered lists of remaining row and column indices.
    The sign is (-1)^(position in the remaining column list).
    H has zero diagonal, so a diagonal matrix entry is exactly x. -/
def detCoeff (H : Matrix8) : List (Fin 8) → List (Fin 8) → Nat → Int
  | [], _, k => if k = 0 then 1 else 0
  | i :: rows, cols, k =>
    if k > rows.length + 1 then 0 else
    (cols.zipIdx).foldl (fun acc (j, pos) =>
      let sign : Int := if pos % 2 = 0 then 1 else -1
      if i = j then
        match k with
        | 0 => acc
        | d + 1 => acc + sign * detCoeff H rows (cols.eraseIdx pos) d
      else
        let a := -H i j
        if a = 0 then acc else acc + sign * a * detCoeff H rows (cols.eraseIdx pos) k) 0

def characteristicCoeff (H : Matrix8) (k : Nat) : Int :=
  detCoeff H (List.finRange 8) (List.finRange 8) k

def expected (k : Fin 9) : Int :=
  match k.val with
  | 0 => -8
  | 1 => -100
  | 2 => -56
  | 3 => 80
  | 4 => 60
  | 5 => -12
  | 6 => -14
  | 7 => 0
  | _ => 1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_admissible : HollowNormalized witness := by
  unfold HollowNormalized
  decide

#eval (List.range 9).map (characteristicCoeff witness)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_linear_coeff : characteristicCoeff witness 1 = -100 := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_full_polynomial : ∀ k : Fin 9, characteristicCoeff witness k.val = expected k := by
  decide

def characteristicHeight (H : Matrix8) : Nat :=
  ((List.finRange 9).map (fun k => (characteristicCoeff H k.val).natAbs)).foldl max 0

theorem witness_height : characteristicHeight witness = 100 := by
  unfold characteristicHeight
  have he : (fun k : Fin 9 => (characteristicCoeff witness k.val).natAbs) =
      (fun k : Fin 9 => (expected k).natAbs) := by
    funext k
    rw [witness_full_polynomial k]
  rw [he]
  decide

theorem finite_counterexample :
    ∃ H : Matrix8, HollowNormalized H ∧ 96 < (characteristicCoeff H 1).natAbs := by
  refine ⟨witness, witness_admissible, ?_⟩
  rw [witness_linear_coeff]
  decide

theorem order_eight_bound_false :
    ¬ ∀ H : Matrix8, HollowNormalized H → characteristicHeight H ≤ 96 := by
  intro h
  have hw := h witness witness_admissible
  rw [witness_height] at hw
  omega

#print axioms witness_admissible
#print axioms witness_linear_coeff
#print axioms witness_full_polynomial
#print axioms finite_counterexample
#print axioms witness_height
#print axioms order_eight_bound_false

end CPDB11Cofactor
