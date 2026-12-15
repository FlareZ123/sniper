import Std

namespace LiLogConcavity17

-- Algebra behind the lower-tail saddle-point curvature. A is the
-- geometric sum and b is its last term; A(1-z)=1-z*b.
theorem capCurvature (A b z : Int) (h : A * (1-z) = 1-z*b) :
    A*A-(A-b)*(A+z*b) = b := by
  grind

-- Exact numerator of the one-coordinate marginal log-concavity gap.
theorem marginalCurvature (t n : Int) :
    (t+1)*(t+n-2)-t*(t+n-1) = n-2 := by
  grind

-- A finite exact count model by a cap recursion, independent of IE.
def capped : Nat → Nat → Nat → Nat
  | 0, s, _ => if s = 0 then 1 else 0
  | n+1, s, k => ((List.range (min k s + 1)).map fun a => capped n (s-a) k).sum

def shell (n s k : Nat) : Nat :=
  if k = 0 then capped n s 0 else capped n s k - capped n s (k-1)

def strictRow (n s : Nat) : Bool :=
  (List.range s).all fun k =>
    if k=0 || shell n s k = 0 then true else
      shell n s (k-1) * shell n s (k+1) < (shell n s k)^2

theorem sample3 : strictRow 3 12 = true := by decide

theorem sample4 : strictRow 4 12 = true := by decide

#print axioms capCurvature
#print axioms marginalCurvature
#print axioms sample3
#print axioms sample4
end LiLogConcavity17
