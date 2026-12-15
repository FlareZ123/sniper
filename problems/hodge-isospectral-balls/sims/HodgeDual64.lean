import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace HodgeDual64
abbrev Face := List Nat
abbrev Complex := List Face

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def allFaces (ts : Complex) : Complex := (ts.flatMap subsets).eraseDups

def A : Complex := [[0,1,3,5],[1,2,3,5],[0,3,4,5],[0,2,4,6],
  [1,2,4,6],[0,3,4,6],[1,2,5,6],[2,3,5,6],[1,4,5,6],[3,4,5,6]]
def B : Complex := [[1,2,3,4],[0,1,3,5],[1,3,4,5],[0,2,4,6],
  [2,3,4,6],[0,1,5,6],[0,2,5,6],[2,3,5,6],[1,4,5,6],[3,4,5,6]]
def A148 : Complex := [[0,1,2,3],[0,2,3,5],[0,2,4,5],[0,3,5,6],[0,4,5,6],
  [1,2,3,4],[1,2,4,6],[1,3,4,5],[1,4,5,6],[2,3,4,5]]
def B148 : Complex := [[0,1,2,5],[0,1,3,4],[0,1,4,5],[0,2,4,5],[0,3,4,6],
  [1,2,5,6],[1,3,4,5],[2,3,4,5],[2,3,4,6],[2,3,5,6]]

def same (a b : Complex) : Bool := a.all b.contains && b.all a.contains

def image (p : List Nat) (F : Complex) : Complex :=
  F.map (fun t => (List.range 7).filter fun w => (t.map fun v => p[v]!).contains w)

def validPerm (p : List Nat) : Bool := p.length == 7 && (List.range 7).all p.contains

def complement (t : Face) : Face := (List.range 7).filter (fun v => !t.contains v)

def dual (F : Complex) : Complex :=
  let fs := allFaces F
  ((subsets (List.range 7)).filter fun t => !fs.contains t).map complement

theorem authorA_to_B148 :
  validPerm [6,0,1,3,2,4,5] = true ∧ same (image [6,0,1,3,2,4,5] A) B148 = true := by decide

theorem authorB_to_A148 :
  validPerm [6,0,1,3,2,5,4] = true ∧ same (image [6,0,1,3,2,5,4] B) A148 = true := by decide

theorem exactAlexanderDual :
  validPerm [0,1,2,3,4,6,5] = true ∧
  same (image [0,1,2,3,4,6,5] (dual A)) (allFaces B) = true := by decide

#print axioms authorA_to_B148
#print axioms authorB_to_A148
#print axioms exactAlexanderDual
end HodgeDual64
