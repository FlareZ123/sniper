import Init
set_option autoImplicit false

/-!
Direct kernel computation for the seven consecutive odd primes
11,13,17,19,23,29,31. This is deliberately not the literal
triangular n=7 source block (which begins at global prime rank 20).
The numerical prime-rank and primality explanation is external to
the below kernel calculation; the arithmetic incidences are exact.
-/
private def windowPrimes : List Nat := [11,13,17,19,23,29,31]
example : ((2:Nat)^10)%11 = 1 := by decide
example : ((2:Nat)^5)%11 ≠ 1 := by decide
example : ((2:Nat)^2)%11 ≠ 1 := by decide
example : ((2:Nat)^5)%31 = 1 := by decide
example : ((2:Nat)^1)%31 ≠ 1 := by decide
example : windowPrimes.map (fun r => decide (11 ∣ (2:Nat)^(r-1)-1)) =
  windowPrimes.map (fun r => decide (31 ∣ (2:Nat)^(r-1)-1)) := by decide
