import Std

/-! Finite certificate for the non-subfield scalar-plane rank-four local
    witness. Polynomial-basis bytes use x^8+x^4+x^3+x+1. -/
namespace ScalarPlane4Certificate22

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def xtime (a : Nat) : Nat := ((a <<< 1) &&& 255) ^^^ (if a &&& 128 != 0 then 27 else 0)

def gfMul (a b : Nat) : Nat :=
  ((List.range 8).foldl (fun (t : Nat × Nat) j =>
    (xtime t.1, t.2 ^^^ (if b &&& (1 <<< j) != 0 then t.1 else 0))) (a, 0)).2

def Rcols : List Nat := [0,131,43,43,101,138,101,239]
def appR (x : Nat) : Nat :=
  ((List.range 8).foldl (fun r j => r ^^^
    (if x &&& (1 <<< j) != 0 then Rcols[j]! else 0)) 0)

def bytes : List Nat := List.range 256
def nonzero : List Nat := (List.range 255).map (fun n => n+1)
def pow16 (x : Nat) : Nat := (List.range 4).foldl (fun a _ => gfMul a a) x

def E : List Nat := [0,1,2,3]
def v (i : Nat) : Nat :=
  (if i &&& 1 != 0 then 1 else 0) ^^^ (if i &&& 2 != 0 then 2 else 0) ^^^
  (if i &&& 4 != 0 then 140 else 0)
def f (i : Nat) : Nat :=
  (if i &&& 2 != 0 then 136 else 0) ^^^ (if i &&& 4 != 0 then 120 else 0)
def qCoeff (i : Nat) : Nat := if i &&& 4 != 0 then 1 else 0

def planeOK (i j : Nat) (slopes : List Nat) : Bool :=
  E.all fun e => E.all fun e' => slopes.all fun s =>
    (gfMul (v j) (f i ^^^ e ^^^ gfMul (qCoeff i) s)) ^^^
    (gfMul (v i) (f j ^^^ e' ^^^ gfMul (qCoeff j) s)) != 0

def planes : List (Nat × Nat) :=
  (List.range 7).flatMap fun i => (List.range 7).filterMap fun j =>
    if i+1 < j+1 && ((i+1) ^^^ (j+1)) > j+1 then some (i+1,j+1) else none

def slopeCounts (s : Nat) : Nat := (nonzero.filter fun x => appR x == gfMul s x).length

def actualSlopes : List Nat := [0,38,40,56,67,76,136,151,173,185,187,188,193,197,204,229,254]

-- The exhaustive direction support covers every nonzero input.
theorem slope_coverage : nonzero.all (fun x => actualSlopes.any (fun s => appR x == gfMul s x)) = true := by decide

theorem slope_weights : actualSlopes.length = 17 ∧
  actualSlopes.all (fun s => slopeCounts s == 15) = true := by decide

theorem rank_four : (bytes.filter fun x => appR x == 0).length = 16 := by decide

theorem non_subfield_prefix : pow16 (v 2) != v 2 ∧
  pow16 (v 4) != v 4 := by decide

theorem all_seven_planes : planes.length = 7 ∧
  planes.all (fun ij => planeOK ij.1 ij.2 actualSlopes) = true := by decide

theorem commutes_subfield : bytes.all (fun x => appR (gfMul 12 x) == gfMul 12 (appR x)) = true := by decide

#print axioms slope_coverage
#print axioms slope_weights
#print axioms rank_four
#print axioms non_subfield_prefix
#print axioms all_seven_planes
#print axioms commutes_subfield
end ScalarPlane4Certificate22
