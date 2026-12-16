-- Agent 100: smaller odd-order pure gadgets; exact arithmetic.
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
def ts62 := List.replicate 4 (1,0,1) ++ [(2,0,1)] ++ List.replicate 3 (1,1,2) ++ List.replicate 7 (1,2,3)
def ts64 := [(1,0,1),(2,0,1),(2,1,3)] ++ List.replicate 11 (1,1,2)
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem exact62 : fact 11 * coeff ts62 11 2 = 437185359072000 ∧
    fact 11 * coeff ts62 11 1 = 434587972896000 ∧
    top ts62 11 = 438814537398415 := by decide
theorem exact64 : fact 10 * coeff ts64 10 2 = 10198263398400 ∧
    fact 10 * coeff ts64 10 1 = 10055201587200 ∧
    top ts64 10 = 10171775825834 := by decide
theorem valley62 : fact 11 * coeff ts62 11 2 > fact 11 * coeff ts62 11 1 ∧
    top ts62 11 > fact 11 * coeff ts62 11 1 := by rw [exact62.1,exact62.2.1,exact62.2.2]; decide
theorem valley64 : fact 10 * coeff ts64 10 2 > fact 10 * coeff ts64 10 1 ∧
    top ts64 10 > fact 10 * coeff ts64 10 1 := by rw [exact64.1,exact64.2.1,exact64.2.2]; decide

#print axioms exact62
#print axioms exact64
#print axioms valley62
#print axioms valley64
