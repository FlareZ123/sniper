import Std

namespace PairIntersection3

-- Laplace expansion, with zero summands skipped. The fuel equals the square
-- matrix size, so this is the usual recursive determinant definition.
def detAux : Nat → List (List Int) → Int
  | 0, _ => 1
  | _ + 1, [] => 0
  | n + 1, row :: rows =>
    row.zipIdx.foldl (fun acc (a, j) =>
      if a = 0 then acc else
      acc + (if j % 2 = 0 then a else -a) *
        detAux n (rows.map (fun r => r.eraseIdx j))) 0

def det (M : List (List Int)) : Int := detAux M.length M

def extras : List Nat := [19, 17, 25, 27, 7, 15, 14, 20, 29, 22]
def pairs : List Nat := [3, 5, 9, 17, 6, 10, 18, 12, 20, 24]

def pop5 (x : Nat) : Nat :=
  (List.range 5).foldl (fun n i => n + (x / 2 ^ i) % 2) 0

def pairMatrix : List (List Int) :=
  pairs.map (fun p => extras.map (fun a => if (a &&& p) = p then 1 else 0))

def residualMatrix (P : List Nat) : List (List Int) :=
  P.map (fun p => extras.map (fun a => Int.ofNat (pop5 (a &&& p) / 2)))

-- The fixed fundamental rows leave a unique square pair-intersection
-- block of determinant -3. Replacing the first pair by 7 (a triple)
-- gives determinant -1 and a genuine lattice basis for this example.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pairDet : det pairMatrix = -3 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tripleDet : det (residualMatrix (7 :: pairs.drop 1)) = -1 := by decide

def bitInt (x : Bool) : Int := if x then 1 else 0

theorem overlapIdentity (x y : Bool) :
    bitInt x + bitInt y - bitInt (xor x y) = 2 * bitInt x * bitInt y := by
  cases x <;> cases y <;> decide

#print axioms pairDet
#print axioms tripleDet
#print axioms overlapIdentity
end PairIntersection3
