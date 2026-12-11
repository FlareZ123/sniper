import Std

namespace JahanZheng104

abbrev Mono := List Nat

-- All inputs are strictly increasing supports of squarefree monomials.
def quot (a b : Mono) : Mono := a.filter (fun x => !(b.contains x))

def canAppend (prior : List Mono) (u : Mono) : Bool :=
  prior.all (fun v => prior.any (fun w =>
    let q := quot w u
    q.length == 1 && q.all (fun x => (quot v u).contains x)))

def admissible (prior : List Mono) : List Mono → Bool
  | [] => true
  | u :: us => canAppend prior u && admissible (prior ++ [u]) us

def A : List Mono := [[1,4,6], [4,5,6], [1,2,6], [1,3,4]]

def B : List Mono := [[2,3,4], [2,3,6], [3,5,6], [4,5,6], [2,3,5],
  [1,3,5], [1,3,4], [1,4,6], [1,2,6]]

def D : List Mono := [[2,3,4], [2,3,6], [3,5,6], [2,3,5], [1,3,5]]

def G : List Mono := A ++ D.map (fun b => b ++ [7])

theorem admissible_A : admissible [] A = true := by decide

theorem admissible_B : admissible [] B = true := by decide

theorem exact_difference : B.filter (fun b => !(A.contains b)) = D := by decide

theorem blocked_cubics : D.all (fun b => !(canAppend A b)) = true := by decide

theorem blocked_quartics : (D.map (fun b => b ++ [7])).all
    (fun b => !(canAppend A b)) = true := by decide

theorem generators_antichain : G.all (fun a => G.all (fun b =>
    a == b || !(a.all (fun x => b.contains x)))) = true := by decide

def prior (mask : Nat) : List Mono :=
  (List.range G.length).filterMap (fun j => if mask.testBit j then some G[j]! else none)

def extensions (mask : Nat) : List Nat :=
  (List.range G.length).filterMap (fun j =>
    if !(mask.testBit j) && canAppend (prior mask) G[j]! then
      some (mask + 2^j)
    else none)

def reachable : Nat → List Nat
  | 0 => [0]
  | n+1 => ((reachable n).flatMap extensions).eraseDups

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_order_prefix_certificate : reachable 9 = [] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_prefix_counts : (List.range 10).map (fun n => (reachable n).length) =
    [1,9,14,26,31,16,7,3,2,0] := by decide

#print axioms admissible_A
#print axioms admissible_B
#print axioms exact_difference
#print axioms blocked_cubics
#print axioms blocked_quartics
#print axioms generators_antichain
#print axioms no_order_prefix_certificate
#print axioms exact_prefix_counts

end JahanZheng104
