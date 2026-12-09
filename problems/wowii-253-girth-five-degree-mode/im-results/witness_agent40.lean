import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace Wow253Agent40

def neighbors : List (List Nat) := [[1,4,6,7,8],[0,2,9,10,11],[1,3,12,13,14],[2,5,6,15,16],[0,5,17,18,19],[3,4],[0,3],[0,13,15],[0,16],[1,16,19],[1,15,17],[1],[2,19],[2,7,17],[2],[3,7,10,19],[3,8,9,17],[4,10,13,16],[4],[4,9,12,15]]
def V := List.range 20
def N (i : Nat) := (neighbors[i]?).getD []
def edge (i j : Nat) : Bool := (N i).contains j
def deg (i : Nat) := ((V.filter (edge i))).length
def countDeg (d : Nat) := (V.filter (fun v => deg v == d)).length
def common (i j : Nat) := (V.filter (fun v => edge i v && edge j v)).length
def simpleCheck := V.all (fun i => !(edge i i) && V.all (fun j => edge i j == edge j i))
def smallCycleCheck := V.all (fun i => V.all (fun j => (i == j || common i j <= 1) && (!(edge i j) || common i j == 0)))
def dominatingCheck (S : List Nat) := V.all (fun v => S.any (edge v))
def grow (S : List Nat) := V.filter (fun v => S.contains v || S.any (edge v))
def ball : Nat → List Nat
| 0 => [0]
| n+1 => grow (ball n)

theorem valid : simpleCheck = true := by decide
theorem no_small_cycles : smallCycleCheck = true := by decide
theorem connected_ball : ball 19 = V := by decide
theorem exact_modes : (List.range 7).map countDeg = [0,3,4,4,4,5,0] ∧ V.all (fun v => deg v <= 5) = true := by decide
theorem dominates : dominatingCheck [0,1,2,3,4] = true := by decide
theorem forced_lower : N 11 = [1] ∧ N 14 = [2] ∧ N 18 = [4] ∧ (N 7).all (fun v => !(N 15).contains v && !([1,2,4] : List Nat).contains v) = true ∧ (N 15).all (fun v => !([1,2,4] : List Nat).contains v) = true := by decide
#print axioms valid
#print axioms no_small_cycles
#print axioms connected_ball
#print axioms exact_modes
#print axioms dominates
#print axioms forced_lower
end Wow253Agent40
