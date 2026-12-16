import Std
namespace FourExcluded116

def event (n e : Nat) : Int := if e ≤ n then 1 else 0

theorem signed_pair (n s p : Nat) (h : s ≤ p) :
    -1 ≤ -event n s + event n p ∧ -event n s + event n p ≤ 1 := by
  unfold event
  split <;> split <;> omega

theorem signed_zero_class (n s p t : Nat) (h : s ≤ p) (h' : p ≤ t) :
    -1 ≤ 1 - event n s + event n p - event n t ∧
      1 - event n s + event n p - event n t ≤ 1 := by
  unfold event
  split <;> split <;> split <;> omega

theorem separated_support (A t : Nat) (h : 3*(t+1)<A) :
    (A+3)*t+3 < A*(t+1) := by
  rw [Nat.add_mul, Nat.mul_succ]
  omega

theorem touching_support (A t : Nat) (h : 3*(t+1)=A) :
    (A+3)*t+3 = A*(t+1) := by
  rw [Nat.add_mul, Nat.mul_succ]
  omega

theorem crossing_index (k : Nat) : 4*((6*k)*(2*k))+1 = 48*k*k+1 := by
  simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

#print axioms signed_pair
#print axioms signed_zero_class
#print axioms separated_support
#print axioms touching_support
#print axioms crossing_index
end FourExcluded116
