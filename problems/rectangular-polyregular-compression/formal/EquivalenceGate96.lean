import Std
set_option autoImplicit false
namespace EquivalenceGate96

inductive Letter where
| a | b
deriving DecidableEq

open Letter

def na : List Letter → Nat
| [] => 0
| a :: xs => na xs + 1
| b :: xs => na xs

def nb : List Letter → Nat
| [] => 0
| a :: xs => nb xs
| b :: xs => nb xs + 1

def ab : List Letter → Nat
| [] => 0
| a :: xs => nb xs + ab xs
| b :: xs => ab xs

def ba : List Letter → Nat
| [] => 0
| a :: xs => ba xs
| b :: xs => na xs + ba xs

theorem pair_partition (xs : List Letter) : ab xs + ba xs = na xs * nb xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x <;> simp only [ab, ba, na, nb, Nat.add_mul, Nat.mul_add] <;> omega

theorem na_append (xs ys : List Letter) : na (xs++ys) = na xs + na ys := by
  induction xs with
  | nil => simp [na]
  | cons x xs ih => cases x <;> simp [na, ih] <;> omega

theorem nb_append (xs ys : List Letter) : nb (xs++ys) = nb xs + nb ys := by
  induction xs with
  | nil => simp [nb]
  | cons x xs ih => cases x <;> simp [nb, ih] <;> omega

theorem ab_append (xs ys : List Letter) :
    ab (xs++ys) = ab xs + ab ys + na xs * nb ys := by
  induction xs with
  | nil => simp [ab, na]
  | cons x xs ih =>
    cases x <;> simp [ab, na, nb_append, ih, Nat.add_mul] <;> omega

variable {W : Type}

def rep (v : List W) : Nat → List W
| 0 => []
| n+1 => v ++ rep v n

theorem rep_add (v : List W) (i j : Nat) :
    rep v i ++ rep v j = rep v (i+j) := by
  induction i with
  | zero => simp [rep]
  | succ i ih => simp [rep, Nat.succ_add, ih, List.append_assoc]

theorem equal_gate (v : List W) (xs : List Letter) :
    rep v (ab xs) ++ rep v (ba xs) = rep v (na xs * nb xs) := by
  rw [rep_add, pair_partition]

#print axioms pair_partition
#print axioms na_append
#print axioms nb_append
#print axioms ab_append
#print axioms rep_add
#print axioms equal_gate
end EquivalenceGate96
