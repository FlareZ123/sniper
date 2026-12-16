import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SquarePlus29
abbrev Cell := Nat
abbrev Marks := List Cell
def cells : List Cell := List.range 49

def square (i j d : Nat) : List Cell :=
  [7*i+j,7*i+j+d,7*(i+d)+j,7*(i+d)+j+d]

def squares : List (List Cell) :=
  (List.range 6).flatMap fun k =>
    let d := k+1
    (List.range (7-d)).flatMap fun i =>
      (List.range (7-d)).map fun j => square i j d

def free (x o : Marks) (z : Cell) : Bool :=
  !(x.contains z || o.contains z)

def threats (x o : Marks) : List Cell :=
  (squares.filterMap fun s =>
    if s.any (fun z => o.contains z) then none
    else match s.filter (fun z => !x.contains z) with
      | [z] => some z
      | _ => none).eraseDups

def hasWon (x : Marks) : Bool :=
  squares.any fun s => s.all (fun z => x.contains z)

def tempoCandidates (x o : Marks) : List Cell :=
  (squares.flatMap fun s =>
    if s.any (fun z => o.contains z) then []
    else match s.filter (fun z => !x.contains z) with
      | [a,b] => [a,b]
      | _ => []).eraseDups

def force (x o : Marks) (z : Cell) : List Cell :=
  if !free x o z || hasWon o || !(threats o (z::x)).isEmpty then []
  else threats (z::x) o

structure Plus where
  center : Cell
  arms : List Cell

def pluses : List Plus :=
  (List.range 3).flatMap fun k =>
    let d := k+1
    (List.range (7-2*d)).flatMap fun i =>
      (List.range (7-2*d)).map fun j =>
        let a := i+d
        let b := j+d
        { center := 7*a+b,
          arms := [7*(a-d)+b,7*(a+d)+b,7*a+(b-d),7*a+(b+d)] }

-- r is remaining X turns. One final X turn must be reserved to win.
-- For each suffix, examine all possible orders of its missing arms.
def suffix : Nat → Marks → Marks → List Cell → Bool
  | 0, _, _, _ => false
  | r+1, x, o, missing =>
    if r = 0 then false
    else missing.any fun z =>
      match force x o z with
      | [] => false
      | [b] => suffix r (z::x) (b::o) (missing.filter (· != z))
      | _ => true

-- d is the maximum remaining count of preparatory singleton tempos.
-- At the root and after forced blocks no X completion is present.
def line : Nat → Nat → Marks → Marks → Bool
  | 0, _, _, _ => false
  | r+1, d, x, o =>
    if r = 0 || hasWon o then false
    else
      let tail := (threats o x).isEmpty &&
        pluses.any (fun p =>
          x.contains p.center && !(p.arms.any (fun z => o.contains z)) &&
          suffix (r+1) x o (p.arms.filter (fun z => !x.contains z)))
      tail || match d with
      | 0 => false
      | d'+1 =>
        (tempoCandidates x o).any fun z =>
          match force x o z with
          | [b] => line r d' (z::x) (b::o)
          | _ => false

-- D4 representatives in one triangular eighth of B7.
def reps : List Cell := [0,1,2,3,8,9,10,16,17,24]

-- Check a single explicit defender row. For each legal second X move
-- there is a specified legal O2 refuting every plus line at horizon 15.
def checkRow (a o : Cell) (responses : List Cell) : Bool :=
  decide (a < 49 ∧ o < 49 ∧ a ≠ o ∧ responses.length = 49) &&
  cells.all fun b =>
    if b == a || b == o then true
    else
      let q := responses.getD b 49
      decide (q < 49 ∧ q ≠ a ∧ q ≠ b ∧ q ≠ o) &&
      !line 6 4 [a,b] [o,q]

def certificate : List (Cell × Cell × List Cell) :=
  [
    (0, 1, [0,0,3,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2]),
    (1, 0, [0,0,3,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2]),
    (2, 0, [0,3,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
    (3, 0, [0,2,1,0,1,1,1,1,1,2,4,4,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
    (8, 0, [0,2,1,1,1,1,1,1,0,1,1,1,1,1,7,7,9,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
    (9, 1, [2,0,0,2,0,0,0,0,0,0,2,0,0,0,0,0,23,10,0,0,0,0,0,7,0,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]),
    (10, 2, [1,0,0,1,3,0,0,0,0,0,0,3,0,0,0,0,1,24,11,0,0,0,1,0,8,0,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]),
    (16, 9, [1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,1,0,3,2,0,0,0,15,31,17,0,0,0,14,0,14,0,18,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]),
    (17, 15, [1,0,0,0,0,0,0,0,0,10,9,10,0,0,0,0,25,0,11,0,0,0,0,8,23,18,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]),
    (24, 16, [1,0,0,0,0,0,0,0,0,0,8,0,0,0,0,0,0,18,9,0,0,0,8,10,0,17,8,0,0,0,15,23,25,0,0,0,0,0,8,0,0,0,0,0,0,0,0,0,0])
  ]

def obstruction : Bool :=
  certificate.map (fun v => v.1) == reps &&
  certificate.all (fun v => checkRow v.1 v.2.1 v.2.2)

theorem literalPlus15Obstruction : obstruction = true := by native_decide
#print axioms literalPlus15Obstruction
end SquarePlus29
