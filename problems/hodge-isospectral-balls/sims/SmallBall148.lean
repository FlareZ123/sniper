import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace SmallBall148

abbrev Face := List Nat
abbrev Complex := List Face

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def nonemptyFaces (t : Face) : Complex := (subsets t).filter (fun x => !x.isEmpty)
def allFaces (ts : Complex) : Complex := (ts.flatMap nonemptyFaces).eraseDups

def A : Complex := [[0,1,2,3],[0,2,3,5],[0,2,4,5],[0,3,5,6],[0,4,5,6],
  [1,2,3,4],[1,2,4,6],[1,3,4,5],[1,4,5,6],[2,3,4,5]]
def B : Complex := [[0,1,2,5],[0,1,3,4],[0,1,4,5],[0,2,4,5],[0,3,4,6],
  [1,2,5,6],[1,3,4,5],[2,3,4,5],[2,3,4,6],[2,3,5,6]]

def order (ts : Complex) (xs : List Nat) : Complex := xs.map (fun i => ts[i]!)
def aOrder := [0,1,2,3,4,9,5,7,8,6]
def bOrder := [0,2,1,3,4,6,7,8,9,5]

def same (a b : Complex) : Bool := a.length == b.length && a.all b.contains && b.all a.contains

def shellStep (prev : Complex) (t : Face) : Bool :=
  if prev.isEmpty then true else
    let shared := (nonemptyFaces t).filter (allFaces prev).contains
    let tri := shared.filter (fun f => f.length == 3)
    decide (1 ≤ tri.length ∧ tri.length ≤ 3) &&
      tri.all (fun f => (prev.filter (fun u => (nonemptyFaces u).contains f)).length == 1) &&
      same (allFaces tri) shared

def shellCheck (prev : Complex) : Complex → Bool
  | [] => true
  | t :: ts => shellStep prev t && shellCheck (t :: prev) ts

def fvector (ts : Complex) : List Nat :=
  (List.range 4).map (fun i => ((allFaces ts).filter (fun f => f.length == i+1)).length)

def dualAdj (a b : Face) : Bool := a != b && (a.filter b.contains).length == 3

def dualTriangles (ts : Complex) : Nat :=
  ((subsets ts).filter (fun t => match t with
    | [a,b,c] => dualAdj a b && dualAdj a c && dualAdj b c
    | _ => false)).length

theorem aShell : same A (order A aOrder) = true ∧ shellCheck [] (order A aOrder) = true := by decide
theorem bShell : same B (order B bOrder) = true ∧ shellCheck [] (order B bOrder) = true := by decide
theorem aFvector : fvector A = [7,21,25,10] := by decide
theorem bFvector : fvector B = [7,21,25,10] := by decide
theorem aDualTriangles : dualTriangles A = 2 := by decide
theorem bDualTriangles : dualTriangles B = 3 := by decide

#print axioms aShell
#print axioms bShell
#print axioms aFvector
#print axioms bFvector
#print axioms aDualTriangles
#print axioms bDualTriangles
end SmallBall148
