import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Fort22

def C : List Nat := [6,17,29,30,33,39,40,58,66,75,77,80,108,116,119,123,132,136,139,147,175,178,180,189,197,215,216,222,225,226,238,249]
def wt (v : Nat) : Nat := ((List.range 8).filter v.testBit).length
def neighbors (u : Nat) : List Nat := (List.range 8).map (fun i => u ^^^ (1 <<< i))
def adj (u v : Nat) : Bool := wt (u ^^^ v) == 2
def label (i j : Nat) : Bool := i != j && C.any (fun v => C.contains (v ^^^ (1 <<< i) ^^^ (1 <<< j)))
def reach (V : List Nat) (E : Nat → Nat → Bool) : Nat → List Nat → List Nat
| 0, S => S
| k+1, S => reach V E k (V.filter (fun v => S.contains v || S.any (fun u => E u v)))

theorem size : C.length = 32 ∧ C.Nodup := by decide
theorem valid : C.all (fun v => v < 256 && wt v % 2 == 0) = true := by decide
theorem double_cover : ((List.range 256).filter (fun v => wt v % 2 == 1)).all (fun v => ((neighbors v).filter C.contains).length == 2) = true := by decide
theorem center_connected : reach C adj 32 [6] = C := by decide
theorem label_connected : reach (List.range 8) label 8 [0] = List.range 8 := by decide
#print axioms size
#print axioms valid
#print axioms double_cover
#print axioms center_connected
#print axioms label_connected
end Fort22
