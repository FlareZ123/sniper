import Std

namespace SplitClass95

def subsets : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (x :: ·)

def weight (w : Nat) (xs : List α) : Nat := w ^ xs.length

theorem sum_map_mul (a : Nat) (xs : List Nat) :
    (xs.map (a * ·)).sum = a * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem weight_sum (w : Nat) (xs : List α) :
    ((subsets xs).map (weight w)).sum = (w + 1) ^ xs.length := by
  induction xs with
  | nil => simp [subsets, weight]
  | cons x xs ih =>
    simp only [subsets, List.map_append, List.sum_append, List.map_map, List.length_cons]
    have h : (List.map (weight w ∘ (x :: ·)) (subsets xs)) =
        ((subsets xs).map (weight w)).map (w * ·) := by
      simp only [List.map_map]
      apply List.map_congr_left
      intro y _
      simp [weight, Nat.pow_succ, Nat.mul_comm]
    rw [h, sum_map_mul, ih, Nat.pow_succ]
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm ((w + 1) ^ xs.length) w, Nat.add_comm]

theorem low_digit (B a b : Nat) (h : a < B) :
    (a + B * b) % B = a := by
  rw [Nat.add_mod, Nat.mul_mod_right, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt h]

theorem high_digit (B a b : Nat) (h : a < B) :
    (a + B * b) / B = b := by
  have hB : 0 < B := by omega
  rw [Nat.add_mul_div_left _ _ hB, Nat.div_eq_of_lt h, Nat.zero_add]

def radix (B : Nat) : List Nat → Nat
  | [] => 0
  | a::xs => a + B * radix B xs

theorem radix_head (B a : Nat) (xs : List Nat) (h : a < B) :
    radix B (a::xs) % B = a := low_digit B a (radix B xs) h

theorem radix_tail (B a : Nat) (xs : List Nat) (h : a < B) :
    radix B (a::xs) / B = radix B xs := high_digit B a (radix B xs) h

def edge (q : Nat) (a b : Bool) : Nat := if a && b then q else 1

def pathWeight (q : Nat) (a b : Bool) : Nat :=
    (q-1) * edge q a false * edge q false b + edge q a true * edge q true b

theorem path_00 (q : Nat) (h : 1 ≤ q) : pathWeight q false false = q := by
  simp [pathWeight, edge]; omega

theorem path_01 (q : Nat) (h : 1 ≤ q) : pathWeight q false true = 2*q-1 := by
  simp [pathWeight, edge]; omega

theorem path_10 (q : Nat) (h : 1 ≤ q) : pathWeight q true false = 2*q-1 := by
  simp [pathWeight, edge]; omega

theorem path_11 (q : Nat) (h : 1 ≤ q) : pathWeight q true true = q*q+q-1 := by
  simp [pathWeight, edge]; omega

end SplitClass95
#print axioms SplitClass95.weight_sum
#print axioms SplitClass95.radix_head
#print axioms SplitClass95.radix_tail
#print axioms SplitClass95.path_11
