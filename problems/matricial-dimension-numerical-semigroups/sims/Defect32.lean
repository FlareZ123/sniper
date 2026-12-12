import Lean

set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Defect32

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def choose (n k : Nat) : Nat := if k≤n then fact n / (fact k * fact (n-k)) else 0

-- Coefficient of u^a v^b w^c in [X^n](1-X^8+uX+vX^7+wX^15)^(-1).
-- The generating-function/multinomial argument is given in the proof note.
def cf (n a b c : Nat) : Int :=
  let s := a+7*b+15*c
  if s ≤ n ∧ (n-s)%8 = 0 then
    let d := (n-s)/8
    (-1 : Int)^(a+b+c) * Int.ofNat (choose (a+b+c+d) a * choose (b+c+d) b * choose (c+d) c)
  else 0

def triples (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range (n+1)).flatMap fun a =>
    (List.range (n/7+1)).flatMap fun b =>
      (List.range (n/15+1)).map fun c => (a,b,c)

def checkDivU (n : Nat) : Bool :=
  (triples n).all fun (a,b,c) => decide (cf n a b c = 0 ∨ a > 0)

def checkWeight (n : Nat) : Bool :=
  (triples n).all fun (a,b,c) => decide (cf n a b c = 0 ∨ (a>0 ∧ (a-1+7*b+15*c)%8=0))

def check5 : Bool :=
  (triples 33).all fun (a,b,c) =>
    decide (cf 33 a b c = 0 ∨ cf 33 a b c % 5 = 0 ∨
      (a > 0 ∧ a-1 ≥ b+c ∧ (a-1-b-c)%8=0 ∧ (a-1-b-c)/8+b+c≥2))

theorem divU25 : checkDivU 25 = true := by decide
theorem divU33 : checkDivU 33 = true := by decide
theorem linear25 : cf 25 1 0 0 = -4 := by decide
theorem linear33 : cf 33 1 0 0 = -5 := by decide
theorem weight33 : checkWeight 33 = true := by decide
theorem non5_terms : check5 = true := by decide

def apery (r : Nat) : Nat := 40 * (r%8)+47*(r/8)
def good (n : Nat) : Bool := decide (apery (n%39) ≤ n)
def block (i : Nat) : List Nat :=
  (List.range 39).filter fun j => !good (389-(39*i+j))

theorem block0 : block 0 = [0,7] := by decide
theorem block1 : block 1 = [0,1,7,8,15] := by decide
theorem block2 : block 2 = [0,1,2,7,8,9,15,16,23] := by decide
theorem block3 : block 3 = [0,1,2,3,7,8,9,10,15,16,17,23,24,31] := by decide
theorem no_intermediate : ∀ j : Fin 6, (block 1).contains (9+j.val) = false := by decide

#print axioms divU25
#print axioms divU33
#print axioms linear25
#print axioms linear33
#print axioms weight33
#print axioms non5_terms
#print axioms block0
#print axioms block1
#print axioms block2
#print axioms block3
#print axioms no_intermediate
end Defect32
