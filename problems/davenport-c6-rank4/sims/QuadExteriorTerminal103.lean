import QuadExterior103

namespace QuadExteriorTerminal103
open QuadExterior103

structure CoupledRow where
  start : Nat
  d : List Int
  terms : List (Nat × List Int)

-- Fixed actual interior selection with extras q; start and term word indices
-- are relative to that same selection, not independently chosen selections.
def checkCoupled (e q active : List Nat) (r : CoupledRow) : Bool :=
  let q' := flipQ e q r.start
  valid e q' r.d &&
  (List.range 4).all (fun i =>
    r.d[i]! >= -1 && r.d[i]! <= 1 && (r.d[i]! >= 0 || active.contains i)) &&
  (maxWords e q' r.d).map (fun v => (v ^^^ r.start, flipD e r.d v)) == r.terms

def goodRows : List CoupledRow := [
  ⟨0, [0,1,-1,0], [(0,[0,1,-1,0])]⟩,
  ⟨0, [1,0,-1,0], [(0,[1,0,-1,0]),(5,[0,0,-1,1]),(7,[0,0,-1,1])]⟩,
  ⟨5, [0,1,-1,0], [(5,[0,1,-1,0]),(7,[0,1,-1,0])]⟩
]

def sameRows : List CoupledRow := [
  ⟨0, [0,0,0,0], [(0,[0,0,0,0]),(2,[0,0,0,0])]⟩,
  ⟨0, [-1,-1,1,1], [(0,[-1,-1,1,1]),(2,[-1,-1,1,1])]⟩,
  ⟨0, [-1,0,0,1], [(0,[-1,0,0,1]),(2,[-1,0,0,1]),(3,[-1,1,0,0])]⟩,
  ⟨0, [-1,0,1,0], [(0,[-1,0,1,0]),(2,[-1,0,1,0]),(11,[-1,1,0,0])]⟩,
  ⟨0, [-1,1,0,0], [(0,[-1,1,0,0]),(2,[-1,1,0,0]),(3,[-1,0,0,1]),(11,[-1,0,1,0])]⟩
]

def crossRows : List CoupledRow := [
  ⟨0, [0,0,0,0], [(0,[0,0,0,0]),(2,[0,0,0,0])]⟩,
  ⟨0, [0,1,-1,0], [(0,[0,1,-1,0]),(2,[0,1,-1,0]),(3,[0,0,-1,1])]⟩,
  ⟨0, [-1,0,0,1], [(0,[-1,0,0,1]),(2,[-1,0,0,1]),(3,[-1,1,0,0]),(10,[-1,0,1,0])]⟩,
  ⟨0, [-1,1,0,0], [(0,[-1,1,0,0]),(2,[-1,1,0,0]),(3,[-1,0,0,1]),(9,[-1,0,1,0])]⟩,
  ⟨0, [-1,0,1,0], [(0,[-1,0,1,0]),(2,[-1,0,1,0]),(9,[-1,1,0,0]),(10,[-1,0,0,1])]⟩
]

theorem good_checks : goodRows.all (checkCoupled [4,5,8,12] [6,7,9] [2,3]) = true := by decide

theorem same_checks : sameRows.all (checkCoupled [4,5,8,9] [6,10,11] [0,1]) = true := by decide

theorem cross_checks : crossRows.all (checkCoupled [4,5,8,9] [6,7,10] [0,2]) = true := by decide

#print axioms good_checks
#print axioms same_checks
#print axioms cross_checks
end QuadExteriorTerminal103
