import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Fraction-free elimination (all intermediate leading pivots in these
-- closed examples are nonzero). The usual Bareiss determinant identity is
-- used outside Lean; here we kernel-check the integer calculations.
def bareissFuel : Nat → Int → List (List Int) → Int
  | 0, _, _ => 1
  | _+1, _, [] => 1
  | _+1, _, [row] => row.head!
  | n+1, den, row :: r :: rest =>
    let p := row.head!
    if p == 0 then 0 else
    bareissFuel n p ((r :: rest).map fun s =>
      List.zipWith (fun x y => (p*x-s.head!*y)/den) s.tail row.tail)

def laplace (rows : List (List Int)) : Int := bareissFuel rows.length 1 rows

def adj (edges : List (Nat × Nat)) (i j : Nat) : Int :=
  if edges.contains (i,j) || edges.contains (j,i) then 1 else 0

def shifted (edges : List (Nat × Nat)) (n : Nat) (a b : Int) : List (List Int) :=
  (List.range n).map fun i => (List.range n).map fun j =>
    (if i == j then a else 0) + b * adj edges i j

def spindle : List (Nat × Nat) := [(0,3),(0,4),(1,3),(1,4),(3,4),(0,5),(0,6),(2,5),(2,6),(5,6),(1,2)]

def fibers : List Nat := [0,1,2,3,3,4,4,5,6]

def blowEdges : List (Nat × Nat) := (List.range 9).flatMap fun i =>
  (List.range 9).filterMap fun j =>
    if i < j && adj spindle fibers[i]! fibers[j]! == 1 then some (i,j) else none

-- These are closed integer identities; the proof uses the kernel's decide,
-- not a native_decide oracle.  Sylvester's criterion is applied in the paper.
theorem spindle_upper : (List.range 7).map (fun i => laplace (shifted spindle (i+1) 16 (-5))) =
  [16,256,3696,46961,342426,3663891,2873556] := by decide

theorem spindle_lower : laplace (shifted spindle 7 9 5) = -8256 := by decide

theorem blowup_lower : laplace (shifted blowEdges 9 21 (-5)) = -14222816244 := by decide

theorem blowup_upper : (List.range 9).map (fun i => laplace (shifted blowEdges (i+1) 7 3)) =
  [7,49,280,1159,2506,10297,21364,67963,201880] := by decide

#print axioms spindle_upper
#print axioms spindle_lower
#print axioms blowup_upper
#print axioms blowup_lower
