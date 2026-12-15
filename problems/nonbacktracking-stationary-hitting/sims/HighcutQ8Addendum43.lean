import Std

def rootFreeRemainderLower (r : Nat) : Nat := r * (9-r)
def rootedRemainderLower (r : Nat) : Nat :=
  8 * (r-1) + 6 - 2 * (((r-1)*(r-2))/2 + (r-1))

theorem rootFreeRemainderContradiction (r : Nat) (hr : r = 4 \/ r = 5) :
    16 < rootFreeRemainderLower r := by
  rcases hr with h | h <;> subst r <;> decide

theorem rootedRemainderContradiction (r : Nat) (hr : r = 4 \/ r = 5) :
    16 < rootedRemainderLower r := by
  rcases hr with h | h <;> subst r <;> decide

#print axioms rootFreeRemainderContradiction
#print axioms rootedRemainderContradiction
