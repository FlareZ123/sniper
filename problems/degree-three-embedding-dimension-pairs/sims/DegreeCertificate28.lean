import Std

/-! Independent finite RF-degree certificate. A set of labels is represented by its
binary mask, with bit i representing label i+1. All masks < 2^n are enumerated.
No native_decide or externally trusted certificate is used. At recursion step k,
label k is placed in neither mask, in S, or in T; these disjoint choices
enumerate every possible RF relation once. -/
namespace DegreeCertificate28

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def subset (s w : Nat) : Bool := (s &&& w) == s

def rf (C : List Nat) (s t : Nat) : Bool :=
  C.all (fun w => !subset s w || (w &&& t) != 0)

def minimal (n : Nat) (C : List Nat) (s t : Nat) : Bool :=
  (s &&& t) == 0 && rf C s t &&
  (List.range n).all (fun i =>
    (!s.testBit i || !rf C (s - 2^i) t) &&
    (!t.testBit i || !rf C s (t - 2^i)))

def degree (n s t : Nat) : Nat :=
  ((List.range n).filter (fun i => (s ||| t).testBit i)).length

def pairs : Nat → List (Nat × Nat)
  | 0 => [(0,0)]
  | k+1 => (pairs k).flatMap (fun (s,t) => [(s,t),(s+2^k,t),(s,t+2^k)])

def checkUpper (n : Nat) (C : List Nat) : Bool :=
  (pairs n).all (fun (s,t) => !minimal n C s t || degree n s t <= 3)

def code (ws : List (List Nat)) : List Nat :=
  ws.map (fun w => (w.map (fun i => 2^(i-1))).sum)

def L := code [[],[2,3,4,5],[1,2,3],[1,3,4],[1,4,5],[1,3],[1,4],
  [2,3],[3,4],[4,5],[3],[4]]

def R := code [[],[1,2,3],[1,2,6],[1,5,6],[2,3,4],[3,4,5],[4,5,6],
  [1,2],[1,6],[2,3],[3,4],[4,5],[5,6]]

-- Labels 1,2,3 are alpha; 4,5,6,7 are the four chain labels.
def W := code [[],[1],[2],[3],[1,2,3],[4,5],[6,7],[1,4,5],[2,4,5],
  [2,6,7],[3,6,7],[2,5,6],[2,4,5,6],[2,5,6,7]]

theorem L_upper : checkUpper 5 L = true := by decide

theorem R_upper : checkUpper 6 R = true := by decide

theorem W_upper : checkUpper 7 W = true := by decide

theorem L_witness : minimal 5 L 1 12 = true ∧ degree 5 1 12 = 3 := by decide

theorem R_witness : minimal 6 R 1 34 = true ∧ degree 6 1 34 = 3 := by decide

theorem W_witness : minimal 7 W 3 4 = true ∧ degree 7 3 4 = 3 := by decide

#print axioms L_upper
#print axioms R_upper
#print axioms W_upper
#print axioms L_witness
#print axioms R_witness
#print axioms W_witness

end DegreeCertificate28
