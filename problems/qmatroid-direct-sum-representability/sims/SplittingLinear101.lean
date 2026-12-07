import Std

namespace SplittingLinear101

def N (q : Nat) : Nat := q^4+q^2+1
def J (q : Nat) : Nat := (N q*q+q-2)/(q-1)
def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1
def binom (n k : Nat) : Nat := ((List.range k).foldl (fun a i => a*(n-i)) 1)/(fact k)
def tailGood (q R : Nat) : Bool :=
  4*(N q)^R*(q*q)^(J q) <= (fact R)*(q*(q-1))^R*(q*q-1)^(J q)
def errorGood (q R b : Nat) : Bool :=
  let T := R-1
  2*T+1 <= b && 32*(binom (N q+T) T)*(q*(q+1))^T*(q*q)^(J q) <= q^b*(q-1)^T*(q*q-1)^(J q)
set_option maxRecDepth 30000
set_option exponentiation.threshold 40000
set_option maxHeartbeats 0

theorem q5Tail : tailGood 5 116 = true := by decide
theorem q5Error : errorGood 5 116 367 = true := by decide
theorem q7Tail : tailGood 7 210 = true := by decide
theorem q7Error : errorGood 7 210 647 = true := by decide
theorem q8Tail : tailGood 8 266 = true := by decide
theorem q8Error : errorGood 8 266 816 = true := by decide
theorem q9Tail : tailGood 9 330 = true := by decide
theorem q9Error : errorGood 9 330 1008 = true := by decide
#print axioms q5Tail
#print axioms q5Error
#print axioms q7Tail
#print axioms q7Error
#print axioms q8Tail
#print axioms q8Error
#print axioms q9Tail
#print axioms q9Error
end SplittingLinear101
