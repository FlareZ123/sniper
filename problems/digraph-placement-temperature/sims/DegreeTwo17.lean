import Std

namespace DegreeTwo17

inductive Game where
  | mk (left right : List Game)
  deriving Inhabited
open Game

def le : Nat → Game → Game → Bool
  | 0, _, _ => false
  | n+1, a@(.mk l _), b@(.mk _ r) =>
    l.all (fun x => !(le n b x)) && r.all (fun y => !(le n y a))

def eq (fuel : Nat) (a b : Game) : Bool := le fuel a b && le fuel b a

def zero : Game := .mk [] []
def one : Game := .mk [zero] []
def two : Game := .mk [one] []
def three : Game := .mk [two] []
def four : Game := .mk [three] []
def negOne : Game := .mk [] [zero]
def negTwo : Game := .mk [] [negOne]
def negThree : Game := .mk [] [negTwo]
def half : Game := .mk [zero] [one]
def quarter : Game := .mk [zero] [half]
def hotUnary : Game := .mk [two] [one]
def binaryHeightTwo : Game := .mk [four] [hotUnary]
def switchThree : Game := .mk [three] [negThree]

structure Digraph where
  blue : List Nat
  out : Nat → List Nat

def move (d : Digraph) (vs : List Nat) (v : Nat) : List Nat :=
  vs.filter (fun w => w != v && !(d.out v).contains w)

def form (d : Digraph) : Nat → List Nat → Game
  | 0, _ => zero
  | f+1, vs =>
    .mk ((vs.filter d.blue.contains).map (fun v => form d f (move d vs v)))
        ((vs.filter (fun v => !d.blue.contains v)).map (fun v => form d f (move d vs v)))

def tree1 : Digraph := ⟨[0], fun v => if v == 0 then [1,2] else []⟩
def tree2 : Digraph := ⟨[0,3,4,5,6], fun v =>
  if v == 0 then [1,2] else if v == 1 then [3,4] else if v == 2 then [5,6] else []⟩
def unaryTree : Digraph := ⟨[0,2,3], fun v =>
  if v == 0 then [1] else if v == 1 then [2,3] else []⟩

theorem tree1_exact : eq 12 (form tree1 3 (List.range 3)) quarter = true := by decide
theorem tree1_rootless : eq 12 (form tree1 3 [1,2]) negTwo = true := by decide
theorem unary_exact : eq 14 (form unaryTree 4 (List.range 4)) hotUnary = true := by decide
theorem tree2_exact : eq 20 (form tree2 7 (List.range 7)) binaryHeightTwo = true := by decide

def diamond : Digraph := ⟨[0], fun v =>
  if v == 0 then [1,2] else if v == 1 || v == 2 then [3] else []⟩
theorem diamond_exact : eq 12 (form diamond 4 (List.range 4)) zero = true := by decide
theorem diamond_rootless : eq 12 (form diamond 4 [1,2,3]) negThree = true := by decide

def diamondDuel : Digraph := ⟨[0,2,7,8,9], fun v =>
  if v == 0 then [1,6] else if v == 1 then [0,2] else if v == 2 then [3,4]
  else if v == 3 || v == 4 then [5] else if v == 6 then [7,8]
  else if v == 7 || v == 8 then [9] else []⟩
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem diamond_duel_exact : eq 25 (form diamondDuel 10 (List.range 10)) switchThree = true := by decide

def binaryDuel : Digraph := ⟨[0,2,5,6,7,8,10,11], fun v =>
  if v == 0 then [1,9] else if v == 1 then [0,2] else if v == 2 then [3,4]
  else if v == 3 then [5,6] else if v == 4 then [7,8] else if v == 9 then [10,11]
  else if v == 10 then [12,13] else if v == 11 then [14,15] else []⟩

def proper (d : Digraph) (n : Nat) : Bool :=
  (List.range n).all (fun v => (d.out v).all (fun w => w < n && (d.blue.contains v != d.blue.contains w)))
def degreeTwo (d : Digraph) (n : Nat) : Bool :=
  (List.range n).all (fun v => (d.out v).length <= 2)
theorem binary_duel_proper : proper binaryDuel 16 = true := by decide
theorem binary_duel_degree_two : degreeTwo binaryDuel 16 = true := by decide
theorem binary_left_residual : move binaryDuel (List.range 16) 0 = [2,3,4,5,6,7,8,10,11,12,13,14,15] := by decide
theorem binary_right_residual : move binaryDuel (List.range 16) 1 = [3,4,5,6,7,8,9,10,11,12,13,14,15] := by decide
theorem thermal_intersection : 16 - 5 = 6 + 5 ∧ 11 + 2 = 13 ∧ 5 < 13 := by decide

#print axioms tree1_exact
#print axioms tree1_rootless
#print axioms unary_exact
#print axioms tree2_exact
#print axioms diamond_exact
#print axioms diamond_rootless
#print axioms diamond_duel_exact
#print axioms binary_duel_proper
#print axioms binary_duel_degree_two
#print axioms binary_left_residual
#print axioms binary_right_residual
#print axioms thermal_intersection

def five : Game := .mk [four] []
def six : Game := .mk [five] []
def diamondParent : Digraph := ⟨[0,2,3,4,6,7,8], fun v =>
  if v == 0 then [1,5] else if v == 1 then [2,3] else if v == 2 || v == 3 then [4]
  else if v == 5 then [6,7] else if v == 6 || v == 7 then [8] else []⟩
def diamondHot : Game := .mk [six] [.mk [four] [three]]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem diamond_parent_exact : eq 24 (form diamondParent 9 (List.range 9)) diamondHot = true := by decide
set_option maxHeartbeats 0 in
theorem diamond_parent_rootless : eq 20 (form diamondParent 9 [1,2,3,4,5,6,7,8]) zero = true := by decide
theorem diamond_parent_degree : degreeTwo diamondParent 9 = true := by decide

def coldFour : Digraph := ⟨[0,4,5,7,8], fun v =>
  if v == 0 then [1,3] else if v == 1 then [6] else if v == 2 then [4]
  else if v == 3 then [2,7] else if v == 4 || v == 8 then [5]
  else if v == 7 then [8] else []⟩
set_option maxHeartbeats 0 in
theorem cold_four_exact : eq 20 (form coldFour 9 (List.range 9)) two = true := by decide
set_option maxHeartbeats 0 in
theorem cold_four_rootless : eq 20 (form coldFour 9 [1,2,3,4,5,6,7,8]) negTwo = true := by decide
set_option maxHeartbeats 0 in
theorem cold_four_root_option : eq 20 (form coldFour 9 (move coldFour (List.range 9) 0)) one = true := by decide
theorem cold_four_degree : degreeTwo coldFour 9 = true := by decide
#print axioms diamond_parent_exact
#print axioms diamond_parent_rootless
#print axioms diamond_parent_degree
#print axioms cold_four_exact
#print axioms cold_four_rootless
#print axioms cold_four_root_option
#print axioms cold_four_degree


def negFour : Game := .mk [] [negThree]
def negSix : Game := .mk [] [.mk [] [negFour]]
def negHalf : Game := .mk [negOne] [zero]
def negThreeHalves : Game := .mk [negTwo] [negOne]
def fiveHalves : Game := .mk [two] [three]
-- A blue root 0, red controllers 1,2, two blue stars 3..5 and 6..8,
-- one red star 9..11. All arcs directed outward.
def controllerTree : Digraph := ⟨[0,3,4,5,6,7,8], fun v =>
  if v == 0 then [1,9] else if v == 1 then [2,3] else if v == 2 then [6]
  else if v == 3 then [4,5] else if v == 6 then [7,8]
  else if v == 9 then [10,11] else []⟩
def unaryController : Digraph := ⟨[0,2,3,10,11,12], fun v =>
  if v == 0 then [1] else (controllerTree.out (v-1)).map (·+1)⟩
def controllerMask : List Nat := List.range 12
def controllerRootless : List Nat := (List.range 12).drop 1
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem controller_exact : eq 24 (form controllerTree 12 controllerMask) three = true := by decide
set_option maxHeartbeats 0 in
theorem controller_rootless : eq 24 (form controllerTree 12 controllerRootless) negOne = true := by decide
set_option maxHeartbeats 0 in
theorem controller_root_option : eq 24 (form controllerTree 12 (move controllerTree controllerMask 0)) two = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem controller_unary_exact : eq 24 (form unaryController 13 (List.range 13)) (.mk [one] [negOne]) = true := by decide
set_option maxHeartbeats 0 in
theorem controller_rootless_left_gap :
  (controllerRootless.filter controllerTree.blue.contains).all (fun v =>
    le 24 (form controllerTree 12 (move controllerTree controllerRootless v)) negThreeHalves) = true := by decide
set_option maxHeartbeats 0 in
theorem controller_rootless_right_gap :
  (controllerRootless.filter (fun v => !controllerTree.blue.contains v)).all (fun v =>
    le 24 zero (form controllerTree 12 (move controllerTree controllerRootless v))) = true := by decide
theorem controller_degree : degreeTwo controllerTree 12 = true := by decide
def heatSixForm : Game := .mk [two] [.mk [negOne] [negThree]]
theorem heat_six_comparison : le 20 heatSixForm fiveHalves = true := by decide
#print axioms controller_exact
#print axioms controller_rootless
#print axioms controller_root_option
#print axioms controller_unary_exact
#print axioms controller_rootless_left_gap
#print axioms controller_rootless_right_gap
#print axioms controller_degree
#print axioms heat_six_comparison

end DegreeTwo17
