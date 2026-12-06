import Std

/- All local support 2,3,4 presentations for triangle-free A5 in deficit 8.
   Rows: edge and positive outside deficit tuple. Columns: all positive
   deficits summing to 8. Only unit integral elimination is used. -/
abbrev Edge := Nat × Nat
abbrev V := List Nat
abbrev Row := Edge × V
abbrev Mat := List (List Int)

def pairs (n : Nat) : List Edge := (List.range n).flatMap fun i =>
  ((List.range n).filter (i < ·)).map fun j => (i,j)
def graph (n m : Nat) : List Edge := (pairs n).zipIdx |>.filterMap fun (e,k) =>
  if m.testBit k then some e else none

def adj (g : List Edge) (i j : Nat) : Bool := g.contains (min i j,max i j)
def triFree (n : Nat) (g : List Edge) : Bool :=
  (List.range n).all fun i => (List.range n).all fun j => (List.range n).all fun k =>
    !(adj g i j && adj g j k && adj g k i)

def tuples : Nat → List V
  | 0 => [[]]
  | n+1 => [1,2,3,4].flatMap fun a => (tuples n).map (a :: ·)
def outside (n : Nat) (e : Edge) (a : V) : V :=
  ((List.range n).filter fun i => i != e.1 && i != e.2).map (fun i => a[i]!)
def rows (n : Nat) (g : List Edge) : List Row :=
  g.flatMap fun e => ((tuples (n-2)).filter fun a => a.sum ≤ 4).map fun a => (e,a)
def cols (n : Nat) : List V := (tuples n).filter fun a => a.sum == 8

def mat (n : Nat) (g : List Edge) : Mat :=
  (rows n g).map fun (e,b) => (cols n).map fun a =>
    if a[e.1]! + a[e.2]! ≥ 4 && outside n e a == b then 1 else 0

def unit (x : Int) : Bool := x == 1 || x == -1

def eliminate : Nat → Mat → Nat × Bool
  | 0, m => (0,m.all fun r => r.all (· == 0))
  | k+1, m =>
    match m.findIdx? (fun r => r.any unit) with
    | none => (0,m.all fun r => r.all (· == 0))
    | some i =>
      let r := m[i]!
      match r.findIdx? unit with
      | none => (0,false)
      | some j =>
        let u := r[j]!
        let m' := (m.eraseIdx i).map fun s =>
          ((s.zipWith (fun x y => x - s[j]! * u * y) r).eraseIdx j)
        let (p,b) := eliminate k m'
        (p+1,b)

def disjoint (e f : Edge) : Bool := e.1 != f.1 && e.1 != f.2 && e.2 != f.1 && e.2 != f.2

def matchings (g : List Edge) : Nat :=
  ((g.zipIdx).flatMap fun (e,i) => (g.drop (i+1)).filter (disjoint e)).length

def c4 (g : List Edge) : Nat :=
  let fs := [(0,1,2,3),(0,2,1,3),(0,1,3,2)]
  (fs.filter fun (a,b,c,d) => adj g a b && adj g b c && adj g c d && adj g d a).length

def expected (n : Nat) (g : List Edge) : Nat :=
  if n == 4 then matchings g + c4 g
  else if n == 3 then if g.length == 2 then 1 else 0
  else 0

def verify (n m : Nat) : Bool :=
  let g := graph n m
  if triFree n g then
    let r := rows n g
    let (p,b) := eliminate r.length (mat n g)
    b && p + expected n g == r.length
  else true

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem support_two : (List.range 2).all (verify 2) = true := by native_decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem support_three : (List.range 8).all (verify 3) = true := by native_decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem support_four : (List.range 64).all (verify 4) = true := by native_decide

#print axioms support_two
#print axioms support_three
#print axioms support_four
