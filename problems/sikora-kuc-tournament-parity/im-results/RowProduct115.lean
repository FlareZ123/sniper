import Std

namespace RowProduct115

def sign (b : Bool) : Int := if b then -1 else 1

def dot : List Bool → List Bool → Bool
  | a :: as, b :: bs => (a && b) ^^ dot as bs
  | _, _ => false

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (fun x => false :: x) ++
           (masks n).map (fun x => true :: x)

theorem sign_xor (a b : Bool) : sign (a ^^ b) = sign a * sign b := by
  cases a <;> cases b <;> decide

theorem sign_not (a : Bool) : sign (!a) = -sign a := by
  cases a <;> decide

theorem sum_neg_map {α : Type} (f : α → Int) (xs : List α) :
    (xs.map (fun x => -(f x))).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem char_sum (h : List Bool) :
    ((masks h.length).map (fun z => sign (dot z h))).sum =
      if h.all (fun b => !b) then (2 : Int)^h.length else 0 := by
  induction h with
  | nil => simp [masks, dot, sign]
  | cons b h ih =>
    cases b
    · simp [masks, dot, List.map_map, Function.comp_def, List.sum_append, ih, Int.pow_succ]
      split <;> omega
    · simp [masks, dot, List.map_map, Function.comp_def, List.sum_append, sign_not, sum_neg_map]
      omega

def mass : List (Nat × Nat) → List Bool → Nat
  | (a,b) :: ws, bit :: bits => (if bit then a else b) * mass ws bits
  | _, _ => 1

theorem sum_mul_map {α : Type} (a : Nat) (f : α → Nat) (xs : List α) :
    (xs.map (fun x => a * f x)).sum = a * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem full_mass_sum (ws : List (Nat × Nat)) :
    ((masks ws.length).map (mass ws)).sum =
      (ws.map (fun w => w.1 + w.2)).prod := by
  induction ws with
  | nil => simp [masks, mass]
  | cons w ws ih =>
    rcases w with ⟨a,b⟩
    simp [masks, mass, List.map_map, Function.comp_def, List.sum_append,
      sum_mul_map, ih, Nat.add_mul, Nat.add_comm]

theorem projection_factor (a b : Nat) (h : a ≤ b) (bit : Bool) :
    (if bit then a else b) ≤ b := by
  cases bit <;> simp [h]

#print axioms sign_xor
#print axioms char_sum
#print axioms full_mass_sum
#print axioms projection_factor
end RowProduct115
