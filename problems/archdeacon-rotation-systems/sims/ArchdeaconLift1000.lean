import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Lean

def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (n-k) * falling n k

def factorial : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * factorial k

def binomial (n k : Nat) : Nat := falling n k / factorial k

def nextBound (m previous : Nat) : Nat :=
  let lower := (m * previous + (m - 7) - 1) / (m - 7)
  let gp := 94 * binomial (m - 4) 3
  let gu := 10 * binomial (m - 5) 2
  let g := Nat.gcd gp gu
  let r := (2184 * binomial m 7) % g
  lower + (r + g - lower % g) % g

def boundSeq : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | 3 => 0
  | 4 => 0
  | 5 => 0
  | 6 => 0
  | 7 => 0
  | 8 => 0
  | 9 => 4
  | n+1 => nextBound (n+1) (boundSeq n)

theorem binomial_1000_7 : binomial 1000 7 = 194280608456793000 := by decide
theorem bound_19 : boundSeq 19 = 12012 := by decide
theorem bound_999 : boundSeq 999 = 46711801043959716 := by decide
theorem bound_1000 : boundSeq 1000 = 47041088664790920 := by decide
theorem normalized_bound_1000 :
    47041088664790920 * 114587378475 =
      27744997679 * 194280608456793000 := by omega
theorem finite_constant_1000 :
    (79 * 114587378475 * 3290 + 235 * 27744997679) *
      53856067883250 =
      18108769370147 * (235 * 114587378475 * 3290) := by omega
theorem asymptotic_constant_1000 :
    3 * 72435077480588 * 53856067883250 =
      8 * 18108769370147 * 80784101824875 := by omega

#print axioms binomial_1000_7
#print axioms bound_19
#print axioms bound_999
#print axioms bound_1000
#print axioms normalized_bound_1000
#print axioms finite_constant_1000
#print axioms asymptotic_constant_1000
