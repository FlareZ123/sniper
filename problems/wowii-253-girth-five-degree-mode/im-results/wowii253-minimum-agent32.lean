import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace Wowii253Minimum

def rows : List (List Nat) := [[1,4,6,7,8],[0,2,9,10,11],[1,3,12,13,14],[2,5,6,15,16],[0,5,17,18,19],[3,4],[0,3],[0,13,15],[0,16],[1,16,19],[1,15,17],[1],[2,19],[2,7,17],[2],[3,7,10,19],[3,8,9,17],[4,10,13,16],[4],[4,9,12,15]]
def parents : List Nat := [0,0,1,6,0,4,0,0,0,1,1,1,2,7,2,7,8,4,4,4]
def ranks : List Nat := [0,1,2,2,1,2,1,1,1,2,2,2,3,2,3,2,2,2,2,2]
def vs := List.range 20
def adj (u v : Nat) : Bool := ((rows[u]?).getD []).contains v
def degree (u : Nat) := (vs.filter (adj u)).length
def common (u v : Nat) := (vs.filter fun w => adj u w && adj v w).length
def freq (d : Nat) := (vs.filter fun u => degree u == d).length
def td (S : List Nat) : Bool := vs.all fun v => S.any (adj v)
def validSimple : Bool := vs.all fun u => !adj u u && vs.all (fun v => adj u v == adj v u)
def noSmallCycles : Bool := vs.all fun u => vs.all fun v =>
  (u == v || common u v <= 1) && (!adj u v || common u v == 0)
def connectedCertificate : Bool := vs.all fun v => v == 0 ||
  (parents[v]?.getD 20 < 20 && adj v (parents[v]?.getD 20) && ranks[parents[v]?.getD 20]?.getD 20 < ranks[v]?.getD 20)
def uniqueModeFive : Bool := (freq 5 == 5) && (List.range 20).all (fun d => d == 5 || freq d < freq 5)

theorem simple_cert : validSimple = true := by decide
theorem girth_cert : noSmallCycles = true := by decide
theorem connected_cert : connectedCertificate = true := by decide
theorem mode_cert : uniqueModeFive = true := by decide
theorem domination_cert : td [0,1,2,3,4] = true := by decide
-- Three forced hubs and two disjoint open neighborhoods avoiding them.
theorem exact_domination_lower_certificate :
  rows[11]?.getD [] = [1] ∧ rows[14]?.getD [] = [2] ∧
  rows[18]?.getD [] = [4] ∧
  (vs.filter fun w => adj 7 w && adj 15 w) = [] ∧
  ([1,2,4].all fun w => !adj 7 w && !adj 15 w) = true := by decide

#print axioms simple_cert
#print axioms girth_cert
#print axioms connected_cert
#print axioms mode_cert
#print axioms domination_cert
#print axioms exact_domination_lower_certificate
end Wowii253Minimum
