import Std

/-! Independent finite checks for the purely forcing square game.
    Integer-grid check uses no bounding box; only actual square complements.
    B5 check deliberately ignores all O winning moves (a relaxation for X).
-/
namespace SquareForceAgent66
abbrev Point := Int × Int
abbrev Stones := List Point

def complements (a b : Point) : List (Point × Point) :=
  let (x,y) := a
  let (u,v) := b
  let dx := u-x
  let dy := v-y
  if dx == 0 then
    if dy == 0 then [] else [((x+dy,y),(u+dy,v)),((x-dy,y),(u-dy,v))]
  else if dy == 0 then [((x,y+dx),(u,v+dx)),((x,y-dx),(u,v-dx))]
  else if dx == dy || dx == -dy then [((x,v),(u,y))]
  else []

def pairs {α : Type} : List α → List (α × α)
  | [] => []
  | a::as => (as.map fun b => (a,b)) ++ pairs as

def options (x : Stones) : List (Point × Point) :=
  (pairs x).flatMap fun (a,b) => complements a b

def free (x o : Stones) (p : Point) : Bool := !x.contains p && !o.contains p

def threats (x o : Stones) : Stones :=
  ((options x).flatMap fun (a,b) =>
    if x.contains a && free x o b then [b]
    else if x.contains b && free x o a then [a]
    else []).eraseDups

def forcingMoves (x o : Stones) : Stones :=
  ((options x).flatMap fun (a,b) =>
    if free x o a && free x o b then [a,b] else []).eraseDups

-- A relaxed X win within r remaining turns, ignoring O's winning moves.
-- At a single X threat we choose the blocking reply, and at a fork X wins
-- on its next move. Infinite-grid coordinates are generated exactly.
def force : Nat → Stones → Stones → Bool
  | 0, _, _ => false
  | r+1, x, o =>
    if !(threats x o).isEmpty then true
    else if r == 0 then false
    else (forcingMoves x o).any fun z =>
      match threats (z::x) o with
      | [] => false
      | [a] => force r (z::x) (a::o)
      | _::_::_ => true

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
/-- Five remaining X turns never suffice after a single blocking corner. -/
theorem lattice_lower : force 5 [(0,0),(1,0)] [(0,1)] = false := by decide

/-- Six remaining turns are enough on the relaxed integer grid. -/
theorem lattice_upper : force 6 [(0,0),(1,0)] [(0,1)] = true := by decide

-- Direct bounded-board enumeration. All 30 squares of B5 are generated
-- independently of the integer-grid complement function.
def squares (n : Nat) : List Nat :=
  (List.range n).flatMap fun i => (List.range n).flatMap fun j =>
    ((List.range (n-1)).filter fun k => i+k+1<n && j+k+1<n).map fun k =>
      let d := k+1
      2^(i*n+j) + 2^((i+d)*n+j) + 2^(i*n+j+d) + 2^((i+d)*n+j+d)

def cells (n : Nat) : List Nat := (List.range (n*n)).map (fun i => 2^i)
def legal (n x o : Nat) : List Nat := (cells n).filter fun c => (x ||| o) &&& c == 0
def cset (ss : List Nat) (x o : Nat) : List Nat :=
  ((ss.filter fun s => s &&& o == 0).filterMap fun s =>
    let t := s ^^^ (s &&& x)
    if t != 0 && t &&& (t-1) == 0 then some t else none).eraseDups

def f5 (ss : List Nat) : Nat → Nat → Nat → Bool
  | 0,_,_ => false
  | r+1,x,o =>
    if !(cset ss x o).isEmpty then true
    else if r == 0 then false
    else (legal 5 x o).any fun z =>
      match cset ss (x ||| z) o with
      | [] => false
      | [a] => f5 ss r (x ||| z) (o ||| a)
      | _::_::_ => true

-- If the first two X moves are arbitrary but the remaining ones are pure
-- threats or completion, this Bool tests a fixed opening against all replies.
def opening5 (a : Nat) : Bool :=
  let ss := squares 5
  let x := 2^a
  (legal 5 x 0).all fun b => (legal 5 x b).any fun c =>
    (legal 5 (x ||| c) b).all fun d => f5 ss 11 (x ||| c) (b ||| d)

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
/-- No opening on B5 admits a pure forcing win, even in the relaxed model. -/
theorem B5_lower : ((List.range 25).any opening5) = false := by native_decide

#print axioms lattice_lower
#print axioms lattice_upper
#print axioms B5_lower
end SquareForceAgent66
