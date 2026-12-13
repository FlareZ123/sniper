import Std

namespace EndpointGerms72

def digits : List Nat := [0,1,3,4,14,15,17,18]

def step (m e : Nat) : Nat :=
  (List.range 5).foldl (fun a j =>
    if (List.range 5).any (fun i => m.testBit i &&
      digits.any (fun d => 5*i+e == d+j)) then a+2^j else a) 0

def word (m : Nat) (w : List Nat) : Nat := w.foldl step m

-- A state containing any of {0,1}, {0,2,3}, {1,2,3,4}
-- admits every infinite continuation.
def seed (m : Nat) : Bool :=
  ((m &&& 3) == 3) || ((m &&& 13) == 13) || ((m &&& 30) == 30)

theorem block_digits :
    (((List.range 8).map (fun n =>
      (if n.testBit 0 then 1 else 0) +
      (if n.testBit 1 then 3 else 0) +
      (if n.testBit 2 then 14 else 0))) = digits) := by decide

theorem seed_closed :
    ((List.range 32).all (fun m =>
      (List.range 5).all (fun e => !seed m || seed (step m e)))) = true := by decide

theorem first_full :
    seed (step 1 1) = true /\ seed (step 1 3) = true /\
    seed (step 1 4) = true := by decide

theorem zero_loop : word 1 [0] = 1 := by decide

theorem pair_loop : word 1 [2,4] = 1 := by decide

theorem missing_word : word 1 [2,3,3] = 0 := by decide

theorem present_word : seed (word 1 [0,2,0,2,0]) = true := by decide

theorem rational_identities :
    (7/12 : Rat) = (14 + 7/12 : Rat)/25 /\
    (7/60 : Rat) = (7/12 : Rat)/5 /\
    (7/12 - 1/30 : Rat) = (11/20 : Rat) /\
    (7/60 - 1/30 : Rat) = (1/12 : Rat) /\
    (2/5 + 3/25 + 3/125 : Rat) < (11/20 : Rat) /\
    (11/20 : Rat) < (2/5 + 3/25 + 4/125 : Rat) /\
    (2/25 + 2/625 : Rat) < (1/12 : Rat) /\
    (1/12 : Rat) < (2/25 + 2/625 + 1/3125 : Rat) := by decide +kernel

#print axioms block_digits
#print axioms seed_closed
#print axioms first_full
#print axioms zero_loop
#print axioms pair_loop
#print axioms missing_word
#print axioms present_word
#print axioms rational_identities
end EndpointGerms72
