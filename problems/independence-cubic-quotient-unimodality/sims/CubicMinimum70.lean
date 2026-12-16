import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CubicMinimum70

-- Elementary symmetric polynomials; balanced complete r-partite counts.
def coeff : List Nat → Nat → Nat
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, k+1 => coeff xs (k+1) + x * coeff xs k

def turan (r n s : Nat) : Nat :=
  coeff ((List.range r).map (fun i => (n+i)/r)) s

-- Colored colex shadow cardinality, restricted to the small range used here.
-- The graph-to-shadow inequality is the external colored KK theorem.
def shadow : Nat → Nat → Nat → Nat
  | 0, q, s => if q=0 then 0 else if s=0 then 1 else 0
  | r+1, q, 0 => if q=0 then 0 else 1
  | r+1, q, s+1 =>
    if q=0 then 0 else
      let n := (List.range 19).foldl (fun acc n =>
        if turan (r+1) n (r+1) ≤ q then n else acc) 0
      let rem := q - turan (r+1) n (r+1)
      turan (r+1) n (s+1) + shadow r rem s

def upperTable : List Nat :=
  [192,192,192,193,194,196,200,204,210,219,228,240,256,256,256,
   257,258,260,264,268,274,283,292,304,320]

def f (e : Nat) : Nat := upperTable[e-84]!

def vertexBound (e d : Nat) : Nat := f (e-d) + turan 3 d 3

theorem shadow256 : shadow 4 256 2 = 96 ∧ shadow 4 256 3 = 256 := by decide
theorem shadow289 : shadow 4 289 2 = 106 ∧ shadow 4 289 3 = 288 := by decide
-- Chunk the exhaustive checks to keep pure kernel normalization small.
def strict3 (a len : Nat) : Bool :=
  (List.range len).all fun j => decide (a+j < shadow 4 (a+j) 3)
def weak3 (a len : Nat) : Bool :=
  (List.range len).all fun j => decide (a+j ≤ shadow 4 (a+j) 3)

theorem strict_1_64 : strict3 1 64 = true := by decide
theorem strict_65_128 : strict3 65 64 = true := by decide
theorem strict_129_192 : strict3 129 64 = true := by decide
theorem strict_193_255 : strict3 193 63 = true := by decide
theorem weak_256_288 : weak3 256 33 = true := by decide

theorem edgeTable : (List.range 25).all (fun j =>
    decide (shadow 4 (f (84+j)) 2 ≤ 84+j ∧ 84+j < shadow 4 (f (84+j)+1) 2)) = true := by decide

theorem vertexTables : ([96,97,98,106,107,108].map fun e =>
    (List.range 12).map fun j => vertexBound e (j+1)) =
  [[240,228,220,212,208,208,208,212,220,228,240,256],
   [256,240,229,221,214,212,212,214,221,229,240,256],
   [256,256,241,230,223,218,216,218,223,230,241,256],
   [283,274,269,266,264,266,269,274,283,292,288,292],
   [292,283,275,270,268,268,270,275,283,292,304,304],
   [304,292,284,276,272,272,272,276,284,292,304,320]] := by decide

-- Enumerate sorted positive partitions of 17 into four parts.
def partSizes : List (List Nat) := (List.range 18).flatMap fun a =>
  (List.range 18).flatMap fun b => (List.range 18).flatMap fun c =>
    let d := 17-a-b-c
    if 0<a ∧ a≤b ∧ b≤c ∧ c≤d ∧ a+b+c+d=17 then [[a,b,c,d]] else []

theorem densePartitions : partSizes.filter (fun p => decide (106 ≤ coeff p 2)) =
  [[3,4,4,6],[3,4,5,5],[4,4,4,5]] := by decide

theorem denseCounts : ([[3,4,4,6],[3,4,5,5],[4,4,4,5]].map fun p =>
    [coeff p 2, coeff p 3, coeff p 4]) =
    [[106,288,288],[107,295,300],[108,304,320]] := by decide

-- Original counterexample and sharp negative witness arithmetic.
def polyEval (p : List Int) (x : Int) : Int := p.foldr (fun a b => a+x*b) 0
def mulLinear (p : List Int) : List Int := (p++[0]).zipWith (·+·) (0::p)

theorem factor97 : mulLinear [1,96,0,256] = [1,97,96,256,256] ∧
  polyEval [1,96,0,256] (-1) ≠ 0 := by decide

theorem factor110 : mulLinear [1,109,-3,292] = [1,110,106,289,292] ∧
  polyEval [1,109,-3,292] (-1) ≠ 0 := by decide

-- Logical root coefficient bridge, without assuming graph-specific bounds.
theorem rootBridge (n e t q b : Int) (hroot : 1-n+e-t+q=0)
    (hb : b=e-n+1) : b=t-q ∧ n=e+1+(q-t) := by omega

#print axioms shadow256
#print axioms strict_1_64
#print axioms strict_65_128
#print axioms strict_129_192
#print axioms strict_193_255
#print axioms weak_256_288
#print axioms edgeTable
#print axioms vertexTables
#print axioms densePartitions
#print axioms denseCounts
#print axioms factor97
#print axioms factor110
#print axioms rootBridge
end CubicMinimum70
