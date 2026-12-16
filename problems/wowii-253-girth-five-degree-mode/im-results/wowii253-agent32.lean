import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace Wowii253

def rows : List (List Nat) := [[1,6,9,11,12,13],[0,10,14,15,16,17],[3,7,9,18,19,20],[2,6,8,10,21,22],[5,8,23,24,25,26],[4,7,11,27,28,29],[0,3],[2,5,12,15],[3,4],[0,2],[1,3],[0,5],[0,7,22,26],[0,19,21,23,29],[1],[1,7,21,24],[1,26,29],[1,18,22,23,27],[2,17,26],[2,13,24],[2],[3,13,15,26,27],[3,12,17,24,29],[4,13,17],[4,15,19,22],[4],[4,12,16,18,21],[5,17,21],[5],[5,13,16,22]]
def parents : List Nat := [0,0,9,6,5,11,0,12,3,0,1,0,0,0,1,1,1,1,17,13,2,13,12,13,15,4,12,17,5,13]
def ranks : List Nat := [0,1,2,2,3,2,1,2,3,1,2,1,1,1,2,2,2,2,3,2,3,2,2,2,3,4,2,3,3,2]
def vs := List.range 30
def adj (u v : Nat) : Bool := ((rows[u]?).getD []).contains v
def degree (u : Nat) := (vs.filter (adj u)).length
def common (u v : Nat) := (vs.filter fun w => adj u w && adj v w).length
def freq (d : Nat) := (vs.filter fun u => degree u == d).length
def td (S : List Nat) : Bool := vs.all fun v => S.any (adj v)
def validSimple : Bool := vs.all fun u => !adj u u && vs.all (fun v => adj u v == adj v u)
def noSmallCycles : Bool := vs.all fun u => vs.all fun v =>
  (u == v || common u v <= 1) && (!adj u v || common u v == 0)
def connectedCertificate : Bool := vs.all fun v => v == 0 ||
  (parents[v]?.getD 30 < 30 && adj v (parents[v]?.getD 30) && ranks[parents[v]?.getD 30]?.getD 30 < ranks[v]?.getD 30)
def uniqueModeSix : Bool := (freq 6 == 6) && (List.range 30).all (fun d => d == 6 || freq d < freq 6)

theorem simple_cert : validSimple = true := by decide
theorem girth_cert : noSmallCycles = true := by decide
theorem connected_cert : connectedCertificate = true := by decide
theorem mode_cert : uniqueModeSix = true := by decide
theorem domination_cert : td [0,1,2,3,4,5] = true := by decide
-- Four forced hubs plus two disjoint open neighborhoods avoiding them.
theorem exact_domination_lower_certificate :
  rows[14]?.getD [] = [1] ∧ rows[20]?.getD [] = [2] ∧
  rows[25]?.getD [] = [4] ∧ rows[28]?.getD [] = [5] ∧
  (vs.filter fun w => adj 1 w && adj 2 w) = [] ∧
  ([1,2,4,5].all fun w => !adj 1 w && !adj 2 w) = true := by decide

#print axioms simple_cert
#print axioms girth_cert
#print axioms connected_cert
#print axioms mode_cert
#print axioms domination_cert
#print axioms exact_domination_lower_certificate
end Wowii253
