import Lean

namespace MixedOddDual70

theorem collision_identity (n1 n2 n3 n4 n5 : Nat)
    (hn : n1+n2+n3+n4+n5 = 2049)
    (hm : n1+3*n2+7*n3+15*n4+31*n5 = 4095) :
    6*n2+42*n3+210*n4+930*n5 = 6138+24*n3+168*n4+840*n5 := by omega

theorem weighted_highline (n1 n2 n3 n4 n5 : Nat)
    (hn : n1+n2+n3+n4+n5 = 2049)
    (hm : n1+3*n2+7*n3+15*n4+31*n5 = 4095)
    (hc : 6498 ≤ 6*n2+42*n3+210*n4+930*n5) :
    15 ≤ n3+7*n4+35*n5 := by omega

theorem dim_dual (b m w d z : Nat)
    (hm : m+1=2*b) (hw : w=2*b) (_hd : d≤w)
    (hz : z+w-d=m) : z+1=d := by omega

def mul (a b : Nat) : Nat :=
  ((List.range 11).foldl (fun (t : Nat × Nat) i =>
    let (x,z) := t
    let y := x <<< 1
    (if y.testBit 11 then y ^^^ 2053 else y,
      if b.testBit i then z ^^^ x else z)) (a,0)).2

def remPoly (a b : Nat) : Nat :=
  (List.range (a.log2+1)).reverse.foldl (fun x i =>
    if x.testBit i && b.log2 ≤ i then x ^^^ (b <<< (i-b.log2)) else x) a

def modulusOK : Bool :=
  (List.range 62).all (fun i => remPoly 2053 (i+2) != 0)

def pow (a e : Nat) : Nat :=
  ((List.range 11).foldl (fun (t : Nat × Nat) i =>
    let (x,z) := t
    (mul x x, if e.testBit i then mul z x else z)) (a,1)).2

def fracOrbit (a : Nat) : List Nat :=
  [a,a^^^1,pow a 2046,pow (a^^^1) 2046,(pow a 2046)^^^1,(pow (a^^^1) 2046)^^^1]

def orbit (a : Nat) : List Nat :=
  ((List.range 11).foldl (fun (t : Nat × List Nat) _ =>
     (mul t.1 t.1, fracOrbit t.1 ++ t.2)) (a,[])).2

def reps : List Nat := [2,6,8,12,14,18,22,24,28,30,32,34,40,42,44,46,48,50,54,60,62,76,96,98,102,112,144,166,210,242,248]

def orbitOK : Bool :=
  let xs := reps.flatMap orbit
  xs.length == 2046 && xs.foldl (fun m a => m ||| (1 <<< a)) 0 == (2^2048-4)

theorem field_modulus : modulusOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem orbit_cover : orbitOK = true := by native_decide

abbrev V := Nat × Nat

def xorV (a b : V) : V := (a.1^^^b.1,a.2^^^b.2)
def sumV (s : List V) (u : Nat) : V :=
  s.zipIdx.foldl (fun z (v,i) => if u.testBit i then xorV z v else z) (0,0)
def det (u v : V) : Nat := mul u.1 v.2 ^^^ mul u.2 v.1

def rank (xs : List Nat) : Nat :=
  ((List.range 11).reverse.foldl (fun (t : List Nat × Nat) i =>
    match t.1.find? (fun x => x.testBit i) with
    | none => t
    | some x => (t.1.map (fun y => if y.testBit i then y^^^x else y),t.2+1)) (xs,0)).2

def detRank (s : List V) (r u : Nat) : Nat :=
  let ds := s.map (det (sumV s u))
  rank (ds ++ ds.map (mul r))

def near : List V := [(1194,966),(671,108),(715,1967),(389,1374),(6,724),(34,1484)]

def badDirections : List Nat := ((List.range 63).map (·+1)).filter (fun u => detRank near 18 u != 10)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem near_four : badDirections.length = 4 := by decide

#print axioms collision_identity
#print axioms weighted_highline
#print axioms dim_dual
#print axioms field_modulus
#print axioms orbit_cover
#print axioms near_four
end MixedOddDual70
