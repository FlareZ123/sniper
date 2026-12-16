import RichPlane8
open RichPlane8
namespace RichCurveCover8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
-- Packed weight vector, one hexadecimal digit per point.
def weightAt (packed p : Nat) : Nat := (packed >>> (4*p)) &&& 15
def weightCheck (e packed p : Nat) : Bool := weightAt packed p == (incTable.getD p []).countP e.testBit
-- Top-six bound calculated by counting weights at every threshold.
def topSix (packed : Nat) (ps : List Nat) (m : Nat) : Nat :=
  ((List.range' 1 m).map fun t => min 6 (ps.countP (fun p => weightAt packed p >= t))).sum
-- In the capacity-equality case, the unique six highest points are provided.
def lineCheck (cm e packed n m l : Nat) : Bool :=
  let ps := eligible cm l
  let ub := topSix packed ps m - (if e.testBit l then 5 else 0) + 3*m
  if ub < n then true else
    ub == n &&
    let S := ps.filter (fun p => weightAt packed p >= m-1)
    S.length == 6 && (S.map (weightAt packed)).sum == topSix packed ps m &&
    let sm := mask S
    let rest := e &&& (allMask ^^^ (S.foldl (fun z p => z ||| incMasks.getD p 0) 0))
    outsideCount rest == 3*m &&
    ids.all (fun p => (sm ||| cm).testBit p || (incTable.getD p []).countP rest.testBit < m)


structure Certificate where
  C : List Nat
  cm : Nat
  e : Nat
  packed : Nat
  n : Nat
  m : Nat

def Valid (a b : Nat) (R : Option (Nat × Nat)) (c : Certificate) : Prop :=
  CPoints a b R = c.C ∧
  c.C.length = (rationalE a b).length ∧
  mask c.C = c.cm ∧
  outsideLines c.C = c.e ∧
  outsideCount c.e = c.n ∧
  (c.C.length < 23 ∨ c.n > 8*c.m) ∧
  ids.all (fun p => weightAt c.packed p <= c.m) = true ∧
  ids.all (weightCheck c.e c.packed) = true ∧
  ids.all (lineCheck c.cm c.e c.packed c.n c.m) = true

def sub17 (x y : Nat) : Nat := (x+17-y%17)%17
def inv17 (x : Nat) : Nat := x^15%17
abbrev EPoint := Option (Nat × Nat)
def ecadd (a : Nat) (P Q : EPoint) : EPoint :=
  match P,Q with
  | none,Q => Q
  | P,none => P
  | some (x,y),some (X,Y) =>
    if x == X && (y+Y)%17 == 0 then none else
    let m := if x == X then (3*x*x+a)*inv17 ((2*y)%17)%17 else sub17 Y y*inv17 (sub17 X x)%17
    let z := sub17 (sub17 (m*m%17) x) X
    some (z,sub17 (m*sub17 x z%17) y)
def triple (a : Nat) (P : EPoint) : EPoint := ecadd a (ecadd a P P) P
def covers (a b : Nat) (rs : List EPoint) : Bool :=
  let E := rationalE a b
  let ts := E.map (triple a)
  E.all fun R => rs.any (fun S => ts.any (fun Q => ecadd a S Q == R))
theorem ids_chunks : ids = (List.range' 0 32) ++ (List.range' 32 32) ++ (List.range' 64 32) ++ (List.range' 96 32) ++ (List.range' 128 32) ++ (List.range' 160 32) ++ (List.range' 192 32) ++ (List.range' 224 32) ++ (List.range' 256 32) ++ (List.range' 288 19) := by decide
end RichCurveCover8
