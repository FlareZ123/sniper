import Lean

set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Defect33

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def choose (n k : Nat) : Nat := if k≤n then fact n / (fact k * fact (n-k)) else 0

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

def check (n : Nat) : Bool :=
  (triples n).all fun (a,b,c) =>
    decide (cf n a b c=0 ∨ (a≥2 ∧ (a-2+7*b+15*c)%8=0))

theorem divU226 : check 26 = true := by decide
theorem divU234 : check 34 = true := by decide
theorem constant26 : cf 26 2 0 0 = 10 := by decide
theorem constant34 : cf 34 2 0 0 = 15 := by decide

def apery (r : Nat) : Nat := 40 * (r%8)+47*(r/8)
def good (n : Nat) : Bool := decide (apery (n%39) ≤ n)
def block (i : Nat) : List Nat :=
  (List.range 39).filter fun j => !good (389-(39*i+j))
theorem block4 : block 4 = [0,1,2,3,4,7,8,9,10,11,15,16,17,18,23,24,25,31,32] := by decide
theorem blocksmall : ∀ i : Fin 5, (block i.val).all (fun j => j<38) = true := by decide
theorem carry_indices : ∀ j : Fin 5, 33<34+j.val ∧ 34+j.val<39 ∧ 34+j.val-7=27+j.val := by decide
theorem binomial_degree_arithmetic : ∀ j : Fin 3, 7+j.val≤9 ∧ j.val+1≤3 := by decide

#print axioms divU226
#print axioms divU234
#print axioms constant26
#print axioms constant34
#print axioms block4
#print axioms blocksmall
#print axioms carry_indices
#print axioms binomial_degree_arithmetic
end Defect33
