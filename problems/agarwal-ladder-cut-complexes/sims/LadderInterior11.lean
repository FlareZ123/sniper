import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace LadderInterior11

def vertices : List Nat := List.range 8

def bit (x : Nat) : Nat := 1 <<< x

def members (s : Nat) : List Nat := vertices.filter (fun x => s.testBit x)

def edge (L R x y : Nat) : Bool :=
  ((x < 6 && y < 6) && ((x / 2 == y / 2 && x != y) ||
    (x % 2 == y % 2 && (x / 2 + 1 == y / 2 || y / 2 + 1 == x / 2)))) ||
  (x == 6 && y < 2 && L.testBit y) || (y == 6 && x < 2 && L.testBit x) ||
  (x == 7 && (y == 4 || y == 5) && R.testBit (y-4)) ||
  (y == 7 && (x == 4 || x == 5) && R.testBit (x-4))

def neighborMask (L R x : Nat) : Nat := vertices.foldl (fun a y => if edge L R x y then a ||| bit y else a) 0

def step (L R s reach : Nat) : Nat :=
  (vertices.foldl (fun a x => if reach.testBit x then a ||| neighborMask L R x else a) reach) &&& s

def connected (L R s : Nat) : Bool :=
  match members s with
  | [] => true
  | x :: _ => (List.range 7).foldl (fun a _ => step L R s a) (bit x) == s

def fixed (L R : Nat) : Nat := bit 2 ||| (if L == 0 then 0 else bit 6) ||| (if R == 0 then 0 else bit 7)

def perm (L R : Nat) (mate : Bool) : List Nat :=
  let p := if R != 0 || (L == 2 && !mate) then [0,1,3,4,5]
    else if L == 1 && mate then [0,1,5,3,4] else [0,1,3,5,4]
  p.filter (fun x => mate || x != 3)

def unmask (p : List Nat) (m : Nat) : Nat :=
  ((List.range p.length).zip p).foldl (fun a (i,x) => if m.testBit i then a ||| bit x else a) 0

def family (L R : Nat) (mate : Bool) (d ex : Nat) : List Nat :=
  let W := if mate then 59 else 51
  (List.range 64).filter (fun s => s &&& W == s && (members s).length == d && s != ex && !connected L R (s ||| fixed L R))

def order (L R : Nat) (mate : Bool) (d ex : Nat) : List Nat :=
  let p := perm L R mate
  let F := family L R mate d ex
  ((List.range (2^p.length)).map (unmask p)).filter F.contains

def goodMask (seen b : Nat) : Nat :=
  vertices.foldl (fun a x => if !b.testBit x && (members b).any (fun y => seen.testBit ((b ^^^ bit y) ||| bit x)) then a ||| bit x else a) 0

def checkAux (seen : Nat) (prev : List Nat) : List Nat → Bool
  | [] => true
  | b::bs => !seen.testBit b && prev.all (fun a => (a &&& goodMask seen b) != 0) && checkAux (seen ||| bit b) (b::prev) bs

def check (L R : Nat) (mate : Bool) (d ex : Nat) : Bool :=
  let F := family L R mate d ex
  let O := order L R mate d ex
  O.length == F.length && O.all F.contains && checkAux 0 [] O

def states (L : Nat) : Bool := (List.range 4).all (fun R => [false,true].all (fun m => (List.range 6).all (fun d => check L R m d 64)))

theorem left0 : states 0 = true := by decide
theorem left1 : states 1 = true := by decide
theorem left2 : states 2 = true := by decide
theorem left3 : states 3 = true := by decide
theorem excludedRight : check 0 3 false 3 50 = true := by decide
theorem excludedLeft : check 3 0 false 3 35 = true := by decide

#print axioms left0
#print axioms left1
#print axioms left2
#print axioms left3
#print axioms excludedRight
#print axioms excludedLeft
end LadderInterior11
