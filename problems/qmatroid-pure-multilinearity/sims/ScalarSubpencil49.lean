import Std
open Lean.Grind

namespace ScalarSubpencil49
set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- Support of det(C+bI) after splitting GF(16)/GF(4).
def detSupport : List Nat := [0,1,2,4,5,6,8,9,10]
def wedgeSupport : List Nat := [0,1,2,4,5,8]
def pairs (xs ys : List Nat) : List (Nat × Nat) :=
  xs.flatMap fun x => ys.map fun y => (x,y)
def survives (p : Nat × Nat) : Bool :=
  let e := p.1 + 2*p.2
  e > 0 && e % 15 == 0

theorem cubeSupport : (pairs detSupport detSupport).filter survives = [(5,5),(10,10)] := by decide
theorem inverseWedgeSupport : (pairs wedgeSupport detSupport).filter survives = [(5,5)] := by decide
theorem scalarWedgeSupport : ([2,5,8] : List Nat).all (fun n => n % 15 != 0) = true := by decide

-- In characteristic two, the polar coefficient of a binary quadratic
-- form is its value at (1,1) plus the two axis values.
theorem polarValue {R : Type} [CommRing R] (h2 : (2:R)=0)
    (a b c : R) : (a+b+c)+a+c=b := by grind

-- GF(4) encoded using X^2+X+1.
def mul4 (x y : Nat) : Nat :=
  let r := if y % 2 == 1 then x else 0
  let s := if x*2 >= 4 then (x*2) ^^^ 7 else x*2
  r ^^^ (if y / 2 == 1 then s else 0)
def sq4 (x : Nat) : Nat := mul4 x x

def anisotropic (a b c : Nat) : Bool :=
  (pairs (List.range 4) (List.range 4)).all fun (x,y) =>
    if x == 0 && y == 0 then true else
      (mul4 a (sq4 x) ^^^ mul4 b (mul4 x y) ^^^ mul4 c (sq4 y)) != 0

-- Every anisotropic GF(4) binary quadratic form has a nonzero polar term.
theorem anisotropicPolar :
  (List.range 4).all (fun a => (List.range 4).all (fun c => !anisotropic a 0 c)) = true := by decide

theorem anisotropicCount :
  ((pairs (List.range 4) (List.range 4)).flatMap fun (a,c) =>
    (List.range 4).filter fun b => anisotropic a b c).length = 18 := by decide

#print axioms cubeSupport
#print axioms inverseWedgeSupport
#print axioms scalarWedgeSupport
#print axioms polarValue
#print axioms anisotropicPolar
#print axioms anisotropicCount
end ScalarSubpencil49
