import Grid6x6A1
import GridBinary1
namespace Grid6x6A1Upper
open EternalGridCycleCert1 EternalGridRect1 EternalGridBinary1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 36
abbrev Cut := BitVec 9
def arcs : List (V × V) := [(0,1), (1,2), (1,7), (2,3), (3,4), (3,9), (4,5), (5,11), (6,0), (6,12), (7,6), (7,8), (7,13), (8,2), (8,14), (9,8), (9,10), (9,15), (10,4), (10,16), (11,10), (11,17), (12,13), (13,14), (13,19), (14,15), (15,16), (15,21), (16,17), (17,23), (18,12), (18,24), (19,18), (19,20), (19,25), (20,14), (20,26), (21,20), (21,22), (21,27), (22,16), (22,28), (23,22), (23,29), (24,25), (25,26), (25,31), (26,27), (27,28), (27,33), (28,29), (29,35), (30,24), (31,30), (31,32), (32,26), (33,32), (33,34), (34,28), (35,34)]
def arc (u v : V) : Bool := arcs.contains (u,v)
theorem orientation : Orientation 6 arc := by unfold Orientation; decide
def label (v : V) : Cut := ([1, 1, 2, 2, 4, 4, 1, 1, 2, 2, 4, 4, 8, 8, 16, 16, 32, 32, 8, 8, 16, 16, 32, 32, 64, 64, 128, 128, 256, 256, 64, 64, 128, 128, 256, 256] : List Cut)[v.val]!
def preds (v : V) : List V := ([[6], [0], [8], [2], [10], [4], [7], [1], [9], [3], [11], [5], [18], [12], [20], [14], [22], [16], [19], [13], [21], [15], [23], [17], [30], [24], [32], [26], [34], [28], [31], [25], [33], [27], [35], [29]] : List (List V))[v.val]!
theorem span : ∀ v, label v = xorSum label (preds v) := by decide
theorem legal : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true := by decide
def init : List V := [0, 2, 4, 12, 14, 16, 24, 26, 28]
theorem independent : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false := by decide
theorem upper : Wins arc 9 := by
  have h := binary_wins arc label preds span legal init (by decide) independent
  exact h
theorem exact_value :
    (∃ a : V → V → Bool, Orientation 6 a ∧ Wins a (36-27)) ∧
    (∀ a : V → V → Bool, Orientation 6 a → ∀ k : Nat, Wins a k → k ≤ 36-27) :=
  ⟨⟨arc,orientation,upper⟩,Grid6x6A1.lower⟩
#print axioms exact_value
end Grid6x6A1Upper
