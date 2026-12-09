import Std
namespace AffineLineConvex13
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def raceFactor (q c i : Nat) : Nat := (q-i)*(q-c)
abbrev Fr := Nat × Nat
def fadd (a b : Fr) : Fr := (a.1*b.2+b.1*a.2,a.2*b.2)
def fscale (n : Nat) (a : Fr) : Fr := (n*a.1,a.2)
def fle (a b : Fr) : Bool := decide (a.1*b.2 ≤ b.1*a.2)
def flt (a b : Fr) : Bool := decide (a.1*b.2 < b.1*a.2)
def raceProb (q c j : Nat) : Fr :=
  let num := c * ((List.range j).map (raceFactor q c)).prod
  let den := ((List.range (j+1)).map (fun i => c + raceFactor q c i)).prod
  (num, den)
def exactCost (q d c : Nat) : Fr :=
  if c = 0 then (0,1) else
    ((List.range (d+1)).map (fun j => fscale (d+1-j) (raceProb q c j))).foldl fadd (0,1)
def choose2 (n : Nat) : Nat := n*(n-1)/2
def choose3 (n : Nat) : Nat := n*(n-1)*(n-2)/6
def rankGuard (q d : Nat) : Bool :=
  flt (fscale (q-1) (fadd (exactCost q d 2) (exactCost q d (q-2)))) (choose3 (d+3),1)
def discreteConvex (q d : Nat) : Bool :=
  (List.range (q-2)).all fun i =>
    fle (fscale 2 (exactCost q d (i+1))) (fadd (exactCost q d i) (exactCost q d (i+2)))
def graphGuard (q d : Nat) : Bool :=
  let e := d-1
  let r := q-e
  decide (1 ≤ d ∧ d < q ∧ 4 ≤ r ∧ e < r ∧ 2*e < r+3 ∧
    r*choose3 r > 2*choose3 (q-1) ∧
    (q % 2 = 0 → 2*e < r ∧ q+1 < 2*r ∧
      r*choose2 (r-1) > 2*choose2 (2*q-3-r)))
def certificate (q d : Nat) : Bool :=
  rankGuard q d && discreteConvex q d && graphGuard q d

theorem check7 : certificate 7 3 = true := by decide
theorem check8 : certificate 8 3 = true := by decide
theorem check9 : certificate 9 4 = true := by decide
theorem check11 : certificate 11 4 = true := by decide
theorem check13 : certificate 13 5 = true := by decide
theorem check16 : certificate 16 6 = true := by decide
theorem check17 : certificate 17 7 = true := by decide
theorem check19 : certificate 19 7 = true := by decide
theorem check23 : certificate 23 8 = true := by decide
theorem check25 : certificate 25 9 = true := by decide
theorem check27 : certificate 27 9 = true := by decide
theorem check29 : certificate 29 10 = true := by decide
theorem check31 : certificate 31 10 = true := by decide
theorem check32 : certificate 32 10 = true := by decide
#print axioms check7
#print axioms check8
#print axioms check9
#print axioms check11
#print axioms check13
#print axioms check16
#print axioms check17
#print axioms check19
#print axioms check23
#print axioms check25
#print axioms check27
#print axioms check29
#print axioms check31
#print axioms check32
end AffineLineConvex13
