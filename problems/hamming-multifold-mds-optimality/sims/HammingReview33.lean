import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- Independent finite certificate: enumerate coordinate lines through each center.
def digitReplace (x p a : Nat) : Nat := x - (x / p % 4) * p + a * p
def closedBall (v : Nat) : List Nat := v :: ([1,4,16,64].flatMap fun p =>
  ([0,1,2,3].filter fun a => a != v / p % 4).map fun a => digitReplace v p a)
def count (mask v : Nat) : Nat := (closedBall v |>.filter fun a => mask.testBit a).length
def mask66 : Nat := 19906851925630141282492322293757546564117414908840332128885465901808660602900
theorem witness66_size : ((List.range 256).filter fun a => mask66.testBit a).length = 66 := by decide
theorem witness66_packing : ∀ v : Fin 256, count mask66 v.val ≤ 4 := by decide
#print axioms witness66_size
#print axioms witness66_packing
def mask67 : Nat := 2070776682303323577538814742631109683670753901893439343661243341105549951001
theorem witness67_size : ((List.range 256).filter fun a => mask67.testBit a).length = 67 := by decide
theorem witness67_packing : ∀ v : Fin 256, count mask67 v.val ≤ 4 := by decide
#print axioms witness67_size
#print axioms witness67_packing
