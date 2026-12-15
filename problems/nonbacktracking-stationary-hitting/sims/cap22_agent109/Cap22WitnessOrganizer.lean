import Std

/-! Concrete 9|13 two-cut witness. This file checks only the graph and
    the cardinality bounds used in the minimum-cut argument, not J0 or
    the general order-22 electrical theorem. -/
namespace Cap22WitnessOrganizer

def edge (u v : Nat) : Bool :=
  if u == v then false
  else if u < 9 && v < 9 then
    (u != 0 && v != 0) || (u == 0 && v <= 6) || (v == 0 && u <= 6)
  else if 9 <= u && 9 <= v then
    let d := max u v - min u v
    !(d == 1 || d == 2 || d == 11 || d == 12 ||
      (min u v == 9 && max u v == 15))
  else (u == 7 && v == 9) || (u == 9 && v == 7) ||
       (u == 8 && v == 15) || (u == 15 && v == 8)

def a : List Nat := List.range 9
def b : List Nat := (List.range 13).map (· + 9)
def vertices : List Nat := List.range 22

def degreeIn (v : Nat) (xs : List Nat) : Nat := (xs.filter (edge v)).length

theorem symmetric : ∀ u v : Fin 22, edge u.val v.val = edge v.val u.val := by decide

theorem loopless : ∀ u : Fin 22, edge u.val u.val = false := by decide

theorem genuineDegrees : ∀ u : Fin 22,
    degreeIn u.val vertices = (if u.val = 0 then 6 else 8) := by decide

theorem shoreDegreesA : ∀ u : Fin 9, 6 ≤ degreeIn u.val a := by decide

theorem shoreDegreesB : ∀ u : Fin 13, 7 ≤ degreeIn (u.val + 9) b := by decide

theorem cutEdges : (a.map (fun v => degreeIn v b)).sum = 2 := by decide

theorem exactPorts : (a.map (fun v => degreeIn v b)) = [0,0,0,0,0,0,0,1,1] ∧
    (b.map (fun v => degreeIn v a)) = [1,0,0,0,0,0,1,0,0,0,0,0,0] := by decide

-- A nonempty proper cut splitting A has a smaller A-side of size s <= 4.
-- At most s-1 internal neighbours per vertex gives at least s*(6-(s-1)).
theorem splitA : ∀ s : Fin 5, s.val > 0 → 6 ≤ s.val * (7 - s.val) := by decide

-- The analogous smaller B-side has size s <= 6 and minimum degree seven.
theorem splitB : ∀ s : Fin 7, s.val > 0 → 7 ≤ s.val * (8 - s.val) := by decide

end Cap22WitnessOrganizer

#print axioms Cap22WitnessOrganizer.symmetric
#print axioms Cap22WitnessOrganizer.loopless
#print axioms Cap22WitnessOrganizer.genuineDegrees
#print axioms Cap22WitnessOrganizer.shoreDegreesA
#print axioms Cap22WitnessOrganizer.shoreDegreesB
#print axioms Cap22WitnessOrganizer.cutEdges
#print axioms Cap22WitnessOrganizer.exactPorts
#print axioms Cap22WitnessOrganizer.splitA
#print axioms Cap22WitnessOrganizer.splitB
