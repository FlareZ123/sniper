import Std

namespace TwoToggle84
abbrev Pt := Int × Int
abbrev Entry := Pt × Nat × Nat

def add (p q : Pt) : Pt := (p.1 + q.1, p.2 + q.2)
def sub (p q : Pt) : Pt := (p.1 - q.1, p.2 - q.2)
def cross : List Pt := [(0,1),(0,2),(1,0),(1,1),(1,2),(1,3),(2,0),(2,1),(2,2),(2,3),(3,1),(3,2)]
def signs : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => (signs n).flatMap (fun s => [1::s, (-1)::s])

def walkFrom (x : Pt) : List Int → List Int → List Pt
  | s::ss,t::ts => let y := add x (s,0); let z := add y (0,t)
                    x::y::walkFrom z ss ts
  | _,_ => [x]

def walk (s t : List Int) := walkFrom (0,0) s t

def simple (v : List Pt) : Bool := v.eraseDups.length == v.length

def normalizedCross (v : List Pt) : Bool :=
  let u := v.foldl (fun x z => min x z.1) v.head!.1
  let w := v.foldl (fun y z => min y z.2) v.head!.2
  v.length == 12 && v.all (fun z => cross.contains (sub z (u,w)))

def formalCheck : Bool := (signs 6).all fun s => (signs 6).all fun t =>
  let v := walk s t
  if v.getLast! == (0,0) && simple v.dropLast then normalizedCross v.dropLast else true

-- All nonzero displacement closures have p/q in this list by the even sign sums.
def project (p q : Int) (v : Pt) : Int := q*v.1+p*v.2

def nonzeroCheck : Bool := [(2,1),(3,1),(3,2)].all fun pq =>
  (signs 6).all fun s => (signs 6).all fun t =>
    let v := walk s t
    let z := v.getLast!
    let w := v.dropLast.map (project pq.1 pq.2)
    if z != (0,0) && project pq.1 pq.2 z == 0 then w.eraseDups.length != 12 else true

def D (a b : Pt) : List Pt := [(0,0),a,b,add a b]
def u (U : List Entry) (r : Nat) (h : Pt) : Nat :=
  (U.filterMap fun e => if e.1 == h && e.2.1 == r then some e.2.2 else none).sum

def f (U : List Entry) (a b : Pt) (r : Nat) (x : Pt) : Nat :=
  ((D a b).map fun d => u U r (sub x d)).sum

def support (U : List Entry) (a b : Pt) : List Pt :=
  (U.flatMap fun e => (D a b).map (add e.1)).eraseDups

def rowPattern (v : List Nat) : Bool :=
  v.all (fun n => [0,1,5,6].contains n) &&
  [1,5,6].contains v.sum &&
  [1,2,5].contains ((v.filter (· > 0)).length)

def countCheck (U : List Entry) (a b : Pt) : Bool :=
  (support U a b).all fun x => rowPattern ((List.range 5).map fun r => f U a b r x)

-- The fixed alternating 12-cycle, with a-edge first from (1,0).
def cycle : List Pt := [(1,0),(2,0),(2,1),(3,1),(3,2),(2,2),(2,3),(1,3),(1,2),(0,2),(0,1),(1,1),(1,0)]
-- For each edge use its lower endpoint in its own coordinate and the other step.
def edges : List (Pt × Bool) := [((1,0),true),((2,0),false),((2,1),true),((3,1),false),((2,2),true),((2,2),false),((1,3),true),((1,2),false),((0,2),true),((0,1),false),((0,1),true),((1,0),false)]

def modelCheck (U : List Entry) (a b : Pt) (phi : Pt → Pt) : Bool :=
  countCheck U a b &&
  cross.all (fun x => (List.range 5).all fun r => f U a b r (phi x) == 1) &&
  edges.all (fun e =>
    let x := phi e.1
    let other := if e.2 then b else a
    ((List.range 5).filter (fun r => u U r x > 0 || u U r (sub x other) > 0)).length >= 3)

def template : List Entry := [(((-3), 1), 2, 1),
  (((-2), (-1)), 0, 1),
  (((-2), 1), 2, 4),
  (((-2), 3), 0, 1),
  (((-2), 3), 4, 5),
  (((-1), (-2)), 4, 1),
  (((-1), (-1)), 0, 4),
  (((-1), 1), 2, 1),
  (((-1), 1), 3, 1),
  ((0, (-1)), 0, 1),
  ((0, 0), 4, 1),
  ((0, 1), 0, 1),
  ((0, 1), 1, 1),
  ((0, 2), 4, 1),
  ((1, (-3)), 1, 1),
  ((1, (-2)), 1, 4),
  ((1, (-1)), 1, 1),
  ((1, 0), 2, 1),
  ((1, 0), 3, 1),
  ((1, 2), 2, 1),
  ((1, 2), 3, 1),
  ((1, 3), 0, 1),
  ((1, 3), 1, 1),
  ((1, 4), 1, 4),
  ((1, 5), 1, 1),
  ((2, (-1)), 0, 1),
  ((2, 0), 4, 1),
  ((2, 1), 0, 1),
  ((2, 1), 1, 1),
  ((2, 2), 4, 1),
  ((3, (-2)), 4, 1),
  ((3, (-1)), 4, 4),
  ((3, 1), 2, 1),
  ((3, 1), 3, 1),
  ((3, 3), 4, 4),
  ((3, 4), 4, 1),
  ((4, (-1)), 4, 1),
  ((4, 1), 2, 4),
  ((4, 3), 4, 1),
  ((5, 1), 2, 1)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem formal_completion : modelCheck template (1,0) (0,1) id = true := by decide

end TwoToggle84
#print axioms TwoToggle84.formal_completion
