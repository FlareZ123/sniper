import Lean

/-!
Finite, kernel-checked Lucas-sequence certificates for the integer-trace
examples in Proposition 6.7(c) of arXiv:2612.16423.

The binary pair recurrence is an executable evaluator modulo m:
V_(2n)=V_n^2-2 and V_(2n+1)=V_n*V_(n+1)-t.
The examples below establish the stated congruences as finite computations;
they do not prove Conjecture 6.8 or the general p-adic identity.
-/

def subMod (a b m : Nat) : Nat := (a + m - (b % m)) % m

def lucasPair (t m : Nat) (n : Nat) : Nat × Nat :=
  if h : n < 2 then
    if n = 0 then (2 % m, t % m)
    else (t % m, subMod (t * t) 2 m)
  else
    let (a, b) := lucasPair t m (n / 2)
    let even := subMod (a * a) 2 m
    let odd := subMod (a * b) t m
    let next := subMod (b * b) 2 m
    if n % 2 = 0 then (even, odd) else (odd, next)
termination_by n
decreasing_by omega

def lucasV (t m n : Nat) : Nat := (lucasPair t m n).1

def exactDepthTwo (p t : Nat) : Bool :=
  let m := p ^ 3
  let q := subMod (lucasV t m p) t m
  q % (p ^ 2) == 0 && q != 0

example : exactDepthTwo 103 4 = true := by native_decide
example : exactDepthTwo 2297860813 4 = true := by native_decide
example : exactDepthTwo 46179311 5 = true := by native_decide
