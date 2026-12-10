import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace MedialDelete106

def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n + n

theorem pairDrop (n : Nat) (h : 0 < n) : pairs n = pairs (n-1) + (n-1) := by
  cases n with
  | zero => omega
  | succ n => simp [pairs]

theorem minDrop (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    min a b = min (a-1) (b-1) + 1 := by omega

theorem minDeleteOne (a b : Nat) : min (a-1) b ≤ min a b := by omega

theorem minDeleteTwo (a b : Nat) : min (a-1) (b-1) ≤ min a b := by omega

def rowPairWeights : List Nat :=
  ((List.range 11).flatMap (fun r => (List.range 11).filterMap
    (fun s => if r < s then some (r+s) else none)))

def diagWeights : List Nat := (List.range 7).flatMap fun _ => List.range 11

def edgeWeights : List Nat := (List.range 7).flatMap fun _ => rowPairWeights

theorem diagonalMinimum : (diagWeights.map (fun w => 1-w)).sum = 7 := by decide

theorem offDiagonalMinimum : (edgeWeights.map (fun w => 5-w)).sum = 91 := by decide

theorem budget (I M discount wedge : Nat)
    (hlo : M + 188 ≤ I + discount) (hhi : I + wedge ≤ 495) :
    M + wedge ≤ 307 + discount := by omega

theorem diagOptimal (u j maxU : Nat) (hu : 0 < u) (hj : u ≤ maxU)
    (hs : j = u-1) : j ≤ maxU-1 := by omega

#print axioms pairDrop
#print axioms minDrop
#print axioms minDeleteOne
#print axioms minDeleteTwo
#print axioms diagonalMinimum
#print axioms offDiagonalMinimum
#print axioms budget
#print axioms diagOptimal
end MedialDelete106
