import Std

-- Exact scalar checks used in the improved forbidden-pattern and packing bound.
theorem reprSlack : (309530197 : Nat) * 59049 > 1024 * 17199267840 := by decide
theorem unreprSlack : (2133761 : Nat) * 59049 > 1024 * 76527504 := by decide
theorem zeroSlack : (59049 : Nat) > 1024 * 18 := by decide
theorem tailGap : (1024 : Nat) * 19683 > 59049 := by decide
theorem perturbedGap : (1000000 : Nat) > 40 * 19683 := by decide
theorem packing29 : (28 : Nat) * 29 - 490 >= 11 * 29 := by decide
theorem packingMonotone (k : Nat) (hk : k >= 29) : 28*k >= 11*k+490 := by omega
#print axioms reprSlack
#print axioms unreprSlack
#print axioms zeroSlack
#print axioms tailGap
#print axioms perturbedGap
#print axioms packing29
#print axioms packingMonotone
