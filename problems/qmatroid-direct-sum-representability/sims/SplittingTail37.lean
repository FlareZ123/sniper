import Std

-- Pure arithmetic certificate for the sharper simultaneous splitting threshold.
-- q=prime power; N=q^4+q^2+1; J=ceil(N*q/(q-1)).
def N (q : Nat) : Nat := q^4+q^2+1
def J (q : Nat) : Nat := (N q*q+q-2)/(q-1)
def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1
def binom (n k : Nat) : Nat := ((List.range k).foldl (fun a i => a*(n-i)) 1)/(fact k)
def tailGood (q R : Nat) : Bool :=
  4*(N q)^R*(q*q)^(J q) ≤ (fact R)*(q*(q-1))^R*(q*q-1)^(J q)
def errorGood (q R b : Nat) : Bool :=
  let T := R-1
  32*T*T*(binom (N q+T) T)*(q*q)^(J q) ≤ q^(b-T*T)*(q*q-1)^(J q)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q5Tail : tailGood 5 116 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q5Error : errorGood 5 116 13453 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q7Tail : tailGood 7 210 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q7Error : errorGood 7 210 44094 = true := by decide
#print axioms q5Tail
#print axioms q5Error
#print axioms q7Tail
#print axioms q7Error
