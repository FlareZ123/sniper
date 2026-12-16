import Std

/-! Finite Hilbert numerator certificate for the three hook sectors.
The representation-theoretic and monic-pivot arguments are in the manuscript
and Python certificate; this checks the independent final counting identity. -/

namespace HookHilbert52

def join (a b : List Nat) : List Nat := List.zipWith max a b

def weight (a : List Nat) : Nat :=
  ((List.range a.length).zip a).foldl (fun s (i, v) => s + (i+1)*v) 0

def terms (v : Nat) (pivots : List (List Nat)) : List (List Nat × Int) :=
  pivots.foldl (fun terms g => terms ++ terms.map (fun (a, c) => (join a g, -c)))
    [(List.replicate v 0, 1)]

def coeff (ts : List (List Nat × Int)) (n : Nat) : Int :=
  ts.foldl (fun s (a, c) => if weight a == n then s+c else s) 0

def polyCoeff (factors : List Nat) (n : Nat) : Int := Id.run do
  let mut terms : List (Nat × Int) := [(0,1)]
  for i in factors do
    terms := terms ++ terms.map (fun (a,c) => (a+i,-c))
  return terms.foldl (fun s (a,c) => if a == n then s+c else s) 0

def rectangle : Nat → Nat → List Nat
  | 0, _ => [0]
  | r+1, s => (List.range (s+1)).flatMap (fun j => (rectangle r j).map (· + j))

def expected (v r s n : Nat) : Int :=
  let factors := (List.range v).map (· + 1)
  let a := polyCoeff (factors.filter (· > r)) n
  let b := polyCoeff (factors.filter (· > s)) n
  a+b-(rectangle r s).foldl (fun t w => if w ≤ n then t+polyCoeff factors (n-w) else t) 0

def check (v r s : Nat) (pivots : List (List Nat)) : Bool :=
  let ts := terms v pivots
  let bound := max (weight (pivots.foldl join (List.replicate v 0))) (v*(v+1)/2+r*s)
  (List.range (bound+1)).all (fun n => coeff ts n == expected v r s n)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem hook411 : check 5 2 3 [[0,0,1,1,0],[0,0,1,0,1],[0,0,0,2,0],[0,0,0,1,1],[0,2,0,0,1],[0,0,0,0,2]] = true := by decide

theorem hook511 : check 6 2 4 [[0,0,1,0,1,0],[0,0,1,0,0,1],[0,0,0,1,1,0],[0,0,0,1,0,1],[0,0,0,0,2,0],[0,0,0,0,1,1],[1,2,0,0,0,1],[0,0,0,0,0,2]] = true := by decide

theorem hook4111 : check 6 3 3 [[0,0,0,2,0,0],[0,0,0,1,1,0],[1,0,1,0,1,0],[0,0,0,1,0,1],[0,0,0,0,2,0],[1,0,1,0,0,1],[0,0,0,0,1,1],[0,1,1,0,0,1],[0,3,0,0,0,1],[0,0,0,0,0,2]] = true := by decide

end HookHilbert52
