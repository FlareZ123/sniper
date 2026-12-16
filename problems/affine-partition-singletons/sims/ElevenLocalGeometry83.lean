import Std
namespace ElevenLocalGeometry83

def elems := List.range 11

def profiles : List (Nat × Nat × Nat) :=
  elems.flatMap (fun b => elems.map (fun c => (1,b,c))) ++
  elems.map (fun c => (0,1,c)) ++ [(0,0,1)]

def pow11 (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (x * pow11 x n) % 11

def data (a b c t : Nat) : List (Nat × Nat × Nat) :=
  let xs := elems.filter (fun x => x != 0 && x != 1 && x != t)
  let x0 := xs[0]!
  let x1 := xs[1]!
  xs.map fun x =>
    let q := (pow11 x a * pow11 (x+10) b * pow11 (x+11-t) c) % 11
    let k := (x*(x+10)*(x+11-t)*(x+11-x0)*(x+11-x1)*pow11 q 9) % 11
    (x,q,k)

def mom (d : List (Nat × Nat × Nat)) (j a : Nat) :=
  (d.foldl (fun u e => u+e.2.1*pow11 e.2.2 j*pow11 e.1 a) 0) % 11

def coeff (a b c t : Nat) : List Nat × List Nat :=
  let d := data a b c t
  ((List.range 6).map (mom d 2), (List.range 7).map (mom d 3))

def ok (u v : List Nat) (abc : Nat × Nat × Nat) : Bool :=
  let (a,b,c) := abc
  let r0 := a*a
  let r1 := 2*a*b
  let r2 := b*b+2*a*c
  let r3 := 2*b*c
  let r4 := c*c
  let r := [r0,r1,r2,r3,r4]
  let e (i : Nat) := ((List.zipWith (·*·) r (u.drop i)).foldl (·+·) 0) % 11
  if e 0 != 0 || e 1 != 0 then false else
    let s := [a*r0, a*r1+b*r0, a*r2+b*r1+c*r0, a*r3+b*r2+c*r1,
              a*r4+b*r3+c*r2, b*r4+c*r3, c*r4]
    ((List.zipWith (·*·) s v).foldl (·+·) 0) % 11 == 0

def viable (a b c t : Nat) :=
  let (u,v) := coeff a b c t
  profiles.any (ok u v)

def viableRoots (a b c : Nat) := (elems.drop 2).filter (viable a b c)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple111 : viableRoots 1 1 1 = [2, 3, 4, 5, 6, 7, 8, 9, 10] := by decide
#print axioms triple111
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple112 : viableRoots 1 1 2 = [6] := by decide
#print axioms triple112
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple113 : viableRoots 1 1 3 = [6] := by decide
#print axioms triple113
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple114 : viableRoots 1 1 4 = [2, 3, 4, 5, 6, 7, 8, 9, 10] := by decide
#print axioms triple114
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple121 : viableRoots 1 2 1 = [2] := by decide
#print axioms triple121
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple122 : viableRoots 1 2 2 = [2, 6, 10] := by decide
#print axioms triple122
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple123 : viableRoots 1 2 3 = [10] := by decide
#print axioms triple123
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple131 : viableRoots 1 3 1 = [2] := by decide
#print axioms triple131
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple132 : viableRoots 1 3 2 = [10] := by decide
#print axioms triple132
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple141 : viableRoots 1 4 1 = [2, 3, 4, 5, 6, 7, 8, 9, 10] := by decide
#print axioms triple141
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple211 : viableRoots 2 1 1 = [10] := by decide
#print axioms triple211
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple212 : viableRoots 2 1 2 = [2, 6, 10] := by decide
#print axioms triple212
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple213 : viableRoots 2 1 3 = [2] := by decide
#print axioms triple213
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple221 : viableRoots 2 2 1 = [2, 6, 10] := by decide
#print axioms triple221
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple222 : viableRoots 2 2 2 = [2, 6, 10] := by decide
#print axioms triple222
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple231 : viableRoots 2 3 1 = [6] := by decide
#print axioms triple231
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple311 : viableRoots 3 1 1 = [10] := by decide
#print axioms triple311
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple312 : viableRoots 3 1 2 = [2] := by decide
#print axioms triple312
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple321 : viableRoots 3 2 1 = [6] := by decide
#print axioms triple321
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple411 : viableRoots 4 1 1 = [2, 3, 4, 5, 6, 7, 8, 9, 10] := by decide
#print axioms triple411
end ElevenLocalGeometry83
