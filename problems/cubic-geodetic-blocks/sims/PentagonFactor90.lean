import Std

/- Finite local certificate for the pentagon-factor theorem.
   No graph order or diameter bound.  The global graph proof is separate. -/
namespace PentagonFactor90

def ports : List Nat := [0,1,2,3,4]
def cdist (i j : Nat) : Nat := min ((i+5-j)%5) ((j+5-i)%5)
def typ (s : Nat) : Nat := s / 5 -- G,C,D,A (0..15)
def idx (s : Nat) : Nat := s % 5

def weights (s : Nat) (i : Nat) : Nat :=
  let t := typ s; let k := idx s
  if t == 0 then (if i == k then 0 else 9)
  else if t == 1 then (if i == k || i == (k+1)%5 then 0 else if i == (k+3)%5 then 1 else 9)
  else if t == 2 then (if i == k then 0 else if cdist i k == 2 then 1 else 9)
  else 0

def win (s j : Nat) : Nat := (ports.foldl (fun b i => if weights s i + cdist i j < weights s b + cdist b j then i else b) 0)
def prof (s j : Nat) : Nat := weights s (win s j) + cdist (win s j) j
abbrev Row := Nat × Int -- profile index, normalized height

def states : List Nat := List.range 16
def rows : List Row := states.flatMap fun s => [0,1,2].map fun h => (s,h)
def shifts : List Int := [-1,0,1]

def diff (a b : Row) (j : Nat) : Int := b.2 + (prof b.1 j : Int) - a.2 - (prof a.1 j : Int)
def moveOK (a b : Row) : Bool :=
  ports.all fun j => let d := diff a b j
    (decide ((-1 : Int) <= d)) && (decide (d <= 1)) && (d == 0 || win a.1 j == win b.1 j)
def down (a b : Row) (j : Nat) : Bool := diff a b j == -1

def possibleExternal (a b c : Row) : List Row :=
  if !moveOK b a || !moveOK b c || !(ports.all fun j => !(down b a j && down b c j)) then []
  else (states.flatMap fun s => shifts.map fun d => (s,b.2+d)).filter fun e =>
    moveOK b e && ports.all fun j => down b e j == !(down b a j || down b c j)
def localOK (a b c : Row) : Bool := !(possibleExternal a b c).isEmpty

def cyclicOK (r : List Row) : Bool :=
  ports.all fun j => localOK (r[(j+4)%5]!) (r[j]!) (r[(j+1)%5]!)
def val (r : List Row) (i j : Nat) : Int := r[i]!.2 + prof r[i]!.1 j
def column (r : List Row) (j : Nat) : List Row :=
  let m := ports.foldl (fun x i => min x (val r i j)) (val r 0 j)
  states.filterMap fun s => if ports.all (fun i => val r i j == m + prof s i) then some (s,m) else none

def colsOK (r : List Row) : Bool :=
  let cs := ports.map (column r)
  cs.all (fun x => x.length == 1) && cyclicOK (cs.map fun x => x.head!)

-- Grow rows with adjacency and middle-vertex down-partition pruning.
def extend (r : List Row) : List (List Row) :=
  rows.filterMap fun b =>
    if moveOK r.getLast! b && (r.length < 2 || localOK (r[r.length-2]!) r.getLast! b)
    then some (r ++ [b]) else none

def candidates : List (List Row) :=
  let seeds := (states.filter fun s => prof s 0 == 0).map fun s => [(s, (0:Int))]
  let grown := (List.range 4).foldl (fun rs _ => rs.flatMap extend) seeds
  grown.filter fun r => cyclicOK r && colsOK r

def additive (r : List Row) : Bool := ports.all fun i => r[i]!.1 == r[0]!.1

def mixed (r : List Row) : Bool :=
  let t := idx r[0]!.1
  let center := r[0]!.1
  typ center == 0 && r[0]!.2 == 0 &&
  r[1]! == (center,1) && r[4]! == (center,1) &&
  r[2]! == (10+t,2) && r[3]! == (10+t,2) &&
  possibleExternal (r[1]!) (r[2]!) (r[3]!) == [(5+(t+2)%5,2)] &&
  possibleExternal (r[2]!) (r[3]!) (r[4]!) == [(5+(t+2)%5,2)]

def dperm (r : List Row) : Bool :=
  ports.all fun i => typ r[i]!.1 == 2 && r[i]!.2 == 0 && cdist (idx r[i]!.1) (idx r[(i+1)%5]!.1) == 2 &&
    possibleExternal (r[(i+4)%5]!) (r[i]!) (r[(i+1)%5]!) == [(idx r[i]!.1,-1)]

-- All matrices with a global minimum at (0,0); rotations suffice.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem matrix_classification : candidates.all (fun r => additive r || mixed r || dperm r) = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem matrix_count : candidates.length = 28 := by native_decide

-- A full down-mask can descend only to the same state and height-1.
set_option maxRecDepth 100000 in
theorem full_descent : states.all (fun s => states.all fun t => shifts.all fun h =>
  (!(moveOK (s,0) (t,h) && ports.all (down (s,0) (t,h)))) || (s == t && h == -1)) = true := by decide

-- After C and A are absent, all moves out of a D-state belong to the list.
def gd : List Nat := [0,1,2,3,4,10,11,12,13,14]
def mask (a b : Row) : Nat := ports.foldl (fun z i => if down a b i then z+2^i else z) 0

def partition (a b c : Nat) : Bool := (a &&& b == 0) && (b &&& c == 0) && (c &&& a == 0) && (a ||| b ||| c == 31)
def dMoves : List Row := (gd.flatMap fun s => shifts.map fun h => (s,h)).filter (moveOK (10,0))
def triples : List (Row × Row × Row) := dMoves.flatMap fun a => dMoves.flatMap fun b => dMoves.map fun c => (a,b,c)

def dTripleOK (x : Row × Row × Row) : Bool :=
  let (a,b,c) := x
  let r := [a,b,c]
  if partition (mask (10,0) a) (mask (10,0) b) (mask (10,0) c) then
    r.contains (10,-1) || (r.contains (0,-1) && r.contains (12,0) && r.contains (13,0))
  else true

theorem d_neighborhood : triples.all dTripleOK = true := by decide

theorem g_sector : gd.all (fun t => shifts.all fun h => !(moveOK (0,0) (t,h)) || idx t == 0) = true := by decide

theorem d_same_height_labels : gd.all (fun t => shifts.all fun h => !(moveOK (10,0) (t,h)) || idx t == 0 || (typ t == 2 && h == 0 && cdist (idx t) 0 == 2)) = true := by decide

end PentagonFactor90
