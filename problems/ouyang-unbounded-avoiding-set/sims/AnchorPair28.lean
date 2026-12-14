import Std
namespace AnchorPair28

def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n+n

def singles : List Bool → Nat
  | [] => 0
  | x::xs => (if x then 0 else 1)+singles xs

def row (d : Bool) : List Bool → Nat
  | [] => 0
  | x::xs => (if d || x then 2 else 1)+row d xs

def pairWeight : List Bool → Nat
  | [] => 0
  | x::xs => row x xs + pairWeight xs

theorem row_true (xs : List Bool) : row true xs = 2*xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [row,ih]; omega

theorem row_false (xs : List Bool) : row false xs + singles xs = 2*xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [row,singles] at * <;> omega

theorem pair_weight_formula (xs : List Bool) :
    pairWeight xs + pairs (singles xs) = 2*pairs xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x
    · have h := row_false xs
      simp [pairWeight,singles,pairs,Nat.add_comm 1 (singles xs)]
      omega
    · have h := row_true xs
      simp [pairWeight,singles,pairs]
      omega

theorem twice_pairs (n : Nat) : 2*pairs n = n*(n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ m =>
      simp [pairs] at *
      simp [Nat.succ_mul,Nat.mul_succ] at *
      omega

theorem scalar_bound (v b : Nat) (hv : 0 < v) (hb : b ≤ v) :
    3*(v+b)+b+v*(v-1) ≤ v*(v+6) := by
  have h : v*(v-1)+v = v*v := by
    rw [← Nat.mul_succ]
    congr 1 <;> omega
  have h2 : v*(v+6) = v*v+6*v := by rw [Nat.mul_add, Nat.mul_comm v 6]
  omega

theorem mixed_scalar_bound (v b : Nat) (hv : 0 < v) (hb : b < v) :
    3*(v+b)+b+v*(v-1)+4 ≤ v*(v+6) := by
  have h : v*(v-1)+v = v*v := by
    rw [← Nat.mul_succ]
    congr 1 <;> omega
  have h2 : v*(v+6) = v*v+6*v := by rw [Nat.mul_add, Nat.mul_comm v 6]
  omega

#print axioms row_true
#print axioms row_false
#print axioms pair_weight_formula
#print axioms twice_pairs
#print axioms scalar_bound
#print axioms mixed_scalar_bound
end AnchorPair28
