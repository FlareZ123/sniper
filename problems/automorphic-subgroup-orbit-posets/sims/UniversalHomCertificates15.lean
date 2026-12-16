import Std

/-!
Finite arithmetic certificate checker over Z[t]/(t^L).
Theorems generated in UniversalHomCertificates15.lean check literal
elementary-operation traces and the integral socle-image lattices.
No assertion about finite groups is assumed in this arithmetic checker.
-/
namespace UniversalTrace15

abbrev Poly := List Int
abbrev Matrix := List (List Poly)
abbrev IntMatrix := List (List Int)

def getI (a : List Int) (i : Nat) : Int := a.getD i 0
def getP (a : List Poly) (i : Nat) : Poly := a.getD i []
def getR (a : Matrix) (i : Nat) : List Poly := a.getD i []
def getIR (a : IntMatrix) (i : Nat) : List Int := a.getD i []
def pAdd (a b : Poly) : Poly := List.zipWith (· + ·) a b
def pMul (L : Nat) (a b : Poly) : Poly :=
  (List.range L).map fun n =>
    ((List.range (n+1)).map fun i => getI a i * getI b (n-i)).sum
def monomial (L v : Nat) : Poly :=
  (List.range L).map fun i => if i == v then 1 else 0
def zeroPoly (L : Nat) : Poly := List.replicate L 0

def swap {α : Type} (a : List α) (i j : Nat) (d : α) : List α :=
  (a.set i (a.getD j d)).set j (a.getD i d)

inductive Op where
  | rswap (i j : Nat)
  | cswap (i j : Nat)
  | rscale (i : Nat) (c : Poly)
  | radd (i j : Nat) (c : Poly)
  | cadd (i j : Nat) (c : Poly)
  deriving Repr

structure State where
  matrix : Matrix
  track : IntMatrix
  deriving Repr

def operationOK (L nr nc : Nat) : Op → Bool
  | .rswap i j => i < nr && j < nr
  | .cswap i j => i < nc && j < nc
  | .rscale i c => i < nr && c.length == L &&
      (getI c 0 == 1 || getI c 0 == -1)
  | .radd i j c => i < nr && j < nr && i != j && c.length == L
  | .cadd i j c => i < nc && j < nc && i != j && c.length == L

def applyOp (L : Nat) (s : State) : Op → State
  | .rswap i j => {s with matrix := swap s.matrix i j []}
  | .cswap i j =>
      {matrix := s.matrix.map (fun row => swap row i j []),
       track := s.track.map (fun row => swap row i j 0)}
  | .rscale i c =>
      {s with matrix := s.matrix.set i ((getR s.matrix i).map (pMul L c))}
  | .radd i j c =>
      {s with matrix := s.matrix.set i (List.zipWith (fun x y => pAdd x (pMul L c y)) (getR s.matrix i) (getR s.matrix j))}
  | .cadd i j c =>
      {matrix := s.matrix.map (fun row =>
         row.set i (pAdd (getP row i) (pMul L c (getP row j)))),
       track := s.track.map (fun row =>
         row.set i (getI row i + getI c 0 * getI row j))}

def replay (L nr nc : Nat) : List Op → State → Option State
  | [], s => some s
  | o :: os, s =>
      if operationOK L nr nc o then replay L nr nc os (applyOp L s o)
      else none

def identity (n : Nat) : IntMatrix :=
  (List.range n).map fun i => (List.range n).map fun j => if i == j then 1 else 0

def matrixOK (L nc : Nat) (a : Matrix) : Bool :=
  a.all fun row => row.length == nc && row.all (fun c => c.length == L)

def diagonalOK (L nc : Nat) (vals : List Nat) (a : Matrix) : Bool :=
  vals.length ≤ a.length && vals.length ≤ nc && vals.all (fun v => v < L) &&
  ((List.range a.length).all fun i => (List.range nc).all fun j =>
    getP (getR a i) j ==
      (if i == j && i < vals.length then monomial L (vals.getD i L) else zeroPoly L))

structure Projection where
  imageRank : Nat
  operations : List Op
  deriving Repr

def rowOnly : Op → Bool
  | .rswap _ _ | .rscale _ _ | .radd _ _ _ => true
  | _ => false

def checkProjection (rows : IntMatrix) (nt : Nat) (c : Projection) : Bool :=
  let a := rows.map fun row => row.map fun z => [z]
  c.imageRank ≤ nt && c.imageRank ≤ rows.length && c.operations.all rowOnly &&
  match replay 1 rows.length nt c.operations {matrix := a, track := []} with
  | none => false
  | some out =>
    ((List.range rows.length).all fun i => (List.range nt).all fun j =>
      getP (getR out.matrix i) j == [if i == j && i < c.imageRank then 1 else 0])

structure Certificate where
  sourceExps : List Nat
  targetExps : List Nat
  exponent : Nat
  variables : Nat
  input : Matrix
  operations : List Op
  valuations : List Nat
  projections : List Projection
  deriving Repr

def check (c : Certificate) : Bool :=
  let ns := c.sourceExps.length
  let nt := c.targetExps.length
  matrixOK c.exponent c.variables c.input &&
  c.exponent > 0 && c.variables ≥ ns * nt && c.projections.length == ns &&
  match replay c.exponent c.input.length c.variables c.operations
      {matrix := c.input, track := identity c.variables} with
  | none => false
  | some out =>
    diagonalOK c.exponent c.variables c.valuations out.matrix &&
    ((List.range ns).all fun j =>
      let images := (List.range (c.variables-c.valuations.length)).map fun off =>
        (List.range nt).map fun i =>
          if c.targetExps.getD i 0 ≥ c.sourceExps.getD j 0 then
            getI (getIR out.track (i*ns+j)) (c.valuations.length+off)
          else 0
      checkProjection images nt (c.projections.getD j {imageRank := 0, operations := []}))

end UniversalTrace15

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace UniversalHomCertificates15
open UniversalTrace15
def cert_000 : Certificate := {
 sourceExps := [1], targetExps := [1],
 exponent := 1, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_000 : check cert_000 = true := by decide +kernel
def cert_001 : Certificate := {
 sourceExps := [1], targetExps := [2],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_001 : check cert_001 = true := by decide +kernel
def cert_002 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_002 : check cert_002 = true := by decide +kernel
def cert_003 : Certificate := {
 sourceExps := [1], targetExps := [1],
 exponent := 1, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_003 : check cert_003 = true := by decide +kernel
def cert_004 : Certificate := {
 sourceExps := [1], targetExps := [2],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_004 : check cert_004 = true := by decide +kernel
def cert_005 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_005 : check cert_005 = true := by decide +kernel
def cert_006 : Certificate := {
 sourceExps := [1], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_006 : check cert_006 = true := by decide +kernel
def cert_007 : Certificate := {
 sourceExps := [1], targetExps := [2],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_007 : check cert_007 = true := by decide +kernel
def cert_008 : Certificate := {
 sourceExps := [1], targetExps := [3,1],
 exponent := 3, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_008 : check cert_008 = true := by decide +kernel
def cert_009 : Certificate := {
 sourceExps := [1], targetExps := [4,1],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_009 : check cert_009 = true := by decide +kernel
def cert_010 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_010 : check cert_010 = true := by decide +kernel
def cert_011 : Certificate := {
 sourceExps := [1], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_011 : check cert_011 = true := by decide +kernel
def cert_012 : Certificate := {
 sourceExps := [1], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_012 : check cert_012 = true := by decide +kernel
def cert_013 : Certificate := {
 sourceExps := [1], targetExps := [5],
 exponent := 5, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_013 : check cert_013 = true := by decide +kernel
def cert_014 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_014 : check cert_014 = true := by decide +kernel
def cert_015 : Certificate := {
 sourceExps := [1], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_015 : check cert_015 = true := by decide +kernel
def cert_016 : Certificate := {
 sourceExps := [1], targetExps := [4,1],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_016 : check cert_016 = true := by decide +kernel
def cert_017 : Certificate := {
 sourceExps := [1], targetExps := [5,1],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_017 : check cert_017 = true := by decide +kernel
def cert_018 : Certificate := {
 sourceExps := [1], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_018 : check cert_018 = true := by decide +kernel
def cert_019 : Certificate := {
 sourceExps := [1], targetExps := [5,2],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_019 : check cert_019 = true := by decide +kernel
def cert_020 : Certificate := {
 sourceExps := [1], targetExps := [5],
 exponent := 5, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_020 : check cert_020 = true := by decide +kernel
def cert_021 : Certificate := {
 sourceExps := [1], targetExps := [6],
 exponent := 6, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_021 : check cert_021 = true := by decide +kernel
def cert_022 : Certificate := {
 sourceExps := [1], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_022 : check cert_022 = true := by decide +kernel
def cert_023 : Certificate := {
 sourceExps := [1], targetExps := [5,2],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_023 : check cert_023 = true := by decide +kernel
def cert_024 : Certificate := {
 sourceExps := [1], targetExps := [5,3],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_024 : check cert_024 = true := by decide +kernel
def cert_025 : Certificate := {
 sourceExps := [1], targetExps := [5,3,1],
 exponent := 5, variables := 3,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 3, operations := [.rswap 0 0,.rswap 1 1,.rswap 2 2]}] }
theorem checked_025 : check cert_025 = true := by decide +kernel
def cert_026 : Certificate := {
 sourceExps := [1], targetExps := [5,3,1],
 exponent := 5, variables := 3,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 3, operations := [.rswap 0 0,.rswap 1 1,.rswap 2 2]}] }
theorem checked_026 : check cert_026 = true := by decide +kernel
def cert_027 : Certificate := {
 sourceExps := [2], targetExps := [1],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_027 : check cert_027 = true := by decide +kernel
def cert_028 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_028 : check cert_028 = true := by decide +kernel
def cert_029 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_029 : check cert_029 = true := by decide +kernel
def cert_030 : Certificate := {
 sourceExps := [2], targetExps := [1],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_030 : check cert_030 = true := by decide +kernel
def cert_031 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_031 : check cert_031 = true := by decide +kernel
def cert_032 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_032 : check cert_032 = true := by decide +kernel
def cert_033 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_033 : check cert_033 = true := by decide +kernel
def cert_034 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_034 : check cert_034 = true := by decide +kernel
def cert_035 : Certificate := {
 sourceExps := [2], targetExps := [3,1],
 exponent := 3, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_035 : check cert_035 = true := by decide +kernel
def cert_036 : Certificate := {
 sourceExps := [2], targetExps := [4,1],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_036 : check cert_036 = true := by decide +kernel
def cert_037 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_037 : check cert_037 = true := by decide +kernel
def cert_038 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_038 : check cert_038 = true := by decide +kernel
def cert_039 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_039 : check cert_039 = true := by decide +kernel
def cert_040 : Certificate := {
 sourceExps := [2], targetExps := [5],
 exponent := 5, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_040 : check cert_040 = true := by decide +kernel
def cert_041 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_041 : check cert_041 = true := by decide +kernel
def cert_042 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_042 : check cert_042 = true := by decide +kernel
def cert_043 : Certificate := {
 sourceExps := [2], targetExps := [4,1],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_043 : check cert_043 = true := by decide +kernel
def cert_044 : Certificate := {
 sourceExps := [2], targetExps := [5,1],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_044 : check cert_044 = true := by decide +kernel
def cert_045 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_045 : check cert_045 = true := by decide +kernel
def cert_046 : Certificate := {
 sourceExps := [2], targetExps := [5,2],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_046 : check cert_046 = true := by decide +kernel
def cert_047 : Certificate := {
 sourceExps := [2], targetExps := [5],
 exponent := 5, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_047 : check cert_047 = true := by decide +kernel
def cert_048 : Certificate := {
 sourceExps := [2], targetExps := [6],
 exponent := 6, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_048 : check cert_048 = true := by decide +kernel
def cert_049 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_049 : check cert_049 = true := by decide +kernel
def cert_050 : Certificate := {
 sourceExps := [2], targetExps := [5,2],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_050 : check cert_050 = true := by decide +kernel
def cert_051 : Certificate := {
 sourceExps := [2], targetExps := [5,3],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_051 : check cert_051 = true := by decide +kernel
def cert_052 : Certificate := {
 sourceExps := [2], targetExps := [5,3,1],
 exponent := 5, variables := 3,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_052 : check cert_052 = true := by decide +kernel
def cert_053 : Certificate := {
 sourceExps := [2], targetExps := [5,3,1],
 exponent := 5, variables := 3,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_053 : check cert_053 = true := by decide +kernel
def cert_054 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_054 : check cert_054 = true := by decide +kernel
def cert_055 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_055 : check cert_055 = true := by decide +kernel
def cert_056 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_056 : check cert_056 = true := by decide +kernel
def cert_057 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_057 : check cert_057 = true := by decide +kernel
def cert_058 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_058 : check cert_058 = true := by decide +kernel
def cert_059 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_059 : check cert_059 = true := by decide +kernel
def cert_060 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_060 : check cert_060 = true := by decide +kernel
def cert_061 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_061 : check cert_061 = true := by decide +kernel
def cert_062 : Certificate := {
 sourceExps := [3], targetExps := [3,1],
 exponent := 3, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_062 : check cert_062 = true := by decide +kernel
def cert_063 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_063 : check cert_063 = true := by decide +kernel
def cert_064 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_064 : check cert_064 = true := by decide +kernel
def cert_065 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_065 : check cert_065 = true := by decide +kernel
def cert_066 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_066 : check cert_066 = true := by decide +kernel
def cert_067 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_067 : check cert_067 = true := by decide +kernel
def cert_068 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_068 : check cert_068 = true := by decide +kernel
def cert_069 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_069 : check cert_069 = true := by decide +kernel
def cert_070 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_070 : check cert_070 = true := by decide +kernel
def cert_071 : Certificate := {
 sourceExps := [3], targetExps := [5,1],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_071 : check cert_071 = true := by decide +kernel
def cert_072 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_072 : check cert_072 = true := by decide +kernel
def cert_073 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_073 : check cert_073 = true := by decide +kernel
def cert_074 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_074 : check cert_074 = true := by decide +kernel
def cert_075 : Certificate := {
 sourceExps := [3], targetExps := [6],
 exponent := 6, variables := 1,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_075 : check cert_075 = true := by decide +kernel
def cert_076 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_076 : check cert_076 = true := by decide +kernel
def cert_077 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_077 : check cert_077 = true := by decide +kernel
def cert_078 : Certificate := {
 sourceExps := [3], targetExps := [5,3],
 exponent := 5, variables := 2,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_078 : check cert_078 = true := by decide +kernel
def cert_079 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 3,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_079 : check cert_079 = true := by decide +kernel
def cert_080 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 3,
 input := [],
 operations := [],
 valuations := [],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_080 : check cert_080 = true := by decide +kernel
def cert_081 : Certificate := {
 sourceExps := [1], targetExps := [1],
 exponent := 1, variables := 1,
 input := [[[1]]],
 operations := [.rswap 0 0,.rscale 0 [1]],
 valuations := [0],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_081 : check cert_081 = true := by decide +kernel
def cert_082 : Certificate := {
 sourceExps := [1], targetExps := [2],
 exponent := 2, variables := 1,
 input := [[[0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_082 : check cert_082 = true := by decide +kernel
def cert_083 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 1,
 input := [[[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_083 : check cert_083 = true := by decide +kernel
def cert_084 : Certificate := {
 sourceExps := [1], targetExps := [1],
 exponent := 1, variables := 2,
 input := [[[1],[-1]]],
 operations := [.rswap 0 0,.rscale 0 [1],.cadd 1 0 [1]],
 valuations := [0],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_084 : check cert_084 = true := by decide +kernel
def cert_085 : Certificate := {
 sourceExps := [1], targetExps := [2],
 exponent := 2, variables := 2,
 input := [[[0,1],[0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_085 : check cert_085 = true := by decide +kernel
def cert_086 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_086 : check cert_086 = true := by decide +kernel
def cert_087 : Certificate := {
 sourceExps := [1], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_087 : check cert_087 = true := by decide +kernel
def cert_088 : Certificate := {
 sourceExps := [1], targetExps := [2],
 exponent := 2, variables := 2,
 input := [[[0,1],[0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_088 : check cert_088 = true := by decide +kernel
def cert_089 : Certificate := {
 sourceExps := [1], targetExps := [3,1],
 exponent := 3, variables := 3,
 input := [[[0,0,1],[0,0,0],[0,0,-1]],[[0,0,0],[0,0,1],[0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 2 0 [1,0,0],.rswap 1 1,.rscale 1 [1,0,0]],
 valuations := [2,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_089 : check cert_089 = true := by decide +kernel
def cert_090 : Certificate := {
 sourceExps := [1], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_090 : check cert_090 = true := by decide +kernel
def cert_091 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_091 : check cert_091 = true := by decide +kernel
def cert_092 : Certificate := {
 sourceExps := [1], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_092 : check cert_092 = true := by decide +kernel
def cert_093 : Certificate := {
 sourceExps := [1], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_093 : check cert_093 = true := by decide +kernel
def cert_094 : Certificate := {
 sourceExps := [1], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_094 : check cert_094 = true := by decide +kernel
def cert_095 : Certificate := {
 sourceExps := [1], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_095 : check cert_095 = true := by decide +kernel
def cert_096 : Certificate := {
 sourceExps := [1], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_096 : check cert_096 = true := by decide +kernel
def cert_097 : Certificate := {
 sourceExps := [1], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_097 : check cert_097 = true := by decide +kernel
def cert_098 : Certificate := {
 sourceExps := [1], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_098 : check cert_098 = true := by decide +kernel
def cert_099 : Certificate := {
 sourceExps := [1], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_099 : check cert_099 = true := by decide +kernel
def cert_100 : Certificate := {
 sourceExps := [1], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_100 : check cert_100 = true := by decide +kernel
def cert_101 : Certificate := {
 sourceExps := [1], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_101 : check cert_101 = true := by decide +kernel
def cert_102 : Certificate := {
 sourceExps := [1], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_102 : check cert_102 = true := by decide +kernel
def cert_103 : Certificate := {
 sourceExps := [1], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_103 : check cert_103 = true := by decide +kernel
def cert_104 : Certificate := {
 sourceExps := [1], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_104 : check cert_104 = true := by decide +kernel
def cert_105 : Certificate := {
 sourceExps := [1], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_105 : check cert_105 = true := by decide +kernel
def cert_106 : Certificate := {
 sourceExps := [1], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0]],
 valuations := [4,4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_106 : check cert_106 = true := by decide +kernel
def cert_107 : Certificate := {
 sourceExps := [1], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0]],
 valuations := [4,4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rscale 0 [-1],.rswap 1 1,.rscale 1 [-1]]}] }
theorem checked_107 : check cert_107 = true := by decide +kernel
def cert_108 : Certificate := {
 sourceExps := [2], targetExps := [1],
 exponent := 2, variables := 1,
 input := [[[0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_108 : check cert_108 = true := by decide +kernel
def cert_109 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 1,
 input := [[[0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_109 : check cert_109 = true := by decide +kernel
def cert_110 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 1,
 input := [[[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_110 : check cert_110 = true := by decide +kernel
def cert_111 : Certificate := {
 sourceExps := [2], targetExps := [1],
 exponent := 2, variables := 2,
 input := [[[0,0],[0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_111 : check cert_111 = true := by decide +kernel
def cert_112 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 2,
 input := [[[0,1],[0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_112 : check cert_112 = true := by decide +kernel
def cert_113 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_113 : check cert_113 = true := by decide +kernel
def cert_114 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_114 : check cert_114 = true := by decide +kernel
def cert_115 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 2,
 input := [[[0,1],[0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_115 : check cert_115 = true := by decide +kernel
def cert_116 : Certificate := {
 sourceExps := [2], targetExps := [3,1],
 exponent := 3, variables := 3,
 input := [[[0,0,1],[0,0,0],[0,0,-1]],[[0,0,0],[0,0,0],[0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 2 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_116 : check cert_116 = true := by decide +kernel
def cert_117 : Certificate := {
 sourceExps := [2], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_117 : check cert_117 = true := by decide +kernel
def cert_118 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_118 : check cert_118 = true := by decide +kernel
def cert_119 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_119 : check cert_119 = true := by decide +kernel
def cert_120 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_120 : check cert_120 = true := by decide +kernel
def cert_121 : Certificate := {
 sourceExps := [2], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_121 : check cert_121 = true := by decide +kernel
def cert_122 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_122 : check cert_122 = true := by decide +kernel
def cert_123 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_123 : check cert_123 = true := by decide +kernel
def cert_124 : Certificate := {
 sourceExps := [2], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_124 : check cert_124 = true := by decide +kernel
def cert_125 : Certificate := {
 sourceExps := [2], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_125 : check cert_125 = true := by decide +kernel
def cert_126 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_126 : check cert_126 = true := by decide +kernel
def cert_127 : Certificate := {
 sourceExps := [2], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_127 : check cert_127 = true := by decide +kernel
def cert_128 : Certificate := {
 sourceExps := [2], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_128 : check cert_128 = true := by decide +kernel
def cert_129 : Certificate := {
 sourceExps := [2], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_129 : check cert_129 = true := by decide +kernel
def cert_130 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_130 : check cert_130 = true := by decide +kernel
def cert_131 : Certificate := {
 sourceExps := [2], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_131 : check cert_131 = true := by decide +kernel
def cert_132 : Certificate := {
 sourceExps := [2], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_132 : check cert_132 = true := by decide +kernel
def cert_133 : Certificate := {
 sourceExps := [2], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_133 : check cert_133 = true := by decide +kernel
def cert_134 : Certificate := {
 sourceExps := [2], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 1,.rscale 0 [-1],.rswap 1 2,.rscale 1 [-1]]}] }
theorem checked_134 : check cert_134 = true := by decide +kernel
def cert_135 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 1,
 input := [[[0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_135 : check cert_135 = true := by decide +kernel
def cert_136 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 1,
 input := [[[0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_136 : check cert_136 = true := by decide +kernel
def cert_137 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [[[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_137 : check cert_137 = true := by decide +kernel
def cert_138 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 2,
 input := [[[0,0,0],[0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_138 : check cert_138 = true := by decide +kernel
def cert_139 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,0,0],[0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_139 : check cert_139 = true := by decide +kernel
def cert_140 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_140 : check cert_140 = true := by decide +kernel
def cert_141 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_141 : check cert_141 = true := by decide +kernel
def cert_142 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,0,0],[0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_142 : check cert_142 = true := by decide +kernel
def cert_143 : Certificate := {
 sourceExps := [3], targetExps := [3,1],
 exponent := 3, variables := 3,
 input := [[[0,0,1],[0,0,0],[0,0,-1]],[[0,0,0],[0,0,0],[0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 2 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_143 : check cert_143 = true := by decide +kernel
def cert_144 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_144 : check cert_144 = true := by decide +kernel
def cert_145 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_145 : check cert_145 = true := by decide +kernel
def cert_146 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_146 : check cert_146 = true := by decide +kernel
def cert_147 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_147 : check cert_147 = true := by decide +kernel
def cert_148 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_148 : check cert_148 = true := by decide +kernel
def cert_149 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_149 : check cert_149 = true := by decide +kernel
def cert_150 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_150 : check cert_150 = true := by decide +kernel
def cert_151 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_151 : check cert_151 = true := by decide +kernel
def cert_152 : Certificate := {
 sourceExps := [3], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_152 : check cert_152 = true := by decide +kernel
def cert_153 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_153 : check cert_153 = true := by decide +kernel
def cert_154 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_154 : check cert_154 = true := by decide +kernel
def cert_155 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_155 : check cert_155 = true := by decide +kernel
def cert_156 : Certificate := {
 sourceExps := [3], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_156 : check cert_156 = true := by decide +kernel
def cert_157 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_157 : check cert_157 = true := by decide +kernel
def cert_158 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_158 : check cert_158 = true := by decide +kernel
def cert_159 : Certificate := {
 sourceExps := [3], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_159 : check cert_159 = true := by decide +kernel
def cert_160 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_160 : check cert_160 = true := by decide +kernel
def cert_161 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 2, operations := [.rswap 0 1,.rscale 0 [-1],.rswap 1 2,.rscale 1 [-1]]}] }
theorem checked_161 : check cert_161 = true := by decide +kernel
def cert_162 : Certificate := {
 sourceExps := [4], targetExps := [1],
 exponent := 4, variables := 1,
 input := [[[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_162 : check cert_162 = true := by decide +kernel
def cert_163 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 1,
 input := [[[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_163 : check cert_163 = true := by decide +kernel
def cert_164 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 1,
 input := [[[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_164 : check cert_164 = true := by decide +kernel
def cert_165 : Certificate := {
 sourceExps := [4], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_165 : check cert_165 = true := by decide +kernel
def cert_166 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_166 : check cert_166 = true := by decide +kernel
def cert_167 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_167 : check cert_167 = true := by decide +kernel
def cert_168 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_168 : check cert_168 = true := by decide +kernel
def cert_169 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_169 : check cert_169 = true := by decide +kernel
def cert_170 : Certificate := {
 sourceExps := [4], targetExps := [3,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_170 : check cert_170 = true := by decide +kernel
def cert_171 : Certificate := {
 sourceExps := [4], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_171 : check cert_171 = true := by decide +kernel
def cert_172 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_172 : check cert_172 = true := by decide +kernel
def cert_173 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_173 : check cert_173 = true := by decide +kernel
def cert_174 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_174 : check cert_174 = true := by decide +kernel
def cert_175 : Certificate := {
 sourceExps := [4], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_175 : check cert_175 = true := by decide +kernel
def cert_176 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_176 : check cert_176 = true := by decide +kernel
def cert_177 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_177 : check cert_177 = true := by decide +kernel
def cert_178 : Certificate := {
 sourceExps := [4], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_178 : check cert_178 = true := by decide +kernel
def cert_179 : Certificate := {
 sourceExps := [4], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_179 : check cert_179 = true := by decide +kernel
def cert_180 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_180 : check cert_180 = true := by decide +kernel
def cert_181 : Certificate := {
 sourceExps := [4], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_181 : check cert_181 = true := by decide +kernel
def cert_182 : Certificate := {
 sourceExps := [4], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_182 : check cert_182 = true := by decide +kernel
def cert_183 : Certificate := {
 sourceExps := [4], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_183 : check cert_183 = true := by decide +kernel
def cert_184 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_184 : check cert_184 = true := by decide +kernel
def cert_185 : Certificate := {
 sourceExps := [4], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_185 : check cert_185 = true := by decide +kernel
def cert_186 : Certificate := {
 sourceExps := [4], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_186 : check cert_186 = true := by decide +kernel
def cert_187 : Certificate := {
 sourceExps := [4], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_187 : check cert_187 = true := by decide +kernel
def cert_188 : Certificate := {
 sourceExps := [4], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_188 : check cert_188 = true := by decide +kernel
def cert_189 : Certificate := {
 sourceExps := [2], targetExps := [1],
 exponent := 2, variables := 1,
 input := [[[0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_189 : check cert_189 = true := by decide +kernel
def cert_190 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 1,
 input := [[[1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0]],
 valuations := [0],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_190 : check cert_190 = true := by decide +kernel
def cert_191 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 1,
 input := [[[0,1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_191 : check cert_191 = true := by decide +kernel
def cert_192 : Certificate := {
 sourceExps := [2], targetExps := [1],
 exponent := 2, variables := 2,
 input := [[[0,1],[0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_192 : check cert_192 = true := by decide +kernel
def cert_193 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 2,
 input := [[[1,0],[0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [0,1]],
 valuations := [0],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_193 : check cert_193 = true := by decide +kernel
def cert_194 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_194 : check cert_194 = true := by decide +kernel
def cert_195 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_195 : check cert_195 = true := by decide +kernel
def cert_196 : Certificate := {
 sourceExps := [2], targetExps := [2],
 exponent := 2, variables := 2,
 input := [[[1,0],[-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0],.cadd 1 0 [1,0]],
 valuations := [0],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_196 : check cert_196 = true := by decide +kernel
def cert_197 : Certificate := {
 sourceExps := [2], targetExps := [3,1],
 exponent := 3, variables := 3,
 input := [[[0,1,0],[0,0,0],[0,-1,0]],[[0,0,0],[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 2 0 [1,0,0],.rswap 1 1,.rscale 1 [1,0,0],.cadd 2 1 [1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_197 : check cert_197 = true := by decide +kernel
def cert_198 : Certificate := {
 sourceExps := [2], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_198 : check cert_198 = true := by decide +kernel
def cert_199 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_199 : check cert_199 = true := by decide +kernel
def cert_200 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [0,1,0,0]],
 valuations := [2,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_200 : check cert_200 = true := by decide +kernel
def cert_201 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_201 : check cert_201 = true := by decide +kernel
def cert_202 : Certificate := {
 sourceExps := [2], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_202 : check cert_202 = true := by decide +kernel
def cert_203 : Certificate := {
 sourceExps := [2], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_203 : check cert_203 = true := by decide +kernel
def cert_204 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [0,1,0,0]],
 valuations := [2,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_204 : check cert_204 = true := by decide +kernel
def cert_205 : Certificate := {
 sourceExps := [2], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_205 : check cert_205 = true := by decide +kernel
def cert_206 : Certificate := {
 sourceExps := [2], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_206 : check cert_206 = true := by decide +kernel
def cert_207 : Certificate := {
 sourceExps := [2], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_207 : check cert_207 = true := by decide +kernel
def cert_208 : Certificate := {
 sourceExps := [2], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_208 : check cert_208 = true := by decide +kernel
def cert_209 : Certificate := {
 sourceExps := [2], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_209 : check cert_209 = true := by decide +kernel
def cert_210 : Certificate := {
 sourceExps := [2], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,1,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_210 : check cert_210 = true := by decide +kernel
def cert_211 : Certificate := {
 sourceExps := [2], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,1,0],[0,0,0,-1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [0,1,0,0],.cadd 3 1 [0,1,0,0]],
 valuations := [2,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_211 : check cert_211 = true := by decide +kernel
def cert_212 : Certificate := {
 sourceExps := [2], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_212 : check cert_212 = true := by decide +kernel
def cert_213 : Certificate := {
 sourceExps := [2], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_213 : check cert_213 = true := by decide +kernel
def cert_214 : Certificate := {
 sourceExps := [2], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,1,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_214 : check cert_214 = true := by decide +kernel
def cert_215 : Certificate := {
 sourceExps := [2], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 2, operations := [.rswap 0 0,.rscale 0 [-1],.rswap 1 1,.rscale 1 [-1]]}] }
theorem checked_215 : check cert_215 = true := by decide +kernel
def cert_216 : Certificate := {
 sourceExps := [3,1], targetExps := [1],
 exponent := 3, variables := 2,
 input := [[[0,0,0],[0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_216 : check cert_216 = true := by decide +kernel
def cert_217 : Certificate := {
 sourceExps := [3,1], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_217 : check cert_217 = true := by decide +kernel
def cert_218 : Certificate := {
 sourceExps := [3,1], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,-1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_218 : check cert_218 = true := by decide +kernel
def cert_219 : Certificate := {
 sourceExps := [3,1], targetExps := [1],
 exponent := 3, variables := 3,
 input := [[[0,0,0],[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0],.cadd 2 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_219 : check cert_219 = true := by decide +kernel
def cert_220 : Certificate := {
 sourceExps := [3,1], targetExps := [2],
 exponent := 3, variables := 3,
 input := [[[0,0,1],[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [-1,0,0],.cadd 2 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_220 : check cert_220 = true := by decide +kernel
def cert_221 : Certificate := {
 sourceExps := [3,1], targetExps := [3],
 exponent := 3, variables := 3,
 input := [[[0,1,0],[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,-1,0],.cadd 2 0 [0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_221 : check cert_221 = true := by decide +kernel
def cert_222 : Certificate := {
 sourceExps := [3,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_222 : check cert_222 = true := by decide +kernel
def cert_223 : Certificate := {
 sourceExps := [3,1], targetExps := [2],
 exponent := 3, variables := 3,
 input := [[[0,0,1],[0,0,1],[0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0],.cadd 1 0 [0,1,0],.cadd 2 0 [0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_223 : check cert_223 = true := by decide +kernel
def cert_224 : Certificate := {
 sourceExps := [3,1], targetExps := [3,1],
 exponent := 3, variables := 5,
 input := [[[0,1,0],[0,0,1],[0,0,0],[0,0,0],[0,-1,0]],[[0,0,0],[0,0,0],[0,0,0],[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,-1,0],.cadd 4 0 [1,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0],.cadd 4 1 [1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_224 : check cert_224 = true := by decide +kernel
def cert_225 : Certificate := {
 sourceExps := [3,1], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_225 : check cert_225 = true := by decide +kernel
def cert_226 : Certificate := {
 sourceExps := [3,1], targetExps := [3],
 exponent := 3, variables := 3,
 input := [[[0,1,0],[0,0,1],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,-1,0],.cadd 2 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_226 : check cert_226 = true := by decide +kernel
def cert_227 : Certificate := {
 sourceExps := [3,1], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0],.cadd 3 1 [-1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_227 : check cert_227 = true := by decide +kernel
def cert_228 : Certificate := {
 sourceExps := [3,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_228 : check cert_228 = true := by decide +kernel
def cert_229 : Certificate := {
 sourceExps := [3,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_229 : check cert_229 = true := by decide +kernel
def cert_230 : Certificate := {
 sourceExps := [3,1], targetExps := [3],
 exponent := 3, variables := 3,
 input := [[[0,1,0],[0,0,1],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,-1,0],.cadd 2 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_230 : check cert_230 = true := by decide +kernel
def cert_231 : Certificate := {
 sourceExps := [3,1], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0],.cadd 3 1 [-1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_231 : check cert_231 = true := by decide +kernel
def cert_232 : Certificate := {
 sourceExps := [3,1], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_232 : check cert_232 = true := by decide +kernel
def cert_233 : Certificate := {
 sourceExps := [3,1], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_233 : check cert_233 = true := by decide +kernel
def cert_234 : Certificate := {
 sourceExps := [3,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_234 : check cert_234 = true := by decide +kernel
def cert_235 : Certificate := {
 sourceExps := [3,1], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_235 : check cert_235 = true := by decide +kernel
def cert_236 : Certificate := {
 sourceExps := [3,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_236 : check cert_236 = true := by decide +kernel
def cert_237 : Certificate := {
 sourceExps := [3,1], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,1],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_237 : check cert_237 = true := by decide +kernel
def cert_238 : Certificate := {
 sourceExps := [3,1], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,1],[0,0,0,-1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0],.cadd 3 1 [-1,0,0,0],.cadd 4 1 [1,0,0,0],.cadd 5 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_238 : check cert_238 = true := by decide +kernel
def cert_239 : Certificate := {
 sourceExps := [3,1], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_239 : check cert_239 = true := by decide +kernel
def cert_240 : Certificate := {
 sourceExps := [3,1], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 4 1 [0,1,0,0,0],.cadd 5 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_240 : check cert_240 = true := by decide +kernel
def cert_241 : Certificate := {
 sourceExps := [3,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 6 1 [0,1,0,0,0],.cadd 7 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 2]}] }
theorem checked_241 : check cert_241 = true := by decide +kernel
def cert_242 : Certificate := {
 sourceExps := [3,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 6 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 2, operations := [.rswap 0 3,.rscale 0 [-1],.rswap 1 4,.rscale 1 [-1]]},{imageRank := 3, operations := [.rswap 0 2,.rswap 1 2,.rswap 2 4]}] }
theorem checked_242 : check cert_242 = true := by decide +kernel
def cert_243 : Certificate := {
 sourceExps := [4,1], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_243 : check cert_243 = true := by decide +kernel
def cert_244 : Certificate := {
 sourceExps := [4,1], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_244 : check cert_244 = true := by decide +kernel
def cert_245 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_245 : check cert_245 = true := by decide +kernel
def cert_246 : Certificate := {
 sourceExps := [4,1], targetExps := [1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_246 : check cert_246 = true := by decide +kernel
def cert_247 : Certificate := {
 sourceExps := [4,1], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_247 : check cert_247 = true := by decide +kernel
def cert_248 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_248 : check cert_248 = true := by decide +kernel
def cert_249 : Certificate := {
 sourceExps := [4,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_249 : check cert_249 = true := by decide +kernel
def cert_250 : Certificate := {
 sourceExps := [4,1], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_250 : check cert_250 = true := by decide +kernel
def cert_251 : Certificate := {
 sourceExps := [4,1], targetExps := [3,1],
 exponent := 4, variables := 5,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0],.radd 1 0 [0,1,0,0],.cadd 1 0 [0,1,0,0],.cadd 4 0 [0,1,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_251 : check cert_251 = true := by decide +kernel
def cert_252 : Certificate := {
 sourceExps := [4,1], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_252 : check cert_252 = true := by decide +kernel
def cert_253 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_253 : check cert_253 = true := by decide +kernel
def cert_254 : Certificate := {
 sourceExps := [4,1], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_254 : check cert_254 = true := by decide +kernel
def cert_255 : Certificate := {
 sourceExps := [4,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_255 : check cert_255 = true := by decide +kernel
def cert_256 : Certificate := {
 sourceExps := [4,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_256 : check cert_256 = true := by decide +kernel
def cert_257 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_257 : check cert_257 = true := by decide +kernel
def cert_258 : Certificate := {
 sourceExps := [4,1], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_258 : check cert_258 = true := by decide +kernel
def cert_259 : Certificate := {
 sourceExps := [4,1], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_259 : check cert_259 = true := by decide +kernel
def cert_260 : Certificate := {
 sourceExps := [4,1], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_260 : check cert_260 = true := by decide +kernel
def cert_261 : Certificate := {
 sourceExps := [4,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_261 : check cert_261 = true := by decide +kernel
def cert_262 : Certificate := {
 sourceExps := [4,1], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_262 : check cert_262 = true := by decide +kernel
def cert_263 : Certificate := {
 sourceExps := [4,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_263 : check cert_263 = true := by decide +kernel
def cert_264 : Certificate := {
 sourceExps := [4,1], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,1],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_264 : check cert_264 = true := by decide +kernel
def cert_265 : Certificate := {
 sourceExps := [4,1], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0],.cadd 5 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_265 : check cert_265 = true := by decide +kernel
def cert_266 : Certificate := {
 sourceExps := [4,1], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_266 : check cert_266 = true := by decide +kernel
def cert_267 : Certificate := {
 sourceExps := [4,1], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_267 : check cert_267 = true := by decide +kernel
def cert_268 : Certificate := {
 sourceExps := [4,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 2]}] }
theorem checked_268 : check cert_268 = true := by decide +kernel
def cert_269 : Certificate := {
 sourceExps := [4,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 7,.rscale 1 [1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 4,.rswap 1 4]}] }
theorem checked_269 : check cert_269 = true := by decide +kernel
def cert_270 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 1,
 input := [[[0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_270 : check cert_270 = true := by decide +kernel
def cert_271 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 1,
 input := [[[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_271 : check cert_271 = true := by decide +kernel
def cert_272 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [[[0,1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_272 : check cert_272 = true := by decide +kernel
def cert_273 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 2,
 input := [[[0,0,0],[0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_273 : check cert_273 = true := by decide +kernel
def cert_274 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_274 : check cert_274 = true := by decide +kernel
def cert_275 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_275 : check cert_275 = true := by decide +kernel
def cert_276 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_276 : check cert_276 = true := by decide +kernel
def cert_277 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0],.cadd 1 0 [0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_277 : check cert_277 = true := by decide +kernel
def cert_278 : Certificate := {
 sourceExps := [3], targetExps := [3,1],
 exponent := 3, variables := 3,
 input := [[[0,1,0],[0,0,0],[0,-1,0]],[[0,0,0],[0,0,0],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 2 0 [1,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_278 : check cert_278 = true := by decide +kernel
def cert_279 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_279 : check cert_279 = true := by decide +kernel
def cert_280 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_280 : check cert_280 = true := by decide +kernel
def cert_281 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_281 : check cert_281 = true := by decide +kernel
def cert_282 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_282 : check cert_282 = true := by decide +kernel
def cert_283 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_283 : check cert_283 = true := by decide +kernel
def cert_284 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_284 : check cert_284 = true := by decide +kernel
def cert_285 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_285 : check cert_285 = true := by decide +kernel
def cert_286 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_286 : check cert_286 = true := by decide +kernel
def cert_287 : Certificate := {
 sourceExps := [3], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_287 : check cert_287 = true := by decide +kernel
def cert_288 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_288 : check cert_288 = true := by decide +kernel
def cert_289 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_289 : check cert_289 = true := by decide +kernel
def cert_290 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_290 : check cert_290 = true := by decide +kernel
def cert_291 : Certificate := {
 sourceExps := [3], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,1,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_291 : check cert_291 = true := by decide +kernel
def cert_292 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_292 : check cert_292 = true := by decide +kernel
def cert_293 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_293 : check cert_293 = true := by decide +kernel
def cert_294 : Certificate := {
 sourceExps := [3], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_294 : check cert_294 = true := by decide +kernel
def cert_295 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_295 : check cert_295 = true := by decide +kernel
def cert_296 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [-1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0,.rscale 0 [-1]]}] }
theorem checked_296 : check cert_296 = true := by decide +kernel
def cert_297 : Certificate := {
 sourceExps := [4,2], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_297 : check cert_297 = true := by decide +kernel
def cert_298 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_298 : check cert_298 = true := by decide +kernel
def cert_299 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_299 : check cert_299 = true := by decide +kernel
def cert_300 : Certificate := {
 sourceExps := [4,2], targetExps := [1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_300 : check cert_300 = true := by decide +kernel
def cert_301 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_301 : check cert_301 = true := by decide +kernel
def cert_302 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_302 : check cert_302 = true := by decide +kernel
def cert_303 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_303 : check cert_303 = true := by decide +kernel
def cert_304 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_304 : check cert_304 = true := by decide +kernel
def cert_305 : Certificate := {
 sourceExps := [4,2], targetExps := [3,1],
 exponent := 4, variables := 5,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0],.radd 1 0 [0,1,0,0],.cadd 1 0 [0,1,0,0],.cadd 4 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_305 : check cert_305 = true := by decide +kernel
def cert_306 : Certificate := {
 sourceExps := [4,2], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_306 : check cert_306 = true := by decide +kernel
def cert_307 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_307 : check cert_307 = true := by decide +kernel
def cert_308 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_308 : check cert_308 = true := by decide +kernel
def cert_309 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_309 : check cert_309 = true := by decide +kernel
def cert_310 : Certificate := {
 sourceExps := [4,2], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_310 : check cert_310 = true := by decide +kernel
def cert_311 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_311 : check cert_311 = true := by decide +kernel
def cert_312 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_312 : check cert_312 = true := by decide +kernel
def cert_313 : Certificate := {
 sourceExps := [4,2], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_313 : check cert_313 = true := by decide +kernel
def cert_314 : Certificate := {
 sourceExps := [4,2], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_314 : check cert_314 = true := by decide +kernel
def cert_315 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_315 : check cert_315 = true := by decide +kernel
def cert_316 : Certificate := {
 sourceExps := [4,2], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_316 : check cert_316 = true := by decide +kernel
def cert_317 : Certificate := {
 sourceExps := [4,2], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_317 : check cert_317 = true := by decide +kernel
def cert_318 : Certificate := {
 sourceExps := [4,2], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,1],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_318 : check cert_318 = true := by decide +kernel
def cert_319 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0],.cadd 5 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_319 : check cert_319 = true := by decide +kernel
def cert_320 : Certificate := {
 sourceExps := [4,2], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_320 : check cert_320 = true := by decide +kernel
def cert_321 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_321 : check cert_321 = true := by decide +kernel
def cert_322 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_322 : check cert_322 = true := by decide +kernel
def cert_323 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 7,.rscale 1 [1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 6 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 4,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 5,.rswap 1 1]}] }
theorem checked_323 : check cert_323 = true := by decide +kernel
def cert_324 : Certificate := {
 sourceExps := [4], targetExps := [1],
 exponent := 4, variables := 1,
 input := [[[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_324 : check cert_324 = true := by decide +kernel
def cert_325 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 1,
 input := [[[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_325 : check cert_325 = true := by decide +kernel
def cert_326 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 1,
 input := [[[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_326 : check cert_326 = true := by decide +kernel
def cert_327 : Certificate := {
 sourceExps := [4], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_327 : check cert_327 = true := by decide +kernel
def cert_328 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_328 : check cert_328 = true := by decide +kernel
def cert_329 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_329 : check cert_329 = true := by decide +kernel
def cert_330 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_330 : check cert_330 = true := by decide +kernel
def cert_331 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_331 : check cert_331 = true := by decide +kernel
def cert_332 : Certificate := {
 sourceExps := [4], targetExps := [3,1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.radd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_332 : check cert_332 = true := by decide +kernel
def cert_333 : Certificate := {
 sourceExps := [4], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_333 : check cert_333 = true := by decide +kernel
def cert_334 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_334 : check cert_334 = true := by decide +kernel
def cert_335 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_335 : check cert_335 = true := by decide +kernel
def cert_336 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_336 : check cert_336 = true := by decide +kernel
def cert_337 : Certificate := {
 sourceExps := [4], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_337 : check cert_337 = true := by decide +kernel
def cert_338 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_338 : check cert_338 = true := by decide +kernel
def cert_339 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_339 : check cert_339 = true := by decide +kernel
def cert_340 : Certificate := {
 sourceExps := [4], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_340 : check cert_340 = true := by decide +kernel
def cert_341 : Certificate := {
 sourceExps := [4], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_341 : check cert_341 = true := by decide +kernel
def cert_342 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_342 : check cert_342 = true := by decide +kernel
def cert_343 : Certificate := {
 sourceExps := [4], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_343 : check cert_343 = true := by decide +kernel
def cert_344 : Certificate := {
 sourceExps := [4], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_344 : check cert_344 = true := by decide +kernel
def cert_345 : Certificate := {
 sourceExps := [4], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,1,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_345 : check cert_345 = true := by decide +kernel
def cert_346 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0],.cadd 3 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_346 : check cert_346 = true := by decide +kernel
def cert_347 : Certificate := {
 sourceExps := [4], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_347 : check cert_347 = true := by decide +kernel
def cert_348 : Certificate := {
 sourceExps := [4], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_348 : check cert_348 = true := by decide +kernel
def cert_349 : Certificate := {
 sourceExps := [4], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_349 : check cert_349 = true := by decide +kernel
def cert_350 : Certificate := {
 sourceExps := [4], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,-1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_350 : check cert_350 = true := by decide +kernel
def cert_351 : Certificate := {
 sourceExps := [5], targetExps := [1],
 exponent := 5, variables := 1,
 input := [[[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_351 : check cert_351 = true := by decide +kernel
def cert_352 : Certificate := {
 sourceExps := [5], targetExps := [2],
 exponent := 5, variables := 1,
 input := [[[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_352 : check cert_352 = true := by decide +kernel
def cert_353 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 1,
 input := [[[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_353 : check cert_353 = true := by decide +kernel
def cert_354 : Certificate := {
 sourceExps := [5], targetExps := [1],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_354 : check cert_354 = true := by decide +kernel
def cert_355 : Certificate := {
 sourceExps := [5], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_355 : check cert_355 = true := by decide +kernel
def cert_356 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_356 : check cert_356 = true := by decide +kernel
def cert_357 : Certificate := {
 sourceExps := [5], targetExps := [4],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_357 : check cert_357 = true := by decide +kernel
def cert_358 : Certificate := {
 sourceExps := [5], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_358 : check cert_358 = true := by decide +kernel
def cert_359 : Certificate := {
 sourceExps := [5], targetExps := [3,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_359 : check cert_359 = true := by decide +kernel
def cert_360 : Certificate := {
 sourceExps := [5], targetExps := [4,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_360 : check cert_360 = true := by decide +kernel
def cert_361 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_361 : check cert_361 = true := by decide +kernel
def cert_362 : Certificate := {
 sourceExps := [5], targetExps := [4,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_362 : check cert_362 = true := by decide +kernel
def cert_363 : Certificate := {
 sourceExps := [5], targetExps := [4],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_363 : check cert_363 = true := by decide +kernel
def cert_364 : Certificate := {
 sourceExps := [5], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_364 : check cert_364 = true := by decide +kernel
def cert_365 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_365 : check cert_365 = true := by decide +kernel
def cert_366 : Certificate := {
 sourceExps := [5], targetExps := [4,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_366 : check cert_366 = true := by decide +kernel
def cert_367 : Certificate := {
 sourceExps := [5], targetExps := [4,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_367 : check cert_367 = true := by decide +kernel
def cert_368 : Certificate := {
 sourceExps := [5], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_368 : check cert_368 = true := by decide +kernel
def cert_369 : Certificate := {
 sourceExps := [5], targetExps := [4],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_369 : check cert_369 = true := by decide +kernel
def cert_370 : Certificate := {
 sourceExps := [5], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_370 : check cert_370 = true := by decide +kernel
def cert_371 : Certificate := {
 sourceExps := [5], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_371 : check cert_371 = true := by decide +kernel
def cert_372 : Certificate := {
 sourceExps := [5], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,1,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_372 : check cert_372 = true := by decide +kernel
def cert_373 : Certificate := {
 sourceExps := [5], targetExps := [4,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_373 : check cert_373 = true := by decide +kernel
def cert_374 : Certificate := {
 sourceExps := [5], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_374 : check cert_374 = true := by decide +kernel
def cert_375 : Certificate := {
 sourceExps := [5], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_375 : check cert_375 = true := by decide +kernel
def cert_376 : Certificate := {
 sourceExps := [5], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]}] }
theorem checked_376 : check cert_376 = true := by decide +kernel
def cert_377 : Certificate := {
 sourceExps := [5], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]}] }
theorem checked_377 : check cert_377 = true := by decide +kernel
def cert_378 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 1,
 input := [[[0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_378 : check cert_378 = true := by decide +kernel
def cert_379 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 1,
 input := [[[0,1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_379 : check cert_379 = true := by decide +kernel
def cert_380 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 1,
 input := [[[1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0]],
 valuations := [0],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_380 : check cert_380 = true := by decide +kernel
def cert_381 : Certificate := {
 sourceExps := [3], targetExps := [1],
 exponent := 3, variables := 2,
 input := [[[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_381 : check cert_381 = true := by decide +kernel
def cert_382 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_382 : check cert_382 = true := by decide +kernel
def cert_383 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[1,0,0],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,0,1]],
 valuations := [0],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_383 : check cert_383 = true := by decide +kernel
def cert_384 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,1,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_384 : check cert_384 = true := by decide +kernel
def cert_385 : Certificate := {
 sourceExps := [3], targetExps := [2],
 exponent := 3, variables := 2,
 input := [[[0,1,0],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_385 : check cert_385 = true := by decide +kernel
def cert_386 : Certificate := {
 sourceExps := [3], targetExps := [3,1],
 exponent := 3, variables := 3,
 input := [[[1,0,0],[0,0,0],[0,-1,0]],[[0,0,0],[0,0,1],[0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 2 0 [0,1,0],.rswap 1 1,.rscale 1 [1,0,0],.cadd 2 1 [1,0,0]],
 valuations := [0,2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_386 : check cert_386 = true := by decide +kernel
def cert_387 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_387 : check cert_387 = true := by decide +kernel
def cert_388 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[1,0,0],[0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [0,1,0]],
 valuations := [0],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_388 : check cert_388 = true := by decide +kernel
def cert_389 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [0,1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_389 : check cert_389 = true := by decide +kernel
def cert_390 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,1,0,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_390 : check cert_390 = true := by decide +kernel
def cert_391 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,1,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_391 : check cert_391 = true := by decide +kernel
def cert_392 : Certificate := {
 sourceExps := [3], targetExps := [3],
 exponent := 3, variables := 2,
 input := [[[1,0,0],[-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0],.cadd 1 0 [1,0,0]],
 valuations := [0],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_392 : check cert_392 = true := by decide +kernel
def cert_393 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_393 : check cert_393 = true := by decide +kernel
def cert_394 : Certificate := {
 sourceExps := [3], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_394 : check cert_394 = true := by decide +kernel
def cert_395 : Certificate := {
 sourceExps := [3], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_395 : check cert_395 = true := by decide +kernel
def cert_396 : Certificate := {
 sourceExps := [3], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,1,0,0],[0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_396 : check cert_396 = true := by decide +kernel
def cert_397 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_397 : check cert_397 = true := by decide +kernel
def cert_398 : Certificate := {
 sourceExps := [3], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,1,0,0],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_398 : check cert_398 = true := by decide +kernel
def cert_399 : Certificate := {
 sourceExps := [3], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,1,0,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_399 : check cert_399 = true := by decide +kernel
def cert_400 : Certificate := {
 sourceExps := [3], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,1,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,1,0],[0,0,-1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0],.cadd 3 1 [0,1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_400 : check cert_400 = true := by decide +kernel
def cert_401 : Certificate := {
 sourceExps := [3], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_401 : check cert_401 = true := by decide +kernel
def cert_402 : Certificate := {
 sourceExps := [3], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,1,0,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,0,1,0,0]],
 valuations := [2,2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_402 : check cert_402 = true := by decide +kernel
def cert_403 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,0,1,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0],.cadd 3 2 [1,0,0,0,0]],
 valuations := [2,2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_403 : check cert_403 = true := by decide +kernel
def cert_404 : Certificate := {
 sourceExps := [3], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,-1,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [2,2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0,.rscale 0 [-1]]}] }
theorem checked_404 : check cert_404 = true := by decide +kernel
def cert_405 : Certificate := {
 sourceExps := [4,2], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_405 : check cert_405 = true := by decide +kernel
def cert_406 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_406 : check cert_406 = true := by decide +kernel
def cert_407 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_407 : check cert_407 = true := by decide +kernel
def cert_408 : Certificate := {
 sourceExps := [4,2], targetExps := [1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_408 : check cert_408 = true := by decide +kernel
def cert_409 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_409 : check cert_409 = true := by decide +kernel
def cert_410 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_410 : check cert_410 = true := by decide +kernel
def cert_411 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_411 : check cert_411 = true := by decide +kernel
def cert_412 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_412 : check cert_412 = true := by decide +kernel
def cert_413 : Certificate := {
 sourceExps := [4,2], targetExps := [3,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_413 : check cert_413 = true := by decide +kernel
def cert_414 : Certificate := {
 sourceExps := [4,2], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [0,1,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_414 : check cert_414 = true := by decide +kernel
def cert_415 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_415 : check cert_415 = true := by decide +kernel
def cert_416 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [0,1,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 2 1 [0,-1,0,0],.cadd 4 1 [0,1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_416 : check cert_416 = true := by decide +kernel
def cert_417 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_417 : check cert_417 = true := by decide +kernel
def cert_418 : Certificate := {
 sourceExps := [4,2], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_418 : check cert_418 = true := by decide +kernel
def cert_419 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,1,0],[0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_419 : check cert_419 = true := by decide +kernel
def cert_420 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 2 1 [0,-1,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_420 : check cert_420 = true := by decide +kernel
def cert_421 : Certificate := {
 sourceExps := [4,2], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_421 : check cert_421 = true := by decide +kernel
def cert_422 : Certificate := {
 sourceExps := [4,2], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_422 : check cert_422 = true := by decide +kernel
def cert_423 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,1,0],[0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_423 : check cert_423 = true := by decide +kernel
def cert_424 : Certificate := {
 sourceExps := [4,2], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 4 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_424 : check cert_424 = true := by decide +kernel
def cert_425 : Certificate := {
 sourceExps := [4,2], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_425 : check cert_425 = true := by decide +kernel
def cert_426 : Certificate := {
 sourceExps := [4,2], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_426 : check cert_426 = true := by decide +kernel
def cert_427 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,-1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 2 1 [0,-1,0,0],.cadd 4 1 [1,0,0,0],.cadd 5 1 [0,1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_427 : check cert_427 = true := by decide +kernel
def cert_428 : Certificate := {
 sourceExps := [4,2], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_428 : check cert_428 = true := by decide +kernel
def cert_429 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_429 : check cert_429 = true := by decide +kernel
def cert_430 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 7 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 2]}] }
theorem checked_430 : check cert_430 = true := by decide +kernel
def cert_431 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 2]}] }
theorem checked_431 : check cert_431 = true := by decide +kernel
def cert_432 : Certificate := {
 sourceExps := [4,1], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_432 : check cert_432 = true := by decide +kernel
def cert_433 : Certificate := {
 sourceExps := [4,1], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_433 : check cert_433 = true := by decide +kernel
def cert_434 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_434 : check cert_434 = true := by decide +kernel
def cert_435 : Certificate := {
 sourceExps := [4,1], targetExps := [1],
 exponent := 4, variables := 3,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_435 : check cert_435 = true := by decide +kernel
def cert_436 : Certificate := {
 sourceExps := [4,1], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_436 : check cert_436 = true := by decide +kernel
def cert_437 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_437 : check cert_437 = true := by decide +kernel
def cert_438 : Certificate := {
 sourceExps := [4,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 2 0 [0,0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_438 : check cert_438 = true := by decide +kernel
def cert_439 : Certificate := {
 sourceExps := [4,1], targetExps := [2],
 exponent := 4, variables := 3,
 input := [[[0,0,0,1],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_439 : check cert_439 = true := by decide +kernel
def cert_440 : Certificate := {
 sourceExps := [4,1], targetExps := [3,1],
 exponent := 4, variables := 5,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_440 : check cert_440 = true := by decide +kernel
def cert_441 : Certificate := {
 sourceExps := [4,1], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 4 0 [0,1,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_441 : check cert_441 = true := by decide +kernel
def cert_442 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_442 : check cert_442 = true := by decide +kernel
def cert_443 : Certificate := {
 sourceExps := [4,1], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 4 0 [0,1,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0],.cadd 3 1 [-1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_443 : check cert_443 = true := by decide +kernel
def cert_444 : Certificate := {
 sourceExps := [4,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 2 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_444 : check cert_444 = true := by decide +kernel
def cert_445 : Certificate := {
 sourceExps := [4,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_445 : check cert_445 = true := by decide +kernel
def cert_446 : Certificate := {
 sourceExps := [4,1], targetExps := [3],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,1],[0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,0,1,0],.cadd 2 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_446 : check cert_446 = true := by decide +kernel
def cert_447 : Certificate := {
 sourceExps := [4,1], targetExps := [4,2],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0],.cadd 2 1 [0,1,0,0],.cadd 3 1 [0,1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_447 : check cert_447 = true := by decide +kernel
def cert_448 : Certificate := {
 sourceExps := [4,1], targetExps := [4,1],
 exponent := 4, variables := 5,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0],.cadd 4 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_448 : check cert_448 = true := by decide +kernel
def cert_449 : Certificate := {
 sourceExps := [4,1], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_449 : check cert_449 = true := by decide +kernel
def cert_450 : Certificate := {
 sourceExps := [4,1], targetExps := [4],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,1],[0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 2 0 [1,0,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_450 : check cert_450 = true := by decide +kernel
def cert_451 : Certificate := {
 sourceExps := [4,1], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_451 : check cert_451 = true := by decide +kernel
def cert_452 : Certificate := {
 sourceExps := [4,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_452 : check cert_452 = true := by decide +kernel
def cert_453 : Certificate := {
 sourceExps := [4,1], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,1,0,0],[0,0,0,0,0,1],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_453 : check cert_453 = true := by decide +kernel
def cert_454 : Certificate := {
 sourceExps := [4,1], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,1,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,1],[0,0,-1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,-1,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0],.cadd 2 1 [0,1,0,0],.cadd 3 1 [0,1,0,0],.cadd 5 1 [0,-1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_454 : check cert_454 = true := by decide +kernel
def cert_455 : Certificate := {
 sourceExps := [4,1], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 5 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_455 : check cert_455 = true := by decide +kernel
def cert_456 : Certificate := {
 sourceExps := [4,1], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_456 : check cert_456 = true := by decide +kernel
def cert_457 : Certificate := {
 sourceExps := [4,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 7 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 3, operations := [.rswap 0 2,.rswap 1 2,.rswap 2 3]}] }
theorem checked_457 : check cert_457 = true := by decide +kernel
def cert_458 : Certificate := {
 sourceExps := [4,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 3, operations := [.rswap 0 2,.rswap 1 2,.rswap 2 4]}] }
theorem checked_458 : check cert_458 = true := by decide +kernel
def cert_459 : Certificate := {
 sourceExps := [5,1], targetExps := [1],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_459 : check cert_459 = true := by decide +kernel
def cert_460 : Certificate := {
 sourceExps := [5,1], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_460 : check cert_460 = true := by decide +kernel
def cert_461 : Certificate := {
 sourceExps := [5,1], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_461 : check cert_461 = true := by decide +kernel
def cert_462 : Certificate := {
 sourceExps := [5,1], targetExps := [1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_462 : check cert_462 = true := by decide +kernel
def cert_463 : Certificate := {
 sourceExps := [5,1], targetExps := [2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_463 : check cert_463 = true := by decide +kernel
def cert_464 : Certificate := {
 sourceExps := [5,1], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_464 : check cert_464 = true := by decide +kernel
def cert_465 : Certificate := {
 sourceExps := [5,1], targetExps := [4],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_465 : check cert_465 = true := by decide +kernel
def cert_466 : Certificate := {
 sourceExps := [5,1], targetExps := [2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_466 : check cert_466 = true := by decide +kernel
def cert_467 : Certificate := {
 sourceExps := [5,1], targetExps := [3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_467 : check cert_467 = true := by decide +kernel
def cert_468 : Certificate := {
 sourceExps := [5,1], targetExps := [4,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_468 : check cert_468 = true := by decide +kernel
def cert_469 : Certificate := {
 sourceExps := [5,1], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_469 : check cert_469 = true := by decide +kernel
def cert_470 : Certificate := {
 sourceExps := [5,1], targetExps := [4,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_470 : check cert_470 = true := by decide +kernel
def cert_471 : Certificate := {
 sourceExps := [5,1], targetExps := [4],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_471 : check cert_471 = true := by decide +kernel
def cert_472 : Certificate := {
 sourceExps := [5,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_472 : check cert_472 = true := by decide +kernel
def cert_473 : Certificate := {
 sourceExps := [5,1], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 2 0 [0,0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_473 : check cert_473 = true := by decide +kernel
def cert_474 : Certificate := {
 sourceExps := [5,1], targetExps := [4,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_474 : check cert_474 = true := by decide +kernel
def cert_475 : Certificate := {
 sourceExps := [5,1], targetExps := [4,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,0,1,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_475 : check cert_475 = true := by decide +kernel
def cert_476 : Certificate := {
 sourceExps := [5,1], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_476 : check cert_476 = true := by decide +kernel
def cert_477 : Certificate := {
 sourceExps := [5,1], targetExps := [4],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_477 : check cert_477 = true := by decide +kernel
def cert_478 : Certificate := {
 sourceExps := [5,1], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_478 : check cert_478 = true := by decide +kernel
def cert_479 : Certificate := {
 sourceExps := [5,1], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_479 : check cert_479 = true := by decide +kernel
def cert_480 : Certificate := {
 sourceExps := [5,1], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,1,0,0],[0,0,0,0,0,1],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_480 : check cert_480 = true := by decide +kernel
def cert_481 : Certificate := {
 sourceExps := [5,1], targetExps := [4,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_481 : check cert_481 = true := by decide +kernel
def cert_482 : Certificate := {
 sourceExps := [5,1], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 5 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_482 : check cert_482 = true := by decide +kernel
def cert_483 : Certificate := {
 sourceExps := [5,1], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 5 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_483 : check cert_483 = true := by decide +kernel
def cert_484 : Certificate := {
 sourceExps := [5,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 6,.rscale 1 [-1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 7 1 [0,-1,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 3,.rswap 1 3]}] }
theorem checked_484 : check cert_484 = true := by decide +kernel
def cert_485 : Certificate := {
 sourceExps := [5,1], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 6,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 4,.rscale 0 [-1]]},{imageRank := 3, operations := [.rswap 0 3,.rswap 1 3,.rswap 2 4]}] }
theorem checked_485 : check cert_485 = true := by decide +kernel
def cert_486 : Certificate := {
 sourceExps := [4], targetExps := [1],
 exponent := 4, variables := 1,
 input := [[[0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_486 : check cert_486 = true := by decide +kernel
def cert_487 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 1,
 input := [[[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_487 : check cert_487 = true := by decide +kernel
def cert_488 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 1,
 input := [[[0,0,1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_488 : check cert_488 = true := by decide +kernel
def cert_489 : Certificate := {
 sourceExps := [4], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_489 : check cert_489 = true := by decide +kernel
def cert_490 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_490 : check cert_490 = true := by decide +kernel
def cert_491 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_491 : check cert_491 = true := by decide +kernel
def cert_492 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,1,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,0,1,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_492 : check cert_492 = true := by decide +kernel
def cert_493 : Certificate := {
 sourceExps := [4], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_493 : check cert_493 = true := by decide +kernel
def cert_494 : Certificate := {
 sourceExps := [4], targetExps := [3,1],
 exponent := 4, variables := 3,
 input := [[[0,0,1,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_494 : check cert_494 = true := by decide +kernel
def cert_495 : Certificate := {
 sourceExps := [4], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_495 : check cert_495 = true := by decide +kernel
def cert_496 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_496 : check cert_496 = true := by decide +kernel
def cert_497 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,0,-1,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 2 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_497 : check cert_497 = true := by decide +kernel
def cert_498 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,1,0,0],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_498 : check cert_498 = true := by decide +kernel
def cert_499 : Certificate := {
 sourceExps := [4], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,1,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_499 : check cert_499 = true := by decide +kernel
def cert_500 : Certificate := {
 sourceExps := [4], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0]],
 valuations := [1],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_500 : check cert_500 = true := by decide +kernel
def cert_501 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0],.cadd 2 1 [0,1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_501 : check cert_501 = true := by decide +kernel
def cert_502 : Certificate := {
 sourceExps := [4], targetExps := [4,1],
 exponent := 4, variables := 3,
 input := [[[0,1,0,0],[0,0,0,0],[0,-1,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_502 : check cert_502 = true := by decide +kernel
def cert_503 : Certificate := {
 sourceExps := [4], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_503 : check cert_503 = true := by decide +kernel
def cert_504 : Certificate := {
 sourceExps := [4], targetExps := [4],
 exponent := 4, variables := 2,
 input := [[[0,1,0,0],[0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [1,0,0,0]],
 valuations := [1],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_504 : check cert_504 = true := by decide +kernel
def cert_505 : Certificate := {
 sourceExps := [4], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_505 : check cert_505 = true := by decide +kernel
def cert_506 : Certificate := {
 sourceExps := [4], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,1,0,0],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_506 : check cert_506 = true := by decide +kernel
def cert_507 : Certificate := {
 sourceExps := [4], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,1,0,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_507 : check cert_507 = true := by decide +kernel
def cert_508 : Certificate := {
 sourceExps := [4], targetExps := [4,2],
 exponent := 4, variables := 4,
 input := [[[0,1,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,-1,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0],.cadd 2 1 [0,1,0,0],.cadd 3 1 [0,-1,0,0]],
 valuations := [1,2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_508 : check cert_508 = true := by decide +kernel
def cert_509 : Certificate := {
 sourceExps := [4], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_509 : check cert_509 = true := by decide +kernel
def cert_510 : Certificate := {
 sourceExps := [4], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 2 1 [1,0,0,0,0],.cadd 3 1 [0,1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_510 : check cert_510 = true := by decide +kernel
def cert_511 : Certificate := {
 sourceExps := [4], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0],.cadd 4 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [-1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_511 : check cert_511 = true := by decide +kernel
def cert_512 : Certificate := {
 sourceExps := [4], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [-1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0,.rscale 0 [-1]]}] }
theorem checked_512 : check cert_512 = true := by decide +kernel
def cert_513 : Certificate := {
 sourceExps := [5,2], targetExps := [1],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_513 : check cert_513 = true := by decide +kernel
def cert_514 : Certificate := {
 sourceExps := [5,2], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_514 : check cert_514 = true := by decide +kernel
def cert_515 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_515 : check cert_515 = true := by decide +kernel
def cert_516 : Certificate := {
 sourceExps := [5,2], targetExps := [1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_516 : check cert_516 = true := by decide +kernel
def cert_517 : Certificate := {
 sourceExps := [5,2], targetExps := [2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_517 : check cert_517 = true := by decide +kernel
def cert_518 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_518 : check cert_518 = true := by decide +kernel
def cert_519 : Certificate := {
 sourceExps := [5,2], targetExps := [4],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_519 : check cert_519 = true := by decide +kernel
def cert_520 : Certificate := {
 sourceExps := [5,2], targetExps := [2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_520 : check cert_520 = true := by decide +kernel
def cert_521 : Certificate := {
 sourceExps := [5,2], targetExps := [3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_521 : check cert_521 = true := by decide +kernel
def cert_522 : Certificate := {
 sourceExps := [5,2], targetExps := [4,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_522 : check cert_522 = true := by decide +kernel
def cert_523 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_523 : check cert_523 = true := by decide +kernel
def cert_524 : Certificate := {
 sourceExps := [5,2], targetExps := [4,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_524 : check cert_524 = true := by decide +kernel
def cert_525 : Certificate := {
 sourceExps := [5,2], targetExps := [4],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_525 : check cert_525 = true := by decide +kernel
def cert_526 : Certificate := {
 sourceExps := [5,2], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_526 : check cert_526 = true := by decide +kernel
def cert_527 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 2 0 [0,0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_527 : check cert_527 = true := by decide +kernel
def cert_528 : Certificate := {
 sourceExps := [5,2], targetExps := [4,2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_528 : check cert_528 = true := by decide +kernel
def cert_529 : Certificate := {
 sourceExps := [5,2], targetExps := [4,1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,0,1,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 4 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_529 : check cert_529 = true := by decide +kernel
def cert_530 : Certificate := {
 sourceExps := [5,2], targetExps := [5,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_530 : check cert_530 = true := by decide +kernel
def cert_531 : Certificate := {
 sourceExps := [5,2], targetExps := [4],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_531 : check cert_531 = true := by decide +kernel
def cert_532 : Certificate := {
 sourceExps := [5,2], targetExps := [5,2],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_532 : check cert_532 = true := by decide +kernel
def cert_533 : Certificate := {
 sourceExps := [5,2], targetExps := [5],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 2 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_533 : check cert_533 = true := by decide +kernel
def cert_534 : Certificate := {
 sourceExps := [5,2], targetExps := [6],
 exponent := 6, variables := 3,
 input := [[[0,0,0,1,0,0],[0,0,0,0,0,1],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_534 : check cert_534 = true := by decide +kernel
def cert_535 : Certificate := {
 sourceExps := [5,2], targetExps := [4,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 1 0 [0,0,1,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_535 : check cert_535 = true := by decide +kernel
def cert_536 : Certificate := {
 sourceExps := [5,2], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 5 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_536 : check cert_536 = true := by decide +kernel
def cert_537 : Certificate := {
 sourceExps := [5,2], targetExps := [5,3],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 5 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_537 : check cert_537 = true := by decide +kernel
def cert_538 : Certificate := {
 sourceExps := [5,2], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 6,.rscale 1 [-1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 7 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 4,.rswap 1 1]}] }
theorem checked_538 : check cert_538 = true := by decide +kernel
def cert_539 : Certificate := {
 sourceExps := [5,2], targetExps := [5,3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,0,-1,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 6,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 7,.rscale 2 [-1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 2, operations := [.rswap 0 3,.rswap 1 3]}] }
theorem checked_539 : check cert_539 = true := by decide +kernel
def cert_540 : Certificate := {
 sourceExps := [5], targetExps := [1],
 exponent := 5, variables := 1,
 input := [[[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_540 : check cert_540 = true := by decide +kernel
def cert_541 : Certificate := {
 sourceExps := [5], targetExps := [2],
 exponent := 5, variables := 1,
 input := [[[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_541 : check cert_541 = true := by decide +kernel
def cert_542 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 1,
 input := [[[0,0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_542 : check cert_542 = true := by decide +kernel
def cert_543 : Certificate := {
 sourceExps := [5], targetExps := [1],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_543 : check cert_543 = true := by decide +kernel
def cert_544 : Certificate := {
 sourceExps := [5], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_544 : check cert_544 = true := by decide +kernel
def cert_545 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_545 : check cert_545 = true := by decide +kernel
def cert_546 : Certificate := {
 sourceExps := [5], targetExps := [4],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_546 : check cert_546 = true := by decide +kernel
def cert_547 : Certificate := {
 sourceExps := [5], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_547 : check cert_547 = true := by decide +kernel
def cert_548 : Certificate := {
 sourceExps := [5], targetExps := [3,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_548 : check cert_548 = true := by decide +kernel
def cert_549 : Certificate := {
 sourceExps := [5], targetExps := [4,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_549 : check cert_549 = true := by decide +kernel
def cert_550 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_550 : check cert_550 = true := by decide +kernel
def cert_551 : Certificate := {
 sourceExps := [5], targetExps := [4,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_551 : check cert_551 = true := by decide +kernel
def cert_552 : Certificate := {
 sourceExps := [5], targetExps := [4],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_552 : check cert_552 = true := by decide +kernel
def cert_553 : Certificate := {
 sourceExps := [5], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,1,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_553 : check cert_553 = true := by decide +kernel
def cert_554 : Certificate := {
 sourceExps := [5], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,0,1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_554 : check cert_554 = true := by decide +kernel
def cert_555 : Certificate := {
 sourceExps := [5], targetExps := [4,2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_555 : check cert_555 = true := by decide +kernel
def cert_556 : Certificate := {
 sourceExps := [5], targetExps := [4,1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,0,1,0,0],.cadd 2 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_556 : check cert_556 = true := by decide +kernel
def cert_557 : Certificate := {
 sourceExps := [5], targetExps := [5,1],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_557 : check cert_557 = true := by decide +kernel
def cert_558 : Certificate := {
 sourceExps := [5], targetExps := [4],
 exponent := 5, variables := 2,
 input := [[[0,0,0,1,0],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_558 : check cert_558 = true := by decide +kernel
def cert_559 : Certificate := {
 sourceExps := [5], targetExps := [5,2],
 exponent := 5, variables := 3,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_559 : check cert_559 = true := by decide +kernel
def cert_560 : Certificate := {
 sourceExps := [5], targetExps := [5],
 exponent := 5, variables := 2,
 input := [[[0,0,1,0,0],[0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [1,0,0,0,0]],
 valuations := [2],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_560 : check cert_560 = true := by decide +kernel
def cert_561 : Certificate := {
 sourceExps := [5], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,1,0,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_561 : check cert_561 = true := by decide +kernel
def cert_562 : Certificate := {
 sourceExps := [5], targetExps := [4,2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.radd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_562 : check cert_562 = true := by decide +kernel
def cert_563 : Certificate := {
 sourceExps := [5], targetExps := [5,2],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_563 : check cert_563 = true := by decide +kernel
def cert_564 : Certificate := {
 sourceExps := [5], targetExps := [5,3],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_564 : check cert_564 = true := by decide +kernel
def cert_565 : Certificate := {
 sourceExps := [5], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_565 : check cert_565 = true := by decide +kernel
def cert_566 : Certificate := {
 sourceExps := [5], targetExps := [5,3,1],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [-1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_566 : check cert_566 = true := by decide +kernel
def cert_567 : Certificate := {
 sourceExps := [6], targetExps := [1],
 exponent := 6, variables := 1,
 input := [[[0,0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_567 : check cert_567 = true := by decide +kernel
def cert_568 : Certificate := {
 sourceExps := [6], targetExps := [2],
 exponent := 6, variables := 1,
 input := [[[0,0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_568 : check cert_568 = true := by decide +kernel
def cert_569 : Certificate := {
 sourceExps := [6], targetExps := [3],
 exponent := 6, variables := 1,
 input := [[[0,0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_569 : check cert_569 = true := by decide +kernel
def cert_570 : Certificate := {
 sourceExps := [6], targetExps := [1],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_570 : check cert_570 = true := by decide +kernel
def cert_571 : Certificate := {
 sourceExps := [6], targetExps := [2],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_571 : check cert_571 = true := by decide +kernel
def cert_572 : Certificate := {
 sourceExps := [6], targetExps := [3],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_572 : check cert_572 = true := by decide +kernel
def cert_573 : Certificate := {
 sourceExps := [6], targetExps := [4],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_573 : check cert_573 = true := by decide +kernel
def cert_574 : Certificate := {
 sourceExps := [6], targetExps := [2],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_574 : check cert_574 = true := by decide +kernel
def cert_575 : Certificate := {
 sourceExps := [6], targetExps := [3,1],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_575 : check cert_575 = true := by decide +kernel
def cert_576 : Certificate := {
 sourceExps := [6], targetExps := [4,1],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,-1,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 2 0 [0,1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_576 : check cert_576 = true := by decide +kernel
def cert_577 : Certificate := {
 sourceExps := [6], targetExps := [3],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_577 : check cert_577 = true := by decide +kernel
def cert_578 : Certificate := {
 sourceExps := [6], targetExps := [4,2],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,-1,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 2 0 [0,1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_578 : check cert_578 = true := by decide +kernel
def cert_579 : Certificate := {
 sourceExps := [6], targetExps := [4],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0],.cadd 1 0 [0,1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_579 : check cert_579 = true := by decide +kernel
def cert_580 : Certificate := {
 sourceExps := [6], targetExps := [5],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,1,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_580 : check cert_580 = true := by decide +kernel
def cert_581 : Certificate := {
 sourceExps := [6], targetExps := [3],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_581 : check cert_581 = true := by decide +kernel
def cert_582 : Certificate := {
 sourceExps := [6], targetExps := [4,2],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,-1,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 2 0 [0,0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_582 : check cert_582 = true := by decide +kernel
def cert_583 : Certificate := {
 sourceExps := [6], targetExps := [4,1],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,-1,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,0,1,0,0,0],.cadd 2 0 [0,0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_583 : check cert_583 = true := by decide +kernel
def cert_584 : Certificate := {
 sourceExps := [6], targetExps := [5,1],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,-1,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,0,1,0,0,0],.cadd 2 0 [0,1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_584 : check cert_584 = true := by decide +kernel
def cert_585 : Certificate := {
 sourceExps := [6], targetExps := [4],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,0,1],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0],.cadd 1 0 [0,0,1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_585 : check cert_585 = true := by decide +kernel
def cert_586 : Certificate := {
 sourceExps := [6], targetExps := [5,2],
 exponent := 6, variables := 3,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,-1,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,0,1,0,0,0],.cadd 2 0 [0,1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_586 : check cert_586 = true := by decide +kernel
def cert_587 : Certificate := {
 sourceExps := [6], targetExps := [5],
 exponent := 6, variables := 2,
 input := [[[0,0,0,0,1,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [-1,0,0,0,0,0],.cadd 1 0 [0,1,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_587 : check cert_587 = true := by decide +kernel
def cert_588 : Certificate := {
 sourceExps := [6], targetExps := [6],
 exponent := 6, variables := 2,
 input := [[[0,0,0,1,0,0],[0,0,0,-1,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [1,0,0,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_588 : check cert_588 = true := by decide +kernel
def cert_589 : Certificate := {
 sourceExps := [6], targetExps := [4,2],
 exponent := 6, variables := 4,
 input := [[[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 2 0 [0,0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_589 : check cert_589 = true := by decide +kernel
def cert_590 : Certificate := {
 sourceExps := [6], targetExps := [5,2],
 exponent := 6, variables := 4,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 2 0 [0,1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0,0],.cadd 3 1 [-1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_590 : check cert_590 = true := by decide +kernel
def cert_591 : Certificate := {
 sourceExps := [6], targetExps := [5,3],
 exponent := 6, variables := 4,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 2 0 [0,1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [-1,0,0,0,0,0],.cadd 3 1 [-1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_591 : check cert_591 = true := by decide +kernel
def cert_592 : Certificate := {
 sourceExps := [6], targetExps := [5,3,1],
 exponent := 6, variables := 5,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0],[0,0,0,0,0,-1]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1],[0,0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.radd 2 0 [0,0,1,0,0,0],.cadd 3 0 [0,1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0,0],.cadd 4 1 [-1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_592 : check cert_592 = true := by decide +kernel
def cert_593 : Certificate := {
 sourceExps := [6], targetExps := [5,3,1],
 exponent := 6, variables := 5,
 input := [[[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,0],[0,0,0,0,1,0]],[[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [1,0,0,0,0,0],.radd 1 0 [0,1,0,0,0,0],.cadd 3 0 [0,-1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [1,0,0,0,0,0],.radd 2 1 [0,1,0,0,0,0],.cadd 3 1 [0,-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []}] }
theorem checked_593 : check cert_593 = true := by decide +kernel
def cert_594 : Certificate := {
 sourceExps := [4,2], targetExps := [1],
 exponent := 4, variables := 2,
 input := [[[0,0,0,0],[0,0,0,1]],[[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_594 : check cert_594 = true := by decide +kernel
def cert_595 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 2,
 input := [[[0,0,0,1],[0,0,1,0]],[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.radd 1 0 [0,-1,0,0],.cadd 1 0 [0,-1,0,0]],
 valuations := [2],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_595 : check cert_595 = true := by decide +kernel
def cert_596 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 2,
 input := [[[0,0,1,0],[0,0,1,0]],[[0,0,0,0],[0,0,0,1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_596 : check cert_596 = true := by decide +kernel
def cert_597 : Certificate := {
 sourceExps := [4,2], targetExps := [1],
 exponent := 4, variables := 4,
 input := [[[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_597 : check cert_597 = true := by decide +kernel
def cert_598 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 4,
 input := [[[0,0,0,1],[0,0,1,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.radd 1 0 [0,-1,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_598 : check cert_598 = true := by decide +kernel
def cert_599 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 4,
 input := [[[0,0,1,0],[0,0,1,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_599 : check cert_599 = true := by decide +kernel
def cert_600 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 4,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,0,1,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_600 : check cert_600 = true := by decide +kernel
def cert_601 : Certificate := {
 sourceExps := [4,2], targetExps := [2],
 exponent := 4, variables := 4,
 input := [[[0,0,0,1],[0,0,1,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0],.radd 1 0 [0,-1,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_601 : check cert_601 = true := by decide +kernel
def cert_602 : Certificate := {
 sourceExps := [4,2], targetExps := [3,1],
 exponent := 4, variables := 6,
 input := [[[0,0,1,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 5 1 [1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0],.cadd 4 2 [1,0,0,0]],
 valuations := [2,3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_602 : check cert_602 = true := by decide +kernel
def cert_603 : Certificate := {
 sourceExps := [4,2], targetExps := [4,1],
 exponent := 4, variables := 6,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 5 1 [1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0],.cadd 4 2 [1,0,0,0]],
 valuations := [1,3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_603 : check cert_603 = true := by decide +kernel
def cert_604 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 4,
 input := [[[0,0,1,0],[0,0,1,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [-1,0,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_604 : check cert_604 = true := by decide +kernel
def cert_605 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [0,1,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0],.radd 3 1 [0,-1,0,0],.cadd 2 1 [0,-1,0,0],.cadd 4 1 [0,1,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0],.cadd 5 2 [1,0,0,0]],
 valuations := [1,2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_605 : check cert_605 = true := by decide +kernel
def cert_606 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 4,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_606 : check cert_606 = true := by decide +kernel
def cert_607 : Certificate := {
 sourceExps := [4,2], targetExps := [5],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_607 : check cert_607 = true := by decide +kernel
def cert_608 : Certificate := {
 sourceExps := [4,2], targetExps := [3],
 exponent := 4, variables := 4,
 input := [[[0,0,1,0],[0,0,1,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0],.cadd 1 0 [0,1,0,0],.cadd 2 0 [0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_608 : check cert_608 = true := by decide +kernel
def cert_609 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 6,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,-1,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0],.radd 3 1 [0,-1,0,0],.cadd 2 1 [0,-1,0,0],.cadd 4 1 [1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0],.cadd 5 2 [1,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [1,0,0,0]],
 valuations := [1,2,3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_609 : check cert_609 = true := by decide +kernel
def cert_610 : Certificate := {
 sourceExps := [4,2], targetExps := [4,1],
 exponent := 4, variables := 6,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 5 1 [1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0],.cadd 4 2 [1,0,0,0]],
 valuations := [1,3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_610 : check cert_610 = true := by decide +kernel
def cert_611 : Certificate := {
 sourceExps := [4,2], targetExps := [5,1],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_611 : check cert_611 = true := by decide +kernel
def cert_612 : Certificate := {
 sourceExps := [4,2], targetExps := [4],
 exponent := 4, variables := 4,
 input := [[[0,1,0,0],[0,0,1,0],[0,-1,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 2 0 [1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0],.cadd 3 1 [1,0,0,0]],
 valuations := [1,3],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_612 : check cert_612 = true := by decide +kernel
def cert_613 : Certificate := {
 sourceExps := [4,2], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 4 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_613 : check cert_613 = true := by decide +kernel
def cert_614 : Certificate := {
 sourceExps := [4,2], targetExps := [5],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_614 : check cert_614 = true := by decide +kernel
def cert_615 : Certificate := {
 sourceExps := [4,2], targetExps := [6],
 exponent := 6, variables := 4,
 input := [[[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0,0],.cadd 3 1 [1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_615 : check cert_615 = true := by decide +kernel
def cert_616 : Certificate := {
 sourceExps := [4,2], targetExps := [4,2],
 exponent := 4, variables := 8,
 input := [[[0,1,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0],[0,-1,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1],[0,0,0,0],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,-1,0],[0,0,0,0],[0,0,0,-1],[0,0,0,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0],.cadd 1 0 [0,-1,0,0],.cadd 4 0 [1,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0],.radd 3 1 [0,-1,0,0],.cadd 2 1 [0,-1,0,0],.cadd 4 1 [1,0,0,0],.cadd 6 1 [0,1,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0],.cadd 5 2 [1,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [1,0,0,0],.cadd 7 3 [1,0,0,0]],
 valuations := [1,2,3,3],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 3]}] }
theorem checked_616 : check cert_616 = true := by decide +kernel
def cert_617 : Certificate := {
 sourceExps := [4,2], targetExps := [5,2],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 3]}] }
theorem checked_617 : check cert_617 = true := by decide +kernel
def cert_618 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.rscale 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 3]}] }
theorem checked_618 : check cert_618 = true := by decide +kernel
def cert_619 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3,1],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [0,1,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0],.rswap 3 3,.rscale 3 [1,0,0,0,0],.cadd 9 3 [1,0,0,0,0],.rswap 4 4,.cswap 4 5,.rscale 4 [1,0,0,0,0],.cadd 6 4 [1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 4]}] }
theorem checked_619 : check cert_619 = true := by decide +kernel
def cert_620 : Certificate := {
 sourceExps := [4,2], targetExps := [5,3,1],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 2,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [-1,0,0,0,0],.rswap 2 2,.rscale 2 [1,0,0,0,0],.cadd 7 2 [-1,0,0,0,0],.rswap 3 3,.rscale 3 [1,0,0,0,0],.cadd 9 3 [-1,0,0,0,0],.rswap 4 4,.cswap 4 5,.rscale 4 [1,0,0,0,0],.cadd 8 4 [1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 2,.rscale 0 [-1],.rswap 1 4,.rscale 1 [-1]]}] }
theorem checked_620 : check cert_620 = true := by decide +kernel
def cert_621 : Certificate := {
 sourceExps := [5,2], targetExps := [1],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_621 : check cert_621 = true := by decide +kernel
def cert_622 : Certificate := {
 sourceExps := [5,2], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_622 : check cert_622 = true := by decide +kernel
def cert_623 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_623 : check cert_623 = true := by decide +kernel
def cert_624 : Certificate := {
 sourceExps := [5,2], targetExps := [1],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_624 : check cert_624 = true := by decide +kernel
def cert_625 : Certificate := {
 sourceExps := [5,2], targetExps := [2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_625 : check cert_625 = true := by decide +kernel
def cert_626 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_626 : check cert_626 = true := by decide +kernel
def cert_627 : Certificate := {
 sourceExps := [5,2], targetExps := [4],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_627 : check cert_627 = true := by decide +kernel
def cert_628 : Certificate := {
 sourceExps := [5,2], targetExps := [2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_628 : check cert_628 = true := by decide +kernel
def cert_629 : Certificate := {
 sourceExps := [5,2], targetExps := [3,1],
 exponent := 5, variables := 6,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_629 : check cert_629 = true := by decide +kernel
def cert_630 : Certificate := {
 sourceExps := [5,2], targetExps := [4,1],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_630 : check cert_630 = true := by decide +kernel
def cert_631 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_631 : check cert_631 = true := by decide +kernel
def cert_632 : Certificate := {
 sourceExps := [5,2], targetExps := [4,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 4 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0]],
 valuations := [3,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_632 : check cert_632 = true := by decide +kernel
def cert_633 : Certificate := {
 sourceExps := [5,2], targetExps := [4],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_633 : check cert_633 = true := by decide +kernel
def cert_634 : Certificate := {
 sourceExps := [5,2], targetExps := [5],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_634 : check cert_634 = true := by decide +kernel
def cert_635 : Certificate := {
 sourceExps := [5,2], targetExps := [3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_635 : check cert_635 = true := by decide +kernel
def cert_636 : Certificate := {
 sourceExps := [5,2], targetExps := [4,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_636 : check cert_636 = true := by decide +kernel
def cert_637 : Certificate := {
 sourceExps := [5,2], targetExps := [4,1],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,0,1,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_637 : check cert_637 = true := by decide +kernel
def cert_638 : Certificate := {
 sourceExps := [5,2], targetExps := [5,1],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_638 : check cert_638 = true := by decide +kernel
def cert_639 : Certificate := {
 sourceExps := [5,2], targetExps := [4],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_639 : check cert_639 = true := by decide +kernel
def cert_640 : Certificate := {
 sourceExps := [5,2], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 4 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_640 : check cert_640 = true := by decide +kernel
def cert_641 : Certificate := {
 sourceExps := [5,2], targetExps := [5],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_641 : check cert_641 = true := by decide +kernel
def cert_642 : Certificate := {
 sourceExps := [5,2], targetExps := [6],
 exponent := 6, variables := 4,
 input := [[[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0,0],.cadd 3 1 [1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_642 : check cert_642 = true := by decide +kernel
def cert_643 : Certificate := {
 sourceExps := [5,2], targetExps := [4,2],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 4 1 [0,1,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 7,.rscale 3 [-1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_643 : check cert_643 = true := by decide +kernel
def cert_644 : Certificate := {
 sourceExps := [5,2], targetExps := [5,2],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 3]}] }
theorem checked_644 : check cert_644 = true := by decide +kernel
def cert_645 : Certificate := {
 sourceExps := [5,2], targetExps := [5,3],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 3]}] }
theorem checked_645 : check cert_645 = true := by decide +kernel
def cert_646 : Certificate := {
 sourceExps := [5,2], targetExps := [5,3,1],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 6,.rscale 3 [1,0,0,0,0],.radd 4 3 [1,0,0,0,0],.cadd 9 3 [1,0,0,0,0],.rswap 4 4,.cswap 4 5,.rscale 4 [1,0,0,0,0],.cadd 9 4 [1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 4]}] }
theorem checked_646 : check cert_646 = true := by decide +kernel
def cert_647 : Certificate := {
 sourceExps := [5,2], targetExps := [5,3,1],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 7 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 6,.rscale 3 [1,0,0,0,0],.cadd 8 3 [1,0,0,0,0],.cadd 9 3 [-1,0,0,0,0],.rswap 4 4,.cswap 4 5,.rscale 4 [1,0,0,0,0],.cadd 8 4 [1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1],.radd 4 0 [-1]]},{imageRank := 2, operations := [.rswap 0 2,.rscale 0 [-1],.rswap 1 4,.rscale 1 [-1]]}] }
theorem checked_647 : check cert_647 = true := by decide +kernel
def cert_648 : Certificate := {
 sourceExps := [5,3], targetExps := [1],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [],
 valuations := [],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_648 : check cert_648 = true := by decide +kernel
def cert_649 : Certificate := {
 sourceExps := [5,3], targetExps := [2],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_649 : check cert_649 = true := by decide +kernel
def cert_650 : Certificate := {
 sourceExps := [5,3], targetExps := [3],
 exponent := 5, variables := 2,
 input := [[[0,0,0,0,1],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_650 : check cert_650 = true := by decide +kernel
def cert_651 : Certificate := {
 sourceExps := [5,3], targetExps := [1],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_651 : check cert_651 = true := by decide +kernel
def cert_652 : Certificate := {
 sourceExps := [5,3], targetExps := [2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_652 : check cert_652 = true := by decide +kernel
def cert_653 : Certificate := {
 sourceExps := [5,3], targetExps := [3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_653 : check cert_653 = true := by decide +kernel
def cert_654 : Certificate := {
 sourceExps := [5,3], targetExps := [4],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_654 : check cert_654 = true := by decide +kernel
def cert_655 : Certificate := {
 sourceExps := [5,3], targetExps := [2],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_655 : check cert_655 = true := by decide +kernel
def cert_656 : Certificate := {
 sourceExps := [5,3], targetExps := [3,1],
 exponent := 5, variables := 6,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [-1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_656 : check cert_656 = true := by decide +kernel
def cert_657 : Certificate := {
 sourceExps := [5,3], targetExps := [4,1],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [-1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_657 : check cert_657 = true := by decide +kernel
def cert_658 : Certificate := {
 sourceExps := [5,3], targetExps := [3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_658 : check cert_658 = true := by decide +kernel
def cert_659 : Certificate := {
 sourceExps := [5,3], targetExps := [4,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_659 : check cert_659 = true := by decide +kernel
def cert_660 : Certificate := {
 sourceExps := [5,3], targetExps := [4],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_660 : check cert_660 = true := by decide +kernel
def cert_661 : Certificate := {
 sourceExps := [5,3], targetExps := [5],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_661 : check cert_661 = true := by decide +kernel
def cert_662 : Certificate := {
 sourceExps := [5,3], targetExps := [3],
 exponent := 5, variables := 4,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_662 : check cert_662 = true := by decide +kernel
def cert_663 : Certificate := {
 sourceExps := [5,3], targetExps := [4,2],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_663 : check cert_663 = true := by decide +kernel
def cert_664 : Certificate := {
 sourceExps := [5,3], targetExps := [4,1],
 exponent := 5, variables := 6,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,0,1,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3]}] }
theorem checked_664 : check cert_664 = true := by decide +kernel
def cert_665 : Certificate := {
 sourceExps := [5,3], targetExps := [5,1],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [-1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_665 : check cert_665 = true := by decide +kernel
def cert_666 : Certificate := {
 sourceExps := [5,3], targetExps := [4],
 exponent := 5, variables := 4,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_666 : check cert_666 = true := by decide +kernel
def cert_667 : Certificate := {
 sourceExps := [5,3], targetExps := [5,2],
 exponent := 5, variables := 6,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_667 : check cert_667 = true := by decide +kernel
def cert_668 : Certificate := {
 sourceExps := [5,3], targetExps := [5],
 exponent := 5, variables := 4,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_668 : check cert_668 = true := by decide +kernel
def cert_669 : Certificate := {
 sourceExps := [5,3], targetExps := [6],
 exponent := 6, variables := 4,
 input := [[[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [1,0,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0,0],.cadd 3 1 [1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 1, operations := [.rswap 0 0]},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_669 : check cert_669 = true := by decide +kernel
def cert_670 : Certificate := {
 sourceExps := [5,3], targetExps := [4,2],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 4,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 4 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 5 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 4 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 7,.rscale 3 [-1,0,0,0,0]],
 valuations := [2,4,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_670 : check cert_670 = true := by decide +kernel
def cert_671 : Certificate := {
 sourceExps := [5,3], targetExps := [5,2],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 3 1 [0,1,0,0,0],.cadd 6 1 [0,-1,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 7,.rscale 3 [-1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_671 : check cert_671 = true := by decide +kernel
def cert_672 : Certificate := {
 sourceExps := [5,3], targetExps := [5,3],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 4 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 4 1 [1,0,0,0,0],.cadd 6 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 5 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 3]}] }
theorem checked_672 : check cert_672 = true := by decide +kernel
def cert_673 : Certificate := {
 sourceExps := [5,3], targetExps := [5,3,1],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 6,.rscale 3 [1,0,0,0,0],.radd 4 3 [1,0,0,0,0],.cadd 9 3 [1,0,0,0,0],.rswap 4 4,.cswap 4 9,.rscale 4 [-1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_673 : check cert_673 = true := by decide +kernel
def cert_674 : Certificate := {
 sourceExps := [5,3], targetExps := [5,3,1],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 2,.cswap 1 3,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 2 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 3,.rscale 2 [1,0,0,0,0],.cadd 7 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 6,.rscale 3 [1,0,0,0,0],.cadd 8 3 [1,0,0,0,0],.cadd 9 3 [-1,0,0,0,0],.rswap 4 4,.cswap 4 8,.rscale 4 [-1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 2,.rscale 0 [-1],.rswap 1 4,.rscale 1 [-1]]}] }
theorem checked_674 : check cert_674 = true := by decide +kernel
def cert_675 : Certificate := {
 sourceExps := [5,3,1], targetExps := [1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_675 : check cert_675 = true := by decide +kernel
def cert_676 : Certificate := {
 sourceExps := [5,3,1], targetExps := [2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [-1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_676 : check cert_676 = true := by decide +kernel
def cert_677 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,-1,0,0,0]],
 valuations := [3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_677 : check cert_677 = true := by decide +kernel
def cert_678 : Certificate := {
 sourceExps := [5,3,1], targetExps := [1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 2,.rscale 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1]}] }
theorem checked_678 : check cert_678 = true := by decide +kernel
def cert_679 : Certificate := {
 sourceExps := [5,3,1], targetExps := [2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.cadd 2 0 [-1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_679 : check cert_679 = true := by decide +kernel
def cert_680 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 3 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_680 : check cert_680 = true := by decide +kernel
def cert_681 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 3 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_681 : check cert_681 = true := by decide +kernel
def cert_682 : Certificate := {
 sourceExps := [5,3,1], targetExps := [2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_682 : check cert_682 = true := by decide +kernel
def cert_683 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 6,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 4]}] }
theorem checked_683 : check cert_683 = true := by decide +kernel
def cert_684 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 3]}] }
theorem checked_684 : check cert_684 = true := by decide +kernel
def cert_685 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [0,-1,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_685 : check cert_685 = true := by decide +kernel
def cert_686 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,2],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 5 2 [-1,0,0,0,0],.cadd 6 2 [1,0,0,0,0]],
 valuations := [3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_686 : check cert_686 = true := by decide +kernel
def cert_687 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [-1,0,0,0,0],.cadd 2 0 [0,-1,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_687 : check cert_687 = true := by decide +kernel
def cert_688 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 3 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_688 : check cert_688 = true := by decide +kernel
def cert_689 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.cadd 3 0 [0,0,1,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_689 : check cert_689 = true := by decide +kernel
def cert_690 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,2],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 6,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.cadd 6 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 5 2 [-1,0,0,0,0],.cadd 6 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_690 : check cert_690 = true := by decide +kernel
def cert_691 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 6,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,0,1,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.cadd 6 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_691 : check cert_691 = true := by decide +kernel
def cert_692 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,1],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 5,.rscale 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 3]}] }
theorem checked_692 : check cert_692 = true := by decide +kernel
def cert_693 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4],
 exponent := 5, variables := 5,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.cadd 3 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_693 : check cert_693 = true := by decide +kernel
def cert_694 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,2],
 exponent := 5, variables := 8,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 5 2 [-1,0,0,0,0],.cadd 6 2 [1,0,0,0,0]],
 valuations := [2,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 1, operations := [.rswap 0 4]},{imageRank := 2, operations := [.rswap 0 1,.rswap 1 2]}] }
theorem checked_694 : check cert_694 = true := by decide +kernel
def cert_695 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5],
 exponent := 5, variables := 5,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [2,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_695 : check cert_695 = true := by decide +kernel
def cert_696 : Certificate := {
 sourceExps := [5,3,1], targetExps := [6],
 exponent := 6, variables := 5,
 input := [[[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,0,0,1],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0,0],.cadd 1 0 [0,-1,0,0,0,0],.cadd 2 0 [0,0,-1,0,0,0],.cadd 3 0 [1,0,0,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0,0],.cadd 4 1 [1,0,0,0,0,0]],
 valuations := [3,5],
 projections := [{imageRank := 1, operations := [.rswap 0 1]},{imageRank := 1, operations := [.rswap 0 2]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_696 : check cert_696 = true := by decide +kernel
def cert_697 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,2],
 exponent := 5, variables := 10,
 input := [[[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 6,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 2 0 [0,0,1,0,0],.cadd 6 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [1,0,0,0,0],.radd 2 1 [1,0,0,0,0],.cadd 7 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 5 2 [-1,0,0,0,0],.cadd 6 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0],.cadd 8 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 9,.rscale 3 [-1,0,0,0,0]],
 valuations := [2,4,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_697 : check cert_697 = true := by decide +kernel
def cert_698 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,2],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 6,.rscale 1 [-1,0,0,0,0],.cadd 4 1 [0,1,0,0,0],.cadd 5 1 [0,1,0,0,0],.cadd 8 1 [0,-1,0,0,0],.rswap 2 2,.cswap 2 6,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 9,.rscale 3 [-1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_698 : check cert_698 = true := by decide +kernel
def cert_699 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,3],
 exponent := 5, variables := 10,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 5 1 [0,-1,0,0,0],.cadd 6 1 [1,0,0,0,0],.cadd 8 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 7 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 6,.rscale 3 [1,0,0,0,0],.cadd 9 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 5]},{imageRank := 2, operations := [.rswap 0 3,.rswap 1 5]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_699 : check cert_699 = true := by decide +kernel
def cert_700 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,3,1],
 exponent := 5, variables := 13,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 9 0 [1,0,0,0,0],.rswap 1 2,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 5 1 [0,-1,0,0,0],.cadd 9 1 [1,0,0,0,0],.cadd 11 1 [0,1,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 10 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 9,.rscale 3 [1,0,0,0,0],.radd 4 3 [1,0,0,0,0],.cadd 12 3 [1,0,0,0,0],.rswap 4 4,.cswap 4 8,.rscale 4 [1,0,0,0,0],.cadd 12 4 [1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 7]},{imageRank := 2, operations := [.rswap 0 5,.rswap 1 7]},{imageRank := 3, operations := [.rswap 0 3,.rswap 1 3,.rswap 2 7]}] }
theorem checked_700 : check cert_700 = true := by decide +kernel
def cert_701 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,3,1],
 exponent := 5, variables := 13,
 input := [[[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [1,0,0,0,0],.cadd 1 0 [0,-1,0,0,0],.cadd 2 0 [0,0,-1,0,0],.cadd 9 0 [-1,0,0,0,0],.rswap 1 2,.cswap 1 4,.rscale 1 [1,0,0,0,0],.radd 3 1 [0,-1,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 5 1 [0,-1,0,0,0],.cadd 9 1 [1,0,0,0,0],.cadd 11 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.cadd 10 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 9,.rscale 3 [1,0,0,0,0],.cadd 11 3 [1,0,0,0,0],.cadd 12 3 [-1,0,0,0,0],.rswap 4 4,.cswap 4 8,.rscale 4 [1,0,0,0,0],.cadd 11 4 [1,0,0,0,0]],
 valuations := [2,3,4,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 6,.rscale 0 [-1],.radd 7 0 [-1]]},{imageRank := 2, operations := [.rswap 0 5,.rscale 0 [-1],.rswap 1 7,.rscale 1 [-1]]},{imageRank := 3, operations := [.rswap 0 3,.rswap 1 3,.rswap 2 6]}] }
theorem checked_701 : check cert_701 = true := by decide +kernel
def cert_702 : Certificate := {
 sourceExps := [5,3,1], targetExps := [1],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1]]],
 operations := [.rswap 0 1,.cswap 0 2,.rscale 0 [1,0,0,0,0]],
 valuations := [4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_702 : check cert_702 = true := by decide +kernel
def cert_703 : Certificate := {
 sourceExps := [5,3,1], targetExps := [2],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 0, operations := []}] }
theorem checked_703 : check cert_703 = true := by decide +kernel
def cert_704 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 3,
 input := [[[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_704 : check cert_704 = true := by decide +kernel
def cert_705 : Certificate := {
 sourceExps := [5,3,1], targetExps := [1],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_705 : check cert_705 = true := by decide +kernel
def cert_706 : Certificate := {
 sourceExps := [5,3,1], targetExps := [2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [1,0,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 2,.rscale 1 [1,0,0,0,0],.cadd 3 1 [1,0,0,0,0],.cadd 4 1 [1,0,0,0,0]],
 valuations := [4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 1,.radd 2 0 [-1]]}] }
theorem checked_706 : check cert_706 = true := by decide +kernel
def cert_707 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 3 0 [0,1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [1,0,0,0,0],.cadd 3 1 [-1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_707 : check cert_707 = true := by decide +kernel
def cert_708 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4],
 exponent := 5, variables := 5,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [1,0,0,0,0],.cadd 3 0 [0,-1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [0,-1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_708 : check cert_708 = true := by decide +kernel
def cert_709 : Certificate := {
 sourceExps := [5,3,1], targetExps := [2],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.rswap 1 1,.cswap 1 4,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [0,-1,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_709 : check cert_709 = true := by decide +kernel
def cert_710 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 6,.rscale 1 [-1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 6 1 [0,-1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 7,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0]],
 valuations := [3,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3]}] }
theorem checked_710 : check cert_710 = true := by decide +kernel
def cert_711 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [1,0,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 6,.rscale 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [3,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 3]}] }
theorem checked_711 : check cert_711 = true := by decide +kernel
def cert_712 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 1,.rscale 0 [1,0,0,0,0],.radd 1 0 [1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 3 0 [1,0,0,0,0],.rswap 1 1,.cswap 1 3,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 3 1 [0,-1,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_712 : check cert_712 = true := by decide +kernel
def cert_713 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,2],
 exponent := 5, variables := 8,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [1,0,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0],.cadd 6 3 [1,0,0,0,0],.cadd 7 3 [1,0,0,0,0]],
 valuations := [3,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 2,.radd 3 1 [-1]]}] }
theorem checked_713 : check cert_713 = true := by decide +kernel
def cert_714 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4],
 exponent := 5, variables := 5,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_714 : check cert_714 = true := by decide +kernel
def cert_715 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5],
 exponent := 5, variables := 5,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 3 0 [0,-1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_715 : check cert_715 = true := by decide +kernel
def cert_716 : Certificate := {
 sourceExps := [5,3,1], targetExps := [3],
 exponent := 5, variables := 5,
 input := [[[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 3 0 [0,0,-1,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_716 : check cert_716 = true := by decide +kernel
def cert_717 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,2],
 exponent := 5, variables := 8,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 6,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [0,-1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 6 2 [-1,0,0,0,0],.cadd 7 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0],.cadd 6 3 [-1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 2,.rscale 1 [-1]]}] }
theorem checked_717 : check cert_717 = true := by decide +kernel
def cert_718 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,1],
 exponent := 5, variables := 8,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.cswap 0 6,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,0,1,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [0,-1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 3,.cswap 2 5,.rscale 2 [1,0,0,0,0]],
 valuations := [2,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 4,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_718 : check cert_718 = true := by decide +kernel
def cert_719 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,1],
 exponent := 5, variables := 8,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 6,.rscale 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 2]}] }
theorem checked_719 : check cert_719 = true := by decide +kernel
def cert_720 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4],
 exponent := 5, variables := 5,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.cswap 0 3,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 3 0 [0,-1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_720 : check cert_720 = true := by decide +kernel
def cert_721 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,2],
 exponent := 5, variables := 8,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 6 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0],.cadd 6 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 2]}] }
theorem checked_721 : check cert_721 = true := by decide +kernel
def cert_722 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5],
 exponent := 5, variables := 5,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 3 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 4 1 [-1,0,0,0,0]],
 valuations := [2,3],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_722 : check cert_722 = true := by decide +kernel
def cert_723 : Certificate := {
 sourceExps := [5,3,1], targetExps := [6],
 exponent := 6, variables := 5,
 input := [[[0,0,0,-1,0,0],[0,0,0,0,1,0],[0,0,0,0,0,0],[0,0,0,-1,0,0],[0,0,0,0,0,0]],[[0,0,0,0,0,0],[0,0,0,0,-1,0],[0,0,0,0,0,1],[0,0,0,0,0,0],[0,0,0,0,-1,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0,0],.cadd 1 0 [0,1,0,0,0,0],.cadd 3 0 [-1,0,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0,0],.cadd 2 1 [0,1,0,0,0,0],.cadd 4 1 [-1,0,0,0,0,0]],
 valuations := [3,4],
 projections := [{imageRank := 1, operations := [.rswap 0 1,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 2,.rscale 0 [-1]]},{imageRank := 1, operations := [.rswap 0 0]}] }
theorem checked_723 : check cert_723 = true := by decide +kernel
def cert_724 : Certificate := {
 sourceExps := [5,3,1], targetExps := [4,2],
 exponent := 5, variables := 10,
 input := [[[0,0,0,-1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.cswap 0 6,.rscale 0 [-1,0,0,0,0],.radd 2 0 [0,1,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [0,-1,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.radd 2 1 [0,1,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 6 2 [-1,0,0,0,0],.cadd 7 2 [-1,0,0,0,0],.cadd 8 2 [1,0,0,0,0],.rswap 3 3,.cswap 3 5,.rscale 3 [1,0,0,0,0],.cadd 6 3 [-1,0,0,0,0],.cadd 8 3 [1,0,0,0,0],.cadd 9 3 [1,0,0,0,0]],
 valuations := [2,3,4,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 2,.rscale 1 [-1],.radd 4 1 [-1],.radd 5 1 [-1]]}] }
theorem checked_724 : check cert_724 = true := by decide +kernel
def cert_725 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,2],
 exponent := 5, variables := 10,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 6,.rscale 2 [-1,0,0,0,0],.cadd 4 2 [0,1,0,0,0],.cadd 8 2 [0,-1,0,0,0],.rswap 3 3,.cswap 3 4,.rscale 3 [-1,0,0,0,0],.cadd 5 3 [1,0,0,0,0],.cadd 7 3 [-1,0,0,0,0],.cadd 9 3 [-1,0,0,0,0]],
 valuations := [2,3,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 2,.rswap 1 1]}] }
theorem checked_725 : check cert_725 = true := by decide +kernel
def cert_726 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,3],
 exponent := 5, variables := 10,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 6 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 7 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 3 2 [0,1,0,0,0],.cadd 6 2 [1,0,0,0,0],.cadd 8 2 [0,1,0,0,0],.rswap 3 3,.cswap 3 6,.rscale 3 [-1,0,0,0,0],.cadd 5 3 [0,1,0,0,0],.cadd 6 3 [0,-1,0,0,0],.cadd 7 3 [0,-1,0,0,0],.cadd 8 3 [0,-1,0,0,0],.cadd 9 3 [0,-1,0,0,0]],
 valuations := [2,3,3,3],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 3,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 0,.rswap 1 1]}] }
theorem checked_726 : check cert_726 = true := by decide +kernel
def cert_727 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,3,1],
 exponent := 5, variables := 13,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,-1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,-1]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 9 0 [-1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 10 1 [-1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 3 2 [0,1,0,0,0],.cadd 9 2 [1,0,0,0,0],.cadd 11 2 [0,1,0,0,0],.rswap 3 3,.cswap 3 9,.rscale 3 [-1,0,0,0,0],.radd 4 3 [0,1,0,0,0],.cadd 5 3 [0,1,0,0,0],.cadd 9 3 [0,-1,0,0,0],.cadd 10 3 [0,-1,0,0,0],.cadd 11 3 [0,-1,0,0,0],.cadd 12 3 [0,-1,0,0,0],.rswap 4 5,.cswap 4 8,.rscale 4 [1,0,0,0,0]],
 valuations := [2,3,3,3,4],
 projections := [{imageRank := 0, operations := []},{imageRank := 1, operations := [.rswap 0 5,.rscale 0 [-1]]},{imageRank := 2, operations := [.rswap 0 3,.rswap 1 3]}] }
theorem checked_727 : check cert_727 = true := by decide +kernel
def cert_728 : Certificate := {
 sourceExps := [5,3,1], targetExps := [5,3,1],
 exponent := 5, variables := 13,
 input := [[[0,0,-1,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,1,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,-1,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0],[0,0,0,1,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1],[0,0,0,0,0]],[[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,-1]]],
 operations := [.rswap 0 0,.rscale 0 [-1,0,0,0,0],.cadd 1 0 [0,1,0,0,0],.cadd 9 0 [1,0,0,0,0],.rswap 1 1,.rscale 1 [-1,0,0,0,0],.cadd 2 1 [0,1,0,0,0],.cadd 10 1 [1,0,0,0,0],.rswap 2 2,.cswap 2 4,.rscale 2 [1,0,0,0,0],.radd 3 2 [1,0,0,0,0],.cadd 3 2 [0,1,0,0,0],.cadd 9 2 [1,0,0,0,0],.cadd 11 2 [-1,0,0,0,0],.rswap 3 3,.cswap 3 9,.rscale 3 [-1,0,0,0,0],.cadd 5 3 [0,1,0,0,0],.cadd 9 3 [0,-1,0,0,0],.cadd 10 3 [0,-1,0,0,0],.cadd 11 3 [1,0,0,0,0],.cadd 12 3 [1,0,0,0,0],.rswap 4 4,.cswap 4 11,.rscale 4 [-1,0,0,0,0],.rswap 5 5,.cswap 5 8,.rscale 5 [1,0,0,0,0],.cadd 12 5 [1,0,0,0,0]],
 valuations := [2,3,3,3,4,4],
 projections := [{imageRank := 1, operations := [.rswap 0 6]},{imageRank := 2, operations := [.rswap 0 4,.rswap 1 6]},{imageRank := 3, operations := [.rswap 0 5,.rswap 1 2,.rswap 2 6]}] }
theorem checked_728 : check cert_728 = true := by decide +kernel
def allCertificates : List Certificate := [cert_000,cert_001,cert_002,cert_003,cert_004,cert_005,cert_006,cert_007,cert_008,cert_009,cert_010,cert_011,cert_012,cert_013,cert_014,cert_015,cert_016,cert_017,cert_018,cert_019,cert_020,cert_021,cert_022,cert_023,cert_024,cert_025,cert_026,cert_027,cert_028,cert_029,cert_030,cert_031,cert_032,cert_033,cert_034,cert_035,cert_036,cert_037,cert_038,cert_039,cert_040,cert_041,cert_042,cert_043,cert_044,cert_045,cert_046,cert_047,cert_048,cert_049,cert_050,cert_051,cert_052,cert_053,cert_054,cert_055,cert_056,cert_057,cert_058,cert_059,cert_060,cert_061,cert_062,cert_063,cert_064,cert_065,cert_066,cert_067,cert_068,cert_069,cert_070,cert_071,cert_072,cert_073,cert_074,cert_075,cert_076,cert_077,cert_078,cert_079,cert_080,cert_081,cert_082,cert_083,cert_084,cert_085,cert_086,cert_087,cert_088,cert_089,cert_090,cert_091,cert_092,cert_093,cert_094,cert_095,cert_096,cert_097,cert_098,cert_099,cert_100,cert_101,cert_102,cert_103,cert_104,cert_105,cert_106,cert_107,cert_108,cert_109,cert_110,cert_111,cert_112,cert_113,cert_114,cert_115,cert_116,cert_117,cert_118,cert_119,cert_120,cert_121,cert_122,cert_123,cert_124,cert_125,cert_126,cert_127,cert_128,cert_129,cert_130,cert_131,cert_132,cert_133,cert_134,cert_135,cert_136,cert_137,cert_138,cert_139,cert_140,cert_141,cert_142,cert_143,cert_144,cert_145,cert_146,cert_147,cert_148,cert_149,cert_150,cert_151,cert_152,cert_153,cert_154,cert_155,cert_156,cert_157,cert_158,cert_159,cert_160,cert_161,cert_162,cert_163,cert_164,cert_165,cert_166,cert_167,cert_168,cert_169,cert_170,cert_171,cert_172,cert_173,cert_174,cert_175,cert_176,cert_177,cert_178,cert_179,cert_180,cert_181,cert_182,cert_183,cert_184,cert_185,cert_186,cert_187,cert_188,cert_189,cert_190,cert_191,cert_192,cert_193,cert_194,cert_195,cert_196,cert_197,cert_198,cert_199,cert_200,cert_201,cert_202,cert_203,cert_204,cert_205,cert_206,cert_207,cert_208,cert_209,cert_210,cert_211,cert_212,cert_213,cert_214,cert_215,cert_216,cert_217,cert_218,cert_219,cert_220,cert_221,cert_222,cert_223,cert_224,cert_225,cert_226,cert_227,cert_228,cert_229,cert_230,cert_231,cert_232,cert_233,cert_234,cert_235,cert_236,cert_237,cert_238,cert_239,cert_240,cert_241,cert_242,cert_243,cert_244,cert_245,cert_246,cert_247,cert_248,cert_249,cert_250,cert_251,cert_252,cert_253,cert_254,cert_255,cert_256,cert_257,cert_258,cert_259,cert_260,cert_261,cert_262,cert_263,cert_264,cert_265,cert_266,cert_267,cert_268,cert_269,cert_270,cert_271,cert_272,cert_273,cert_274,cert_275,cert_276,cert_277,cert_278,cert_279,cert_280,cert_281,cert_282,cert_283,cert_284,cert_285,cert_286,cert_287,cert_288,cert_289,cert_290,cert_291,cert_292,cert_293,cert_294,cert_295,cert_296,cert_297,cert_298,cert_299,cert_300,cert_301,cert_302,cert_303,cert_304,cert_305,cert_306,cert_307,cert_308,cert_309,cert_310,cert_311,cert_312,cert_313,cert_314,cert_315,cert_316,cert_317,cert_318,cert_319,cert_320,cert_321,cert_322,cert_323,cert_324,cert_325,cert_326,cert_327,cert_328,cert_329,cert_330,cert_331,cert_332,cert_333,cert_334,cert_335,cert_336,cert_337,cert_338,cert_339,cert_340,cert_341,cert_342,cert_343,cert_344,cert_345,cert_346,cert_347,cert_348,cert_349,cert_350,cert_351,cert_352,cert_353,cert_354,cert_355,cert_356,cert_357,cert_358,cert_359,cert_360,cert_361,cert_362,cert_363,cert_364,cert_365,cert_366,cert_367,cert_368,cert_369,cert_370,cert_371,cert_372,cert_373,cert_374,cert_375,cert_376,cert_377,cert_378,cert_379,cert_380,cert_381,cert_382,cert_383,cert_384,cert_385,cert_386,cert_387,cert_388,cert_389,cert_390,cert_391,cert_392,cert_393,cert_394,cert_395,cert_396,cert_397,cert_398,cert_399,cert_400,cert_401,cert_402,cert_403,cert_404,cert_405,cert_406,cert_407,cert_408,cert_409,cert_410,cert_411,cert_412,cert_413,cert_414,cert_415,cert_416,cert_417,cert_418,cert_419,cert_420,cert_421,cert_422,cert_423,cert_424,cert_425,cert_426,cert_427,cert_428,cert_429,cert_430,cert_431,cert_432,cert_433,cert_434,cert_435,cert_436,cert_437,cert_438,cert_439,cert_440,cert_441,cert_442,cert_443,cert_444,cert_445,cert_446,cert_447,cert_448,cert_449,cert_450,cert_451,cert_452,cert_453,cert_454,cert_455,cert_456,cert_457,cert_458,cert_459,cert_460,cert_461,cert_462,cert_463,cert_464,cert_465,cert_466,cert_467,cert_468,cert_469,cert_470,cert_471,cert_472,cert_473,cert_474,cert_475,cert_476,cert_477,cert_478,cert_479,cert_480,cert_481,cert_482,cert_483,cert_484,cert_485,cert_486,cert_487,cert_488,cert_489,cert_490,cert_491,cert_492,cert_493,cert_494,cert_495,cert_496,cert_497,cert_498,cert_499,cert_500,cert_501,cert_502,cert_503,cert_504,cert_505,cert_506,cert_507,cert_508,cert_509,cert_510,cert_511,cert_512,cert_513,cert_514,cert_515,cert_516,cert_517,cert_518,cert_519,cert_520,cert_521,cert_522,cert_523,cert_524,cert_525,cert_526,cert_527,cert_528,cert_529,cert_530,cert_531,cert_532,cert_533,cert_534,cert_535,cert_536,cert_537,cert_538,cert_539,cert_540,cert_541,cert_542,cert_543,cert_544,cert_545,cert_546,cert_547,cert_548,cert_549,cert_550,cert_551,cert_552,cert_553,cert_554,cert_555,cert_556,cert_557,cert_558,cert_559,cert_560,cert_561,cert_562,cert_563,cert_564,cert_565,cert_566,cert_567,cert_568,cert_569,cert_570,cert_571,cert_572,cert_573,cert_574,cert_575,cert_576,cert_577,cert_578,cert_579,cert_580,cert_581,cert_582,cert_583,cert_584,cert_585,cert_586,cert_587,cert_588,cert_589,cert_590,cert_591,cert_592,cert_593,cert_594,cert_595,cert_596,cert_597,cert_598,cert_599,cert_600,cert_601,cert_602,cert_603,cert_604,cert_605,cert_606,cert_607,cert_608,cert_609,cert_610,cert_611,cert_612,cert_613,cert_614,cert_615,cert_616,cert_617,cert_618,cert_619,cert_620,cert_621,cert_622,cert_623,cert_624,cert_625,cert_626,cert_627,cert_628,cert_629,cert_630,cert_631,cert_632,cert_633,cert_634,cert_635,cert_636,cert_637,cert_638,cert_639,cert_640,cert_641,cert_642,cert_643,cert_644,cert_645,cert_646,cert_647,cert_648,cert_649,cert_650,cert_651,cert_652,cert_653,cert_654,cert_655,cert_656,cert_657,cert_658,cert_659,cert_660,cert_661,cert_662,cert_663,cert_664,cert_665,cert_666,cert_667,cert_668,cert_669,cert_670,cert_671,cert_672,cert_673,cert_674,cert_675,cert_676,cert_677,cert_678,cert_679,cert_680,cert_681,cert_682,cert_683,cert_684,cert_685,cert_686,cert_687,cert_688,cert_689,cert_690,cert_691,cert_692,cert_693,cert_694,cert_695,cert_696,cert_697,cert_698,cert_699,cert_700,cert_701,cert_702,cert_703,cert_704,cert_705,cert_706,cert_707,cert_708,cert_709,cert_710,cert_711,cert_712,cert_713,cert_714,cert_715,cert_716,cert_717,cert_718,cert_719,cert_720,cert_721,cert_722,cert_723,cert_724,cert_725,cert_726,cert_727,cert_728]
theorem all_certificates_checked : allCertificates.all check = true := by
  simp only [allCertificates, List.all_cons, List.all_nil, Bool.and_true,
    checked_000, checked_001, checked_002, checked_003, checked_004, checked_005, checked_006, checked_007, checked_008, checked_009, checked_010, checked_011, checked_012, checked_013, checked_014, checked_015, checked_016, checked_017, checked_018, checked_019, checked_020, checked_021, checked_022, checked_023, checked_024, checked_025, checked_026, checked_027, checked_028, checked_029, checked_030, checked_031, checked_032, checked_033, checked_034, checked_035, checked_036, checked_037, checked_038, checked_039, checked_040, checked_041, checked_042, checked_043, checked_044, checked_045, checked_046, checked_047, checked_048, checked_049, checked_050, checked_051, checked_052, checked_053, checked_054, checked_055, checked_056, checked_057, checked_058, checked_059, checked_060, checked_061, checked_062, checked_063, checked_064, checked_065, checked_066, checked_067, checked_068, checked_069, checked_070, checked_071, checked_072, checked_073, checked_074, checked_075, checked_076, checked_077, checked_078, checked_079, checked_080, checked_081, checked_082, checked_083, checked_084, checked_085, checked_086, checked_087, checked_088, checked_089, checked_090, checked_091, checked_092, checked_093, checked_094, checked_095, checked_096, checked_097, checked_098, checked_099, checked_100, checked_101, checked_102, checked_103, checked_104, checked_105, checked_106, checked_107, checked_108, checked_109, checked_110, checked_111, checked_112, checked_113, checked_114, checked_115, checked_116, checked_117, checked_118, checked_119, checked_120, checked_121, checked_122, checked_123, checked_124, checked_125, checked_126, checked_127, checked_128, checked_129, checked_130, checked_131, checked_132, checked_133, checked_134, checked_135, checked_136, checked_137, checked_138, checked_139, checked_140, checked_141, checked_142, checked_143, checked_144, checked_145, checked_146, checked_147, checked_148, checked_149, checked_150, checked_151, checked_152, checked_153, checked_154, checked_155, checked_156, checked_157, checked_158, checked_159, checked_160, checked_161, checked_162, checked_163, checked_164, checked_165, checked_166, checked_167, checked_168, checked_169, checked_170, checked_171, checked_172, checked_173, checked_174, checked_175, checked_176, checked_177, checked_178, checked_179, checked_180, checked_181, checked_182, checked_183, checked_184, checked_185, checked_186, checked_187, checked_188, checked_189, checked_190, checked_191, checked_192, checked_193, checked_194, checked_195, checked_196, checked_197, checked_198, checked_199, checked_200, checked_201, checked_202, checked_203, checked_204, checked_205, checked_206, checked_207, checked_208, checked_209, checked_210, checked_211, checked_212, checked_213, checked_214, checked_215, checked_216, checked_217, checked_218, checked_219, checked_220, checked_221, checked_222, checked_223, checked_224, checked_225, checked_226, checked_227, checked_228, checked_229, checked_230, checked_231, checked_232, checked_233, checked_234, checked_235, checked_236, checked_237, checked_238, checked_239, checked_240, checked_241, checked_242, checked_243, checked_244, checked_245, checked_246, checked_247, checked_248, checked_249, checked_250, checked_251, checked_252, checked_253, checked_254, checked_255, checked_256, checked_257, checked_258, checked_259, checked_260, checked_261, checked_262, checked_263, checked_264, checked_265, checked_266, checked_267, checked_268, checked_269, checked_270, checked_271, checked_272, checked_273, checked_274, checked_275, checked_276, checked_277, checked_278, checked_279, checked_280, checked_281, checked_282, checked_283, checked_284, checked_285, checked_286, checked_287, checked_288, checked_289, checked_290, checked_291, checked_292, checked_293, checked_294, checked_295, checked_296, checked_297, checked_298, checked_299, checked_300, checked_301, checked_302, checked_303, checked_304, checked_305, checked_306, checked_307, checked_308, checked_309, checked_310, checked_311, checked_312, checked_313, checked_314, checked_315, checked_316, checked_317, checked_318, checked_319, checked_320, checked_321, checked_322, checked_323, checked_324, checked_325, checked_326, checked_327, checked_328, checked_329, checked_330, checked_331, checked_332, checked_333, checked_334, checked_335, checked_336, checked_337, checked_338, checked_339, checked_340, checked_341, checked_342, checked_343, checked_344, checked_345, checked_346, checked_347, checked_348, checked_349, checked_350, checked_351, checked_352, checked_353, checked_354, checked_355, checked_356, checked_357, checked_358, checked_359, checked_360, checked_361, checked_362, checked_363, checked_364, checked_365, checked_366, checked_367, checked_368, checked_369, checked_370, checked_371, checked_372, checked_373, checked_374, checked_375, checked_376, checked_377, checked_378, checked_379, checked_380, checked_381, checked_382, checked_383, checked_384, checked_385, checked_386, checked_387, checked_388, checked_389, checked_390, checked_391, checked_392, checked_393, checked_394, checked_395, checked_396, checked_397, checked_398, checked_399, checked_400, checked_401, checked_402, checked_403, checked_404, checked_405, checked_406, checked_407, checked_408, checked_409, checked_410, checked_411, checked_412, checked_413, checked_414, checked_415, checked_416, checked_417, checked_418, checked_419, checked_420, checked_421, checked_422, checked_423, checked_424, checked_425, checked_426, checked_427, checked_428, checked_429, checked_430, checked_431, checked_432, checked_433, checked_434, checked_435, checked_436, checked_437, checked_438, checked_439, checked_440, checked_441, checked_442, checked_443, checked_444, checked_445, checked_446, checked_447, checked_448, checked_449, checked_450, checked_451, checked_452, checked_453, checked_454, checked_455, checked_456, checked_457, checked_458, checked_459, checked_460, checked_461, checked_462, checked_463, checked_464, checked_465, checked_466, checked_467, checked_468, checked_469, checked_470, checked_471, checked_472, checked_473, checked_474, checked_475, checked_476, checked_477, checked_478, checked_479, checked_480, checked_481, checked_482, checked_483, checked_484, checked_485, checked_486, checked_487, checked_488, checked_489, checked_490, checked_491, checked_492, checked_493, checked_494, checked_495, checked_496, checked_497, checked_498, checked_499, checked_500, checked_501, checked_502, checked_503, checked_504, checked_505, checked_506, checked_507, checked_508, checked_509, checked_510, checked_511, checked_512, checked_513, checked_514, checked_515, checked_516, checked_517, checked_518, checked_519, checked_520, checked_521, checked_522, checked_523, checked_524, checked_525, checked_526, checked_527, checked_528, checked_529, checked_530, checked_531, checked_532, checked_533, checked_534, checked_535, checked_536, checked_537, checked_538, checked_539, checked_540, checked_541, checked_542, checked_543, checked_544, checked_545, checked_546, checked_547, checked_548, checked_549, checked_550, checked_551, checked_552, checked_553, checked_554, checked_555, checked_556, checked_557, checked_558, checked_559, checked_560, checked_561, checked_562, checked_563, checked_564, checked_565, checked_566, checked_567, checked_568, checked_569, checked_570, checked_571, checked_572, checked_573, checked_574, checked_575, checked_576, checked_577, checked_578, checked_579, checked_580, checked_581, checked_582, checked_583, checked_584, checked_585, checked_586, checked_587, checked_588, checked_589, checked_590, checked_591, checked_592, checked_593, checked_594, checked_595, checked_596, checked_597, checked_598, checked_599, checked_600, checked_601, checked_602, checked_603, checked_604, checked_605, checked_606, checked_607, checked_608, checked_609, checked_610, checked_611, checked_612, checked_613, checked_614, checked_615, checked_616, checked_617, checked_618, checked_619, checked_620, checked_621, checked_622, checked_623, checked_624, checked_625, checked_626, checked_627, checked_628, checked_629, checked_630, checked_631, checked_632, checked_633, checked_634, checked_635, checked_636, checked_637, checked_638, checked_639, checked_640, checked_641, checked_642, checked_643, checked_644, checked_645, checked_646, checked_647, checked_648, checked_649, checked_650, checked_651, checked_652, checked_653, checked_654, checked_655, checked_656, checked_657, checked_658, checked_659, checked_660, checked_661, checked_662, checked_663, checked_664, checked_665, checked_666, checked_667, checked_668, checked_669, checked_670, checked_671, checked_672, checked_673, checked_674, checked_675, checked_676, checked_677, checked_678, checked_679, checked_680, checked_681, checked_682, checked_683, checked_684, checked_685, checked_686, checked_687, checked_688, checked_689, checked_690, checked_691, checked_692, checked_693, checked_694, checked_695, checked_696, checked_697, checked_698, checked_699, checked_700, checked_701, checked_702, checked_703, checked_704, checked_705, checked_706, checked_707, checked_708, checked_709, checked_710, checked_711, checked_712, checked_713, checked_714, checked_715, checked_716, checked_717, checked_718, checked_719, checked_720, checked_721, checked_722, checked_723, checked_724, checked_725, checked_726, checked_727, checked_728]
#print axioms all_certificates_checked
end UniversalHomCertificates15
