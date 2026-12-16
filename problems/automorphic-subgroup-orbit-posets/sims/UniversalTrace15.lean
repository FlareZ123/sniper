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
