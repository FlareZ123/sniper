-- Agent 100: exact arithmetic for the 63- and 65-vertex witnesses.
-- The graph-to-polynomial bijection is proved in the accompanying manuscript.
import Std

def mul (p : Nat → Nat → Nat) (m u q : Nat) : Nat → Nat → Nat := fun c j =>
  m * p c j + (if c = 0 then 0 else q * p (c-1) j) +
  (if j = 0 then 0 else u * p c (j-1))

def coeff : List (Nat × Nat × Nat) → Nat → Nat → Nat
  | [], c, j => if c = 0 ∧ j = 0 then 1 else 0
  | (m,u,q) :: rest, c, j => mul (coeff rest) m u q c j

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def falling (a c : Nat) : Nat := (List.range c).foldl (fun x i => x*(a-i)) 1

def top (ts : List (Nat × Nat × Nat)) (a : Nat) : Nat :=
  ((List.range (a+1)).map fun c => falling a c * coeff ts c 0).foldl (· + ·) 0

def ts63 := List.replicate 4 (1,0,1) ++ List.replicate 8 (1,1,2) ++ List.replicate 3 (1,2,3)
def ts65 := List.replicate 3 (1,0,1) ++ List.replicate 12 (1,1,2)

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem exact63 : fact 11 * coeff ts63 11 2 = 134833202380800 ∧
    fact 11 * coeff ts63 11 1 = 132184004198400 ∧
    top ts63 11 = 136640613459780 := by decide

theorem exact65 : fact 11 * coeff ts65 11 2 = 78908807577600 ∧
    fact 11 * coeff ts65 11 1 = 77866500096000 ∧
    top ts65 11 = 84989725451698 := by decide

theorem valley63 : fact 11 * coeff ts63 11 2 > fact 11 * coeff ts63 11 1 ∧
    top ts63 11 > fact 11 * coeff ts63 11 1 := by rw [exact63.1,exact63.2.1,exact63.2.2]; decide

theorem valley65 : fact 11 * coeff ts65 11 2 > fact 11 * coeff ts65 11 1 ∧
    top ts65 11 > fact 11 * coeff ts65 11 1 := by rw [exact65.1,exact65.2.1,exact65.2.2]; decide

#print axioms exact63
#print axioms exact65
#print axioms valley63
#print axioms valley65
