import Std

namespace DaviesMultiPure10

-- The three nonzero elements of F_2^2 are 1,2,3. We use 0,1,2
-- as names for these three elements in the local shape computation.
def colors : List Nat := [0,1,2]
def pairs : List (List Nat) := colors.map (fun x => [x,x])
def triples : List (List Nat) :=
  colors.flatMap fun x => colors.flatMap fun y => colors.filterMap fun z =>
    if x != y && y != z && x != z then some [x,y,z] else none

def choices (n : Nat) (xs : List (List Nat)) : List (List (List Nat)) :=
  match n with
  | 0 => [[]]
  | n+1 => xs.flatMap fun x => (choices n xs).map fun ys => x::ys

def shape (xs : List Nat) : Nat :=
  match xs with
  | [x,y,z] => if x == y && y == z then 3 else if y == z then 0 else
      if x == z then 1 else if x == y then 2 else 4
  | _ => 5
def valid (xs : List Nat) : Bool :=
  match xs with
  | [_] => true
  | [x,y] => x != y
  | [_,_,_] => true
  | _ => false

def columns (i : Nat) (xs : List (List Nat)) : List Nat := xs.map fun x => x[i]!

-- a,b,c count groups on port pairs 01,02,12, respectively;
-- d counts groups on all three ports.
def localRelation (a b c d : Nat) : List (List Nat) :=
  (choices a pairs).flatMap fun A => (choices b pairs).flatMap fun B =>
  (choices c pairs).flatMap fun C => (choices d triples).filterMap fun D =>
    let p0 := columns 0 A ++ columns 0 B ++ columns 0 D
    let p1 := columns 1 A ++ columns 0 C ++ columns 1 D
    let p2 := columns 1 B ++ columns 1 C ++ columns 2 D
    if valid p0 && valid p1 && valid p2 then
      some (([p0,p1,p2].filter (fun p => p.length == 3)).map shape)
    else none

def relation (a b c d : Nat) : List (List Nat) := (localRelation a b c d).eraseDups

def eqPair (x : Nat) : Bool := x < 3
def pureAllowed (s : List Nat) : Bool :=
  match s with
  | [x,y,z] =>
    (x == y && y == z) ||
    (x == 3 && y == z && eqPair y) ||
    (y == 3 && x == z && eqPair x) ||
    (z == 3 && x == y && eqPair x) ||
    (x == 4 && eqPair y && eqPair z && y != z) ||
    (y == 4 && eqPair x && eqPair z && x != z) ||
    (z == 4 && eqPair x && eqPair y && x != y)
  | _ => false

def shapes : List Nat := [0,1,2,3,4]
def allTriples : List (List Nat) := shapes.flatMap fun x => shapes.flatMap fun y => shapes.map fun z => [x,y,z]

theorem pure_relation_exact :
  (allTriples.all fun s => (relation 0 0 0 3).contains s == pureAllowed s) = true := by decide

-- Entries are upper bounds for the number of distinct defect cuts,
-- truncated at two, where 2 denotes no promised one-defect realization.
-- F, P_i, Q_i respectively.
def states : List (List Nat) :=
  [[0,0,0,2,2], [2,0,0,2,1], [0,2,0,2,1], [0,0,2,2,1],
   [0,1,1,0,2], [1,0,1,0,2], [1,1,0,0,2]]

def capped (x : Nat) : Nat := min 2 x

def rootCost (cs : List (List Nat)) (s : List Nat) : Nat :=
  ((cs.zip s).map fun p => p.1[p.2]!).foldl (· + ·) 0

def transfer (r : List (List Nat)) (cs : List (List Nat)) : List Nat :=
  shapes.map fun x =>
    (r.filterMap fun s => if s.head! == x then
      some (capped (rootCost cs s.tail! + (if x == 4 then 1 else 0))) else none).foldl min 2

def dominates (a b : List Nat) : Bool := (a.zip b).all fun p => p.1 <= p.2
def stateOK (s : List Nat) : Bool := states.any fun t => dominates s t

def checkOne (r : List (List Nat)) : Bool := states.all fun a => stateOK (transfer r [a])
def checkTwo (r : List (List Nat)) : Bool := states.all fun a => states.all fun b => stateOK (transfer r [a,b])
def checkRoot (r : List (List Nat)) : Bool := states.all fun a => states.all fun b => states.all fun c =>
  r.any fun s => rootCost [a,b,c] s <= 1

-- Complete two-triple profiles for a trivalent expanded host vertex,
-- ordered with triple ports 0,1; profile (2,0,0,1) has side width 1,
-- the other two have side width 2.
theorem two_port_profile_exhaustive :
  ((List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
      (List.range 4).flatMap fun c => (List.range 4).filterMap fun d =>
        if a+b+d == 3 && a+c+d == 3 && 1 <= b+c+d && b+c+d <= 2 then
          some [a,b,c,d] else none) = [[1,0,0,2],[2,0,0,1],[2,1,1,0]] := by decide

theorem transfer_201 : checkOne (relation 2 0 0 1) = true := by decide
theorem transfer_102 : checkOne (relation 1 0 0 2) = true := by decide
theorem transfer_211 : checkOne (relation 2 1 1 0) = true := by decide
theorem transfer_pure : checkTwo (relation 0 0 0 3) = true := by decide
theorem root_pure : checkRoot (relation 0 0 0 3) = true := by decide

-- For the peelability theorem: a pure trivalent group branch can realize
-- any incoming exact-pair shape with either two exact children, or one
-- distinct defect on a child missing that incoming shape. A missing shape
-- child has a boundary-distinct realization by the inductive invariant.
def exacts : List (List Nat) := [[0,1],[0,2],[1,2],[0,1,2]]
def pureFlex (x : Nat) (A B : List Nat) : Bool :=
  (relation 0 0 0 3).any fun t =>
    match t with
    | [a,b,c] => a == x &&
      ((A.contains b && B.contains c) ||
       (b == 4 && !(A.contains x) && B.contains c) ||
       (c == 4 && !(B.contains x) && A.contains b))
    | _ => false

theorem pure_flexible : ([0,1,2].all fun x => exacts.all fun A => exacts.all fun B => pureFlex x A B) = true := by decide

-- Root pure branch: either all three exact sets intersect, or one
-- deficient arm can be made distinct and the other two exact.
def pureRootFlex (A B C : List Nat) : Bool :=
  (relation 0 0 0 3).any fun t =>
    match t with
    | [a,b,c] =>
      (A.contains a && B.contains b && C.contains c) ||
      (a == 4 && A.length == 2 && B.contains b && C.contains c) ||
      (b == 4 && B.length == 2 && A.contains a && C.contains c) ||
      (c == 4 && C.length == 2 && A.contains a && B.contains b)
    | _ => false

theorem root_flexible : (exacts.all fun A => exacts.all fun B => exacts.all fun C => pureRootFlex A B C) = true := by decide

#print axioms pure_relation_exact
#print axioms two_port_profile_exhaustive
#print axioms transfer_201
#print axioms transfer_102
#print axioms transfer_211
#print axioms transfer_pure
#print axioms root_pure
#print axioms pure_flexible
#print axioms root_flexible

end DaviesMultiPure10
