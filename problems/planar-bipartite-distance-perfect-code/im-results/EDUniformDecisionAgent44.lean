import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace EDUniformDecisionAgent44
abbrev State := List Nat
abbrev Assignment := List State
abbrev Edge := Nat × Nat × Nat × Nat
def mate (x : Nat) : Nat := if x == 0 then 0 else if x == 1 then 2 else 1
def stateAt (a : Assignment) (v p : Nat) : Nat := ((a[v]?.getD [9,9,9])[p]?).getD 9
def good (es : List Edge) (a : Assignment) : Bool := es.all fun (u,p,v,q) =>
  if u < a.length && v < a.length then stateAt a u p == mate (stateAt a v q) else true
def enumerate (es : List Edge) (a : Assignment) : List (List State) → List Assignment
  | [] => [a]
  | choices::ts => ((choices.map fun s => a ++ [s]).filter (good es)).flatMap (fun b => enumerate es b ts)
def table (es : List Edge) (ps : List Nat) (cs : List (List State)) : List State :=
  (enumerate es [] cs).map fun a => ps.map fun v => stateAt a v 2
def checkTable (actual expected : List State) : Bool :=
  actual.length == expected.length && expected.all (fun s => actual.count s == 1)
def Q : List State := [[2,2,2],[1,0,0],[0,1,0],[0,0,1]]
def R : List State := [[2,0,0],[0,2,0],[0,0,2],[1,1,1]]
def F : List State := [[2,2,2],[0,1,0],[1,0,0]]
def U : List State := [[0,0,1],[0,1,0],[1,0,0]]
def W : List State := [[0,2,0],[0,0,2],[2,0,0]]
def T : List State := [[2,2,2],[1,0,0]]
def Z : List State := [[2,0,0],[1,1,1]]
def cubeEdges : List Edge := [(0,0,1,0),(0,1,4,0),(1,1,2,0),(1,2,5,0),(2,1,6,0),(3,0,4,1),(3,1,6,1),(4,2,5,1),(5,2,6,2)]
def cubePorts : List Nat := [0,3,2]
theorem cube_exact : checkTable (table cubeEdges cubePorts (List.replicate 7 Q)) R = true := by decide
def prismEdges : List Edge := [(0,0,1,0),(0,1,6,0),(1,1,2,0),(1,2,7,0),(2,1,3,0),(2,2,8,0),(3,1,4,0),(3,2,9,0),(4,1,10,0),(5,0,6,1),(5,1,10,1),(6,2,7,1),(7,2,8,1),(8,2,9,1),(9,2,10,2)]
def prismPorts : List Nat := [0,5,4]
theorem f_exact : checkTable (table prismEdges prismPorts [Q,Q,Q,R,R,Q,R,R,Q,R,Q]) F = true := by decide
theorem u_exact : checkTable (table prismEdges prismPorts [Q,R,Q,R,R,Q,R,R,Q,Q,Q]) U = true := by decide
theorem w_exact : checkTable (table prismEdges prismPorts [R,R,Q,R,R,R,Q,R,Q,Q,Q]) W = true := by decide
theorem t_exact : checkTable (table prismEdges prismPorts [R,R,Q,Q,R,R,R,Q,Q,Q,Q]) T = true := by decide
theorem z_exact : checkTable (table prismEdges prismPorts [Q,Q,Q,Q,Q,Q,Q,R,Q,Q,R]) Z = true := by decide
def variableEdges : List Edge := [(0,0,1,0),(1,1,2,0),(2,1,3,0),(3,1,4,0),(4,1,5,0),(5,1,0,1)]
def variablePorts : List Nat := [0,1,2,3,4,5]
def clauseEdges : List Edge := [(0,0,1,0),(1,1,2,0),(2,1,3,0),(3,1,4,0),(4,1,5,0),(5,1,6,0),(6,1,7,0),(7,1,8,0),(8,1,9,0),(9,1,10,0),(10,1,11,0),(11,1,0,1),(12,0,13,0),(13,1,14,0),(14,1,15,0),(15,1,16,0),(16,1,17,0),(17,1,12,1),(2,2,12,2),(3,2,13,2),(6,2,14,2),(7,2,15,2),(10,2,16,2),(11,2,17,2)]
def clausePorts : List Nat := [0,1,4,5,8,9]
def variableChoices : List (List State) := [[[2,2,2],[1,0,0]],[[2,0,0],[1,1,1]],[[2,2,2],[0,1,0]],[[2,0,0],[1,1,1]],[[2,2,2],[0,1,0]],[[2,0,0],[1,1,1]]]
theorem variable_exact : checkTable (table variableEdges variablePorts variableChoices) [[0,0,0,0,0,0],[2,1,2,1,2,1]] = true := by decide
def clauseChoices : List (List State) := [[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],[[2,2,2],[0,1,0],[1,0,0]],[[2,2,2],[0,1,0],[1,0,0]],[[2,2,2],[0,0,1],[1,0,0]],[[0,2,0],[1,1,1]],[[2,2,2],[1,0,0]],[[0,0,1],[0,1,0],[1,0,0]],[[2,2,2],[0,0,1],[0,1,0]],[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],[[2,2,2],[0,1,0],[1,0,0]],[[2,2,2],[0,1,0],[1,0,0]],[[2,2,2],[0,1,0],[1,0,0]],[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],[[0,2,0],[0,0,2],[2,0,0]],[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],[[2,0,0],[0,2,0],[0,0,2],[1,1,1]]]
def boundaries : List State := [[0,0,0,0,0,0],[1,2,0,0,0,0],[0,0,1,2,0,0],[1,2,1,2,0,0],[0,0,0,0,1,2],[1,2,0,0,1,2],[0,0,1,2,1,2],[1,2,1,2,1,2]]
def clauseCounts : List Nat := boundaries.map fun b => (table clauseEdges clausePorts clauseChoices).count b
theorem clause_exact : clauseCounts = [0,1,1,0,1,0,0,0] := by decide
#print axioms cube_exact
#print axioms f_exact
#print axioms u_exact
#print axioms w_exact
#print axioms t_exact
#print axioms z_exact
#print axioms variable_exact
#print axioms clause_exact
end EDUniformDecisionAgent44
