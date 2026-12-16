import Std.Tactic

/-! Independent finite profile and field-scalar checks for the inactive-singleton
    exterior equality obstruction. The mathematical manuscript proves the
    actual-position Fourier and affine-substitution lemmas. -/
namespace InactiveExterior17

def types : List Nat := List.range' 4 12
def bitDot (g w : Nat) : Bool := ((List.range 4).countP (fun i => g.testBit i && w.testBit i)) % 2 == 1
def prof (marks : List Nat) (shifts : List Int) (extras : List Nat) : List Int :=
  types.map fun g => match (marks.zip shifts).find? (fun x => x.1 == g) with
    | some x => x.2
    | none => if extras.contains g then 1 else 0
def gap (d : List Int) (w : Nat) : Int :=
  ((types.zip d).filter (fun x => bitDot x.1 w)).foldl (fun s x => s + 1 - 2*x.2) 0
def minOrbit (d : List Int) (ws : List Nat) : Bool :=
  d.sum == 3 && (List.range 16).all (fun w => gap d w >= 0) &&
  (List.range 16).filter (fun w => gap d w == 0) == ws
def flipMarks (marks : List Nat) (shifts : List Int) (w : Nat) : List Int :=
  (marks.zip shifts).map fun (g,x) => if bitDot g w then 1-x else x
def flipExtras (marks extras : List Nat) (w : Nat) : List Nat :=
  (types.filter (fun g => !marks.contains g)).filter (fun g => extras.contains g != bitDot g w)
def avoids (marks ws : List Nat) : Bool :=
  ws.all (fun w => marks.all (fun g => !bitDot g w))

def triple : List Nat := [4,8,12]
def triP : List Nat := [5,6,7,9]
def triP' : List Nat := [9,13,14,15]
def row : List Nat := [4,5,6,7]
def rowP : List Nat := [8,9,10,15]

-- If no marked type is active, a good triple avoids the marks.
theorem zeroMassGoodProfiles :
  minOrbit (prof triple [0,0,0] [5,6,7]) [0] = true ∧
  minOrbit (prof row [0,0,0,0] [8,9,10]) [0] = true := by decide

-- Saturation forces nonzero constant projections on both active marks,
-- including a three-position (mass-one) type when it is neutral.
theorem tripleSingleDeficits :
  minOrbit (prof triple [-1,0,0] [7,9,14,15]) [0,1,2] = true ∧
  minOrbit (prof triple [0,-1,0] triP) [0,1,3] = true ∧
  avoids triple [0,1,2,3] = true := by decide

theorem tripleSingletonPlus :
  minOrbit (prof triple [-1,-1,1] [7,11,13,14]) [0,1,2] = true ∧
  avoids triple [0,1,2] = true := by decide

-- The two deficit-one interior sums are equal; the deficit-two orbit
-- combines those exact same interior sums with the two exterior plus factors.
theorem tripleOrbitBridge :
  flipExtras triple triP 4 = triP' ∧
  minOrbit (prof triple [0,-1,0] triP') [0,1,3] = true ∧
  minOrbit (prof triple [0,-2,1] triP) [0,1,3,4,5,7] = true ∧
  [0,1,3].all (fun w => flipMarks triple [0,-2,1] w == [0,-2,1]) = true ∧
  [4,5,7].all (fun w => flipMarks triple [0,-2,1] w == [1,-2,0]) = true := by decide

-- Same fixed interior selection and same two-element orbit for all row deficits.
theorem rowSingleDeficits :
  (List.range 4).all (fun j =>
    minOrbit (prof row ((List.range 4).map (fun i => if i == j then -1 else 0))
      [12,13,14,15]) [0,8]) = true ∧ avoids row [0,8] = true := by decide

-- The mixed 3+1 interior profile, and its low-character flips, are crucial:
-- unlike the 4+0 interior profile, every indicated deficit-one orbit avoids the marks.
theorem rowOrbitBridge :
  flipExtras row rowP 1 = [8,10,11,13] ∧
  flipExtras row rowP 3 = [8,13,14,15] ∧
  [0,1,3].all (fun w => minOrbit (prof row [-1,0,0,0] (flipExtras row rowP w)) [0,8]) = true ∧
  minOrbit (prof row [-2,1,0,0] rowP) [0,1,3,8,9,11] = true ∧
  [0,8].all (fun w => flipMarks row [-2,1,0,0] w == [-2,1,0,0]) = true ∧
  [1,9].all (fun w => flipMarks row [-2,1,0,0] w == [-2,0,0,1]) = true ∧
  [3,11].all (fun w => flipMarks row [-2,1,0,0] w == [-2,0,1,0]) = true := by decide

-- Integer mass/slot bounds, valid for arbitrary p and masses.
theorem deficitMass (p M : Int) (h : p-1 ≤ M-1) : p ≤ M := by omega

theorem positiveBigMass (p a b c d : Nat) (hp : 5 ≤ p) (h : a+b+c+d=p) :
  2 ≤ a ∨ 2 ≤ b ∨ 2 ≤ c ∨ 2 ≤ d := by omega

-- The following statements are genuinely generic field lemmas, including all
-- finite fields of odd characteristic. We absorb the common nonzero product
-- and top coefficient into the scalar B and use the exact same B in each orbit.
open Lean.Grind
variable {F : Type} [Field F]

theorem triangleRelation (x y z A B C k : F)
    (hy : y ≠ 0) (hk : k ≠ 0)
    (hB : A*B = k*y) (hC : A*C = k*y)
    (hD : A*(z*B+x*C) = k*y*y) : y = x+z := by
  have hyk : k*y ≠ 0 := by grind
  have h : (z+x-y)*(k*y) = 0 := by grind
  grind

theorem rowRelation (t a b c A B C D k : F)
    (ht : t ≠ 0) (hk : k ≠ 0)
    (hB : A*B=k*t) (hC : A*C=k*t) (hD : A*D=k*t)
    (hE : A*(a*B+c*C+b*D)=k*t*t) : t=a+b+c := by
  have htk : k*t ≠ 0 := by grind
  have h : (a+b+c-t)*(k*t) = 0 := by grind
  grind

theorem tripleTwoLargeImpossible (x y z : F) (hz : z ≠ 0) (h2 : (2:F) ≠ 0)
    (hx : x=y+z) (hy : y=x+z) : False := by grind

theorem tripleMassOneImpossible (x y z : F) (hx : x ≠ 0) (h2 : (2:F) ≠ 0)
    (hy : y=x+z) (htotal : 3*x-y+z=0) : False := by grind

theorem tripleOneActiveImpossible (x y z : F) (hy : y ≠ 0) (h2 : (2:F) ≠ 0)
    (hrel : y=x+z) (htotal : x+y+z=0) : False := by grind

theorem rowImpossible (t a b c : F) (ht : t ≠ 0) (h2 : (2:F) ≠ 0)
    (hrel : t=a+b+c) (htotal : t+a+b+c=0) : False := by grind

#print axioms zeroMassGoodProfiles
#print axioms tripleSingleDeficits
#print axioms tripleSingletonPlus
#print axioms tripleOrbitBridge
#print axioms rowSingleDeficits
#print axioms rowOrbitBridge
#print axioms deficitMass
#print axioms positiveBigMass
#print axioms triangleRelation
#print axioms rowRelation
#print axioms tripleTwoLargeImpossible
#print axioms tripleMassOneImpossible
#print axioms tripleOneActiveImpossible
#print axioms rowImpossible

end InactiveExterior17
