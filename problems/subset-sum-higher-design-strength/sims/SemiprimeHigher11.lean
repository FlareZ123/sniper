import Std

/- Exact residual character sum for the comparable higher-quotient semiprime
   singleton theorem. The character-filter bridge is proved in the manuscript;
   these declarations check the literal finite arithmetic, not that bridge. -/
namespace SemiprimeHigher11

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def primeRam (p v : Nat) : Int := if v % p = 0 then (p : Int)-1 else -1

def ram (s v : Nat) : Int :=
  if s = 1 then 1 else if s = 5 then primeRam 5 v
  else if s = 7 then primeRam 7 v else primeRam 5 v * primeRam 7 v

def sumInt (xs : List Int) : Int := xs.foldl (· + ·) 0

def triangle (s u z : Nat) : Int := sumInt ((List.range u).map fun j =>
  let i := j+1
  sumInt ((List.range (u-i+1)).map fun h => ram s (i*z+15*h+10)))

def scaledForced (z : Nat) : Int := sumInt ([1,5,7,35].map fun s =>
  sumInt ((List.range (15/s+1)).map fun l =>
    let sign : Int := if l % 2 = 0 then 1 else -1
    sign * (choose (35/s) l : Int) * triangle s (15-s*l) z))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem residual_one : scaledForced 1 = 35 * 13469586 := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem residual_five : scaledForced 5 = 35 * 13469594 := by decide +kernel

theorem residual_nonconstant : scaledForced 1 ≠ scaledForced 5 := by
  rw [residual_one, residual_five]
  decide

#print axioms residual_one
#print axioms residual_five
#print axioms residual_nonconstant
end SemiprimeHigher11
