import Std
set_option autoImplicit false
namespace PowerWord96

def pos (z : Int) (b : Nat) : List Nat → Int
| [] => 0
| a :: w => (if a=b then 1 else 0) + z * pos z b w

theorem pos_append (z : Int) (b : Nat) (u v : List Nat) :
    pos z b (u++v) = pos z b u + z^u.length * pos z b v := by
  induction u with
  | nil => simp [pos]
  | cons a u ih =>
    simp only [List.cons_append, pos, ih, List.length_cons, Int.pow_succ,
      Int.mul_add, Int.mul_assoc, Int.add_assoc]
    rw [← Int.mul_assoc z (z^u.length), Int.mul_comm z (z^u.length), Int.mul_assoc]
    
def rep (u : List Nat) : Nat → List Nat
| 0 => []
| n+1 => u ++ rep u n

theorem rep_len (u : List Nat) (n : Nat) : (rep u n).length = n*u.length := by
  induction n with
  | zero => simp [rep]
  | succ n ih => simp [rep, ih, Nat.succ_mul, Nat.add_comm]

theorem pos_rep (z : Int) (b : Nat) (u : List Nat) (n : Nat) :
    (1-z^u.length)*pos z b (rep u n) =
    (1-z^(n*u.length))*pos z b u := by
  induction n with
  | zero => simp [rep,pos]
  | succ n ih =>
    rw [rep, pos_append, Int.mul_add, ← Int.mul_assoc, Int.mul_comm (1-z^u.length) (z^u.length), Int.mul_assoc, ih]
    rw [Nat.succ_mul, Int.pow_add]
    simp only [Int.sub_mul, Int.one_mul, Int.mul_sub]
    rw [← Int.mul_assoc, Int.mul_comm (z^u.length) (z^(n*u.length)), Int.mul_assoc]
    omega

#print axioms pos_append
#print axioms rep_len
#print axioms pos_rep
end PowerWord96
