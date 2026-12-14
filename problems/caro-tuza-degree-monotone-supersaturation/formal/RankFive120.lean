import Std

namespace RankFive120

def ix (n i j : Nat) : Nat := i * (2*n-i-1)/2 + (j-i-1)
def edge (n z i j : Nat) : Bool :=
  if i < j then z.testBit (ix n i j) else if j < i then z.testBit (ix n j i) else false

def deg (n z i : Nat) : Nat := ((List.range n).filter (edge n z i)).length
def edges (n z : Nat) : Nat := ((List.range n).map (deg n z)).sum / 2
def lower (n z i : Nat) : Nat := ((List.range n).filter (fun j => edge n z i j && decide (deg n z j < deg n z i))).length
def higher (n z i : Nat) : Nat := ((List.range n).filter (fun j => edge n z i j && decide (deg n z i < deg n z j))).length
def tied (n z i : Nat) : Nat := ((List.range n).filter (fun j => edge n z i j && decide (deg n z i = deg n z j))).length
def paths (n z : Nat) : Nat := ((List.range n).map (fun i =>
  let l := lower n z i; let h := higher n z i; let q := tied n z i
  l*h+q*(l+h)+q*(q-1)/2)).sum
def repeats (n z : Nat) : Nat := ((List.range n).map (tied n z)).sum / 2

def check (n z e p r : Nat) : Prop := edges n z = e ∧ paths n z = p ∧ repeats n z = r
instance (n z e p r : Nat) : Decidable (check n z e p r) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem witness0 : check 6 32764 13 27 4 := by decide
theorem witness1 : check 7 2064316 17 22 1 := by decide
theorem witness2 : check 8 255843960 20 22 1 := by decide
theorem witness3 : check 8 234602104 20 22 1 := by decide
theorem witness4 : check 9 60127245552 25 29 0 := by decide
theorem witness5 : check 10 28896522793456 29 20 0 := by decide
theorem witness6 : check 11 17345877853586368 35 34 0 := by decide
theorem witness7 : check 11 29730759648986080 35 34 0 := by decide
theorem witness8 : check 11 29590056520369120 35 34 1 := by decide
theorem witness9 : check 12 12143956117090699232 40 24 0 := by decide
theorem witness10 : check 13 248081036536128603033536 47 35 0 := by decide
theorem witness11 : check 14 793679870598315864395354048 53 35 0 := by decide

def budget (n e u : Nat) : Nat := (n*n*e + 6*n*u - 4*e*e)/(n*n)
theorem budgets : ([(9,25,29),(10,29,20),(11,35,34),(12,40,24),(13,47,35),(14,53,36),(15,61,40),(16,68,45),(17,77,45),(18,85,50),(19,95,50),(20,104,55),(21,115,55),(22,125,60),(24,148,65),(26,173,70),(28,200,75)].map (fun (n,e,u) => budget n e u)) = [13,7,13,7,10,11,10,12,10,12,10,12,10,12,12,12,11] := by decide

theorem forestZero (M k : Nat) (_hk : k ≥ 3) (h1 : M ≥ k) (h2 : 2*M ≤ 3*(k-1)) :
    let c := M-k+1; let r := k-1-2*(c-1)
    c ≥ 1 ∧ r ≥ 2 ∧ r+2*(c-1)=k-1 ∧ (k-1)+c=M := by
  dsimp; omega

theorem forestOne (M k : Nat) (_hk : k ≥ 3) (h1 : M ≥ k+1) (h2 : 2*M+1 ≤ 3*k) :
    let c := M-k; let r := k-2*(c-1)
    c ≥ 1 ∧ r ≥ 3 ∧ r+2*(c-1)=k ∧ k+c=M := by
  dsimp; omega

#print axioms witness0
#print axioms witness1
#print axioms witness2
#print axioms witness3
#print axioms witness4
#print axioms witness5
#print axioms witness6
#print axioms witness7
#print axioms witness8
#print axioms witness9
#print axioms witness10
#print axioms witness11
#print axioms budgets
#print axioms forestZero
#print axioms forestOne
end RankFive120
