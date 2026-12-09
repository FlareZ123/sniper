import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev Z3 := Fin 3

def z0 : Z3 := 0
def z1 : Z3 := 1
def z2 : Z3 := 2

def nonzero : List Z3 := [z1, z2]

structure Edges where
  ay : Z3
  az : Z3
  bx : Z3
  bY : Z3
  bZ : Z3
  cx : Z3
  cY : Z3
  cZ : Z3
  deriving DecidableEq, Repr

def sumA (e : Edges) (a : Z3) : Z3 := a + e.ay + e.az
def sumX (e : Edges) (c : Z3) : Z3 := c + e.bx + e.cx
def sumB (e : Edges) : Z3 := e.bx + e.bY + e.bZ
def sumC (e : Edges) : Z3 := e.cx + e.cY + e.cZ
def sumY (e : Edges) : Z3 := e.ay + e.bY + e.cY
def sumZ (e : Edges) : Z3 := e.az + e.bZ + e.cZ

def eqb (x y : Z3) : Bool := if x = y then true else false
def neq (x y : Z3) : Bool := !(eqb x y)

/-- K_{3,3}-e edge-sum constraints for port states (a,b),(c,d),
    where a,c are the external half-edge labels and b,d are the
    sums of the two internal edges at the degree-two ports. -/
def good (e : Edges) (a b c d : Z3) : Bool :=
  neq e.ay z0 && neq e.az z0 && neq e.bx z0 && neq e.bY z0 &&
  neq e.bZ z0 && neq e.cx z0 && neq e.cY z0 && neq e.cZ z0 &&
  eqb (e.ay + e.az) b && eqb (e.bx + e.cx) d &&
  neq (sumA e a) (sumY e) && neq (sumA e a) (sumZ e) &&
  neq (sumB e) (sumX e c) && neq (sumB e) (sumY e) &&
  neq (sumB e) (sumZ e) && neq (sumC e) (sumX e c) &&
  neq (sumC e) (sumY e) && neq (sumC e) (sumZ e)

/-- Cartesian enumeration of all 2^8 nonzero internal edge assignments. -/
def allEdges : List Edges :=
  nonzero.flatMap fun ay =>
  nonzero.flatMap fun az =>
  nonzero.flatMap fun bx =>
  nonzero.flatMap fun bY =>
  nonzero.flatMap fun bZ =>
  nonzero.flatMap fun cx =>
  nonzero.flatMap fun cY =>
  nonzero.flatMap fun cZ =>
    [{ ay := ay, az := az, bx := bx, bY := bY, bZ := bZ,
       cx := cx, cY := cY, cZ := cZ }]

/-- Exact number of valid internal labelings for the prescribed port states. -/
def transfer (a b c d : Z3) : Nat :=
  (allEdges.filter (fun e => good e a b c d)).length

theorem transfer_zero : transfer z1 z0 z1 z1 = 0 := by decide
theorem transfer_two : transfer z1 z0 z1 z2 = 2 := by decide
theorem allEdges_length : allEdges.length = 256 := by decide
theorem allEdges_nodup : allEdges.Nodup := by decide

def witness : Edges :=
  { ay := z1, az := z2, bx := z1, bY := z1, bZ := z2,
    cx := z1, cY := z1, cZ := z2 }

theorem witness_good : good witness z1 z0 z1 z2 = true := by decide

abbrev State := Z3 × Z3

def states : List State :=
  [(z1, z0), (z1, z1), (z1, z2),
   (z2, z0), (z2, z1), (z2, z2)]

/-- Ordinary edge tensor in corrected coordinates (a,U): [a=c][U!=V]. -/
def edgeEntry (s t : State) : Nat :=
  if s.1 = t.1 ∧ s.2 ≠ t.2 then 1 else 0

/-- Convert corrected state (a,U) to (a,U-a), the internal port sum. -/
def stateTransfer (s t : State) : Nat :=
  transfer s.1 (s.2 - s.1) t.1 (t.2 - t.1)

def edgeThenTransfer (s t : State) : Nat :=
  states.foldl (fun acc k => acc + edgeEntry s k * stateTransfer k t) 0

def transferThenEdge (s t : State) : Nat :=
  states.foldl (fun acc k => acc + stateTransfer s k * edgeEntry k t) 0

theorem states_length : states.length = 6 := by decide
theorem edge_then_transfer : edgeThenTransfer (z1, z0) (z1, z1) = 0 := by decide
theorem transfer_then_edge : transferThenEdge (z1, z0) (z1, z1) = 1 := by decide

def transferMatrix : List (List Nat) :=
  states.map (fun s => states.map (fun t => stateTransfer s t))

theorem transfer_matrix_exact : transferMatrix =
  [[0, 2, 1, 2, 2, 2],
   [2, 0, 0, 2, 0, 8],
   [1, 0, 0, 2, 2, 0],
   [2, 2, 2, 0, 1, 2],
   [2, 0, 2, 1, 0, 0],
   [2, 8, 0, 2, 0, 0]] := by decide

#print axioms transfer_zero
#print axioms transfer_two
#print axioms edge_then_transfer
#print axioms transfer_then_edge
#print axioms transfer_matrix_exact
