
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ThreeStable111

abbrev QTable := List Nat

def pol (q : QTable) (x y : Nat) : Nat :=
  q[x]! ^^^ q[y]! ^^^ q[x ^^^ y]!

def indices (d : Nat) : List Nat := List.range (2^d)

def goodLine (a b c : Nat) : Bool :=
  !(a != 0 && b != 0 && a != b && c == (a ^^^ b))

def good (d : Nat) (q : QTable) : Bool :=
  (indices d).all fun x =>
    (List.range x).all fun y => goodLine q[x]! q[y]! q[x ^^^ y]!

def radFree (d : Nat) (q : QTable) : Bool :=
  ((indices d).drop 1).all fun x =>
    (List.range d).any fun i => pol q x (2^i) != 0

def pad (d : Nat) (q : QTable) : QTable :=
  ((indices d).map fun x => q[x % q.length]!)

-- Extend a coset one coordinate at a time; the new table has q(x+z) =
-- q(x) xor q(z) xor the linear polar form B(z,x).
def extendStep (q : QTable) (a i : Nat)
    (state : QTable × QTable) : List (QTable × QTable) :=
  let (vals, lin) := state
  let m := 2^i
  (List.range 4).filterMap fun b =>
    let lin1 := lin.map (· ^^^ b)
    let vals1 := ((List.range m).map fun j => q[m+j]! ^^^ a ^^^ lin1[j]!)
    let cross := (List.range m).all fun j => (List.range m).all fun k =>
      goodLine vals[j]! vals1[k]! q[m+(j^^^k)]!
    let inner := (List.range m).all fun j => (List.range j).all fun k =>
      goodLine vals1[j]! vals1[k]! q[j^^^k]!
    if cross && inner then some (vals ++ vals1, lin ++ lin1) else none

def extend (d : Nat) (q : QTable) : List QTable :=
  (List.range 4).flatMap fun a =>
    let states := (List.range d).foldl
      (fun states i => states.flatMap (extendStep q a i))
      [([a], [0])]
    states.map fun (vals, _) => q ++ vals

def core2 : List QTable := [
  [0,1,2,0], [0,1,2,1]]
def core3 : List QTable := [
  [0,1,2,0,0,1,3,1],
  [0,1,2,0,0,1,0,2],
  [0,1,2,0,0,0,3,0],
  [0,1,2,0,1,1,2,1]]
def core4 : List QTable := [
  [0,1,2,0,0,1,2,0,0,0,3,0,3,3,0,3],
  [0,1,2,0,0,1,2,0,1,1,2,1,2,2,1,2],
  [0,1,2,1,0,1,2,1,0,0,2,0,2,2,0,2]]
def cores (d : Nat) : List QTable :=
  if d == 2 then core2 else if d == 3 then core3 else
  if d == 4 then core4 else []

-- Each W permutation fixes 0 and permutes the three nonzero elements.
def wPerms : List QTable :=
  [[0,1,2,3], [0,1,3,2], [0,2,1,3],
   [0,2,3,1], [0,3,1,2], [0,3,2,1]]

-- At each step the table of linear images has exactly one value per
-- vector in the current coordinate subspace. Independence is checked
-- by x not belonging to that table; matching new half is a literal
-- check on all the new vectors, not just basis colors.
def isoRec (q r : QTable) (d : Nat) : Nat → QTable → Bool
  | 0, _ => true
  | k+1, imgs =>
    let m := imgs.length
    ((indices d).drop 1).any fun x =>
      !imgs.contains x &&
      (List.range m).all (fun j => q[m+j]! == r[imgs[j]! ^^^ x]!) &&
      isoRec q r d k (imgs ++ imgs.map (· ^^^ x))

def isometric (d : Nat) (q r : QTable) : Bool :=
  wPerms.any fun p => isoRec q (r.map (fun x => p[x]!)) d d [0]

def parentCases (d : Nat) : List QTable :=
  (List.range 3).flatMap fun z =>
    (cores (d-1-z)).map (pad (d-1))

def extensions (d : Nat) : List QTable :=
  (parentCases d).flatMap (extend (d-1))

def nondegenerateExtensions (d : Nat) : List QTable :=
  (extensions d).filter (radFree d)

def covered (d : Nat) : Bool :=
  (nondegenerateExtensions d).all fun q =>
    (cores d).any fun r => isometric d q r

-- Direct formula to check each listed table is genuinely quadratic:
-- a quadratic map over F2 has a linear coefficient at each basis
-- vector and a bilinear coefficient at each unordered basis pair.
def qEval (d : Nat) (q : QTable) (x : Nat) : Nat :=
  let selected := (List.range d).filter fun i => x.testBit i
  selected.foldl (fun acc i =>
    (selected.filter (· < i)).foldl
      (fun z j => z ^^^ pol q (2^i) (2^j))
      (acc ^^^ q[2^i]!)) 0

def correctCore (d : Nat) (q : QTable) : Bool :=
  q.length == 2^d && q[0]! == 0 &&
  q.all (· < 4) &&
  q.contains 1 && q.contains 2 &&
  good d q && radFree d q &&
  (indices d).all (fun x => qEval d q x == q[x]!)

theorem core2Valid : core2.all (correctCore 2) = true := by decide
theorem core3Valid : core3.all (correctCore 3) = true := by decide
theorem core4Valid : core4.all (correctCore 4) = true := by decide

theorem extensions3_count : (extensions 3).length = 64 := by decide
theorem extensions4_count : (extensions 4).length = 192 := by decide
theorem extensions5_count : (extensions 5).length = 288 := by decide
theorem extensions6_count : (extensions 6).length = 152 := by decide
theorem extensions7_count : (extensions 7).length = 48 := by decide

theorem nondegenerate3_count : (nondegenerateExtensions 3).length = 56 := by decide
theorem nondegenerate4_count : (nondegenerateExtensions 4).length = 96 := by decide
theorem covered3 : covered 3 = true := by decide
theorem covered4 : covered 4 = true := by decide
theorem excluded5 : (nondegenerateExtensions 5).isEmpty = true := by decide
theorem excluded6 : (nondegenerateExtensions 6).isEmpty = true := by decide
theorem excluded7 : (nondegenerateExtensions 7).isEmpty = true := by decide

-- Independent-color rigidity, three linearly independent square values
-- identified with the basis 1,2,4 of F2^3.
def cubeTable (a b c : Nat) : QTable :=
  [0,1,2,a,4,b,c,1^^^2^^^4^^^a^^^b^^^c]
def noMixedLine (a b c : Nat) : Bool :=
  if a != 0 && b != 0 && a != b then c == 0 || c == a || c == b else true

def cubeOK (a b c : Nat) : Bool :=
  let q := cubeTable a b c
  (indices 3).all fun x => (indices 3).all fun y =>
    noMixedLine q[x]! q[y]! q[x^^^y]!

theorem cubeRigid :
    (([0,1,2] : List Nat).all fun a =>
      ([0,1,4] : List Nat).all fun b =>
        ([0,2,4] : List Nat).all fun c =>
          !cubeOK a b c || (a == 0 && b == 0 && c == 0)) = true := by decide

#print axioms core2Valid
#print axioms core3Valid
#print axioms core4Valid
#print axioms extensions3_count
#print axioms extensions4_count
#print axioms extensions5_count
#print axioms extensions6_count
#print axioms extensions7_count
#print axioms nondegenerate3_count
#print axioms nondegenerate4_count
#print axioms covered3
#print axioms covered4
#print axioms excluded5
#print axioms excluded6
#print axioms excluded7
#print axioms cubeRigid

end ThreeStable111
