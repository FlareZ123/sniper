import Std

/-! Finite geometry certificates for the rank-one selector theorem.
Group-ring membership is independently checked by the exact Python evaluator.
The tensor selector and topology are established in the mathematical manuscript. -/
namespace ExactTorsion133
abbrev Vec := List Int
abbrev Mat := List Vec
def entry (A : Mat) (i j : Nat) : Int := (A[i]?.getD [])[j]?.getD 0
def ventry (v : Vec) (i : Nat) : Int := v[i]?.getD 0
def build (n : Nat) (f : Nat → Nat → Int) : Mat := (List.range n).map (fun i => (List.range n).map (f i))
def mul (n : Nat) (A B : Mat) : Mat := build n (fun i j => ((List.range n).map (fun k => entry A i k * entry B k j)).sum)
def mv (A : Mat) (v : Vec) : Vec := A.map (fun row => ((row.zip v).map (fun (x,y) => x*y)).sum)
def dot (u v : Vec) : Int := ((u.zip v).map (fun (x,y) => x*y)).sum
def scale (p : Int) (v : Vec) : Vec := v.map (p*·)
def outer (u v : Vec) : Mat := u.map (fun x => v.map (x*·))
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def C2 : Mat := [[0, 1, 0, 1, 0, 1, 0], [1, 0, 0, 1, 1, 0, 0], [0, 0, 1, 1, 0, 0, 1], [1, 1, 1, 0, 0, 0, 0], [0, 1, 0, 0, 1, 0, 1], [1, 0, 0, 0, 0, 1, 1], [0, 0, 1, 0, 1, 1, 0]]
def u2 : Vec := [1, -1, 0, 0, 0, 0, 0]
def v2 : Vec := [0, -1, 1, 1, -1, 0, 0]
def w2 : Vec := [-1, 1, 0, 0, -1, 1, 0]
def z2 : Vec := [0, 0, 1, 0, -1, 0, 0]
def U2 : Vec := [-1, 1, 0, 0, -1, 1, 0]
def V2 : Vec := [0, 0, 1, 0, -1, 0, 0]
def W2 : Vec := [1, -1, 0, 0, 0, 0, 0]
def Z2 : Vec := [0, -1, 1, 1, -1, 0, 0]
theorem gram2 : mul 7 C2 C2 = build 7 (fun i j => if i = j then 3 else 1) := by decide
theorem pairs2 : dot v2 u2 = 1 ∧ dot v2 w2 = 0 ∧ dot z2 u2 = 0 ∧ dot z2 w2 = 1 := by decide
theorem dualPairs2 : dot V2 U2 = 1 ∧ dot V2 W2 = 0 ∧ dot Z2 U2 = 0 ∧ dot Z2 W2 = 1 := by decide
theorem scale2 : mv C2 u2 = U2 ∧ mv C2 v2 = scale 2 V2 ∧ mv C2 w2 = scale 2 W2 ∧ mv C2 z2 = Z2 := by decide
theorem zeroSums2 : u2.sum = 0 ∧ v2.sum = 0 ∧ w2.sum = 0 ∧ z2.sum = 0 := by decide

def C3 : Mat := [[0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0], [1, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0], [0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 1, 0], [0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1], [1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1], [0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0], [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1], [0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0], [0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0], [1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0], [0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0], [0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 1]]
def u3 : Vec := [1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def v3 : Vec := [0, -1, 0, 1, 1, 0, -1, 0, 0, 0, 0, 1, -1]
def w3 : Vec := [-1, 1, 0, 0, 0, -1, -1, 1, 0, 0, 1, 0, 0]
def z3 : Vec := [0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0]
def U3 : Vec := [-1, 1, 0, 0, 0, -1, -1, 1, 0, 0, 1, 0, 0]
def V3 : Vec := [0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0]
def W3 : Vec := [1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def Z3 : Vec := [0, -1, 0, 1, 1, 0, -1, 0, 0, 0, 0, 1, -1]
theorem gram3 : mul 13 C3 C3 = build 13 (fun i j => if i = j then 4 else 1) := by decide
theorem pairs3 : dot v3 u3 = 1 ∧ dot v3 w3 = 0 ∧ dot z3 u3 = 0 ∧ dot z3 w3 = 1 := by decide
theorem dualPairs3 : dot V3 U3 = 1 ∧ dot V3 W3 = 0 ∧ dot Z3 U3 = 0 ∧ dot Z3 W3 = 1 := by decide
theorem scale3 : mv C3 u3 = U3 ∧ mv C3 v3 = scale 3 V3 ∧ mv C3 w3 = scale 3 W3 ∧ mv C3 z3 = Z3 := by decide
theorem zeroSums3 : u3.sum = 0 ∧ v3.sum = 0 ∧ w3.sum = 0 ∧ z3.sum = 0 := by decide

end ExactTorsion133
#print axioms ExactTorsion133.gram2
#print axioms ExactTorsion133.pairs2
#print axioms ExactTorsion133.dualPairs2
#print axioms ExactTorsion133.scale2
#print axioms ExactTorsion133.zeroSums2
#print axioms ExactTorsion133.gram3
#print axioms ExactTorsion133.pairs3
#print axioms ExactTorsion133.dualPairs3
#print axioms ExactTorsion133.scale3
#print axioms ExactTorsion133.zeroSums3
