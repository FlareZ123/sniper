import Grid5x8A1
import GridBinary1
namespace Grid5x8A1Upper
open EternalGridCycleCert1 EternalGridRect1 EternalGridBinary1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 40
abbrev Cut := BitVec 9
def arcs : List (V × V) := [(0,1), (1,2), (1,9), (2,3), (3,11), (4,3), (4,5), (5,6), (5,13), (6,7), (7,15), (8,0), (8,16), (9,8), (9,10), (9,17), (10,2), (10,18), (11,10), (11,19), (12,4), (12,11), (12,20), (13,12), (13,14), (13,21), (14,6), (14,22), (15,14), (15,23), (16,17), (17,18), (17,25), (18,19), (18,26), (19,20), (20,21), (21,22), (21,29), (22,23), (23,31), (24,16), (25,24), (25,26), (26,34), (27,19), (27,26), (27,28), (28,20), (28,36), (29,28), (29,30), (29,37), (30,22), (30,38), (31,30), (31,39), (32,24), (33,25), (33,32), (34,33), (35,27), (35,34), (36,35), (37,36), (37,38), (38,39)]
def arc (u v : V) : Bool := arcs.contains (u,v)
theorem orientation : Orientation 8 arc := by unfold Orientation; decide
def label (v : V) : Cut := ([1, 1, 2, 70, 68, 68, 128, 128, 1, 1, 2, 2, 68, 68, 128, 128, 24, 24, 24, 32, 4, 64, 256, 256, 24, 8, 48, 32, 96, 64, 256, 256, 16, 16, 16, 32, 32, 64, 0, 0] : List Cut)[v.val]!
def preds (v : V) : List V := ([[8], [0], [10], [2, 4], [12], [4], [14], [6], [9], [1], [11], [3, 12], [13], [5], [15], [7], [24], [16], [17], [27], [12, 19, 28], [13, 20], [30], [22], [25, 32], [17, 33], [18, 25, 27], [35], [27, 29], [21], [31], [23], [33], [34], [26, 35], [36], [28, 37], [29], [], []] : List (List V))[v.val]!
theorem span : ∀ v, label v = xorSum label (preds v) := by decide
theorem legal : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true := by decide
def init : List V := [0, 2, 20, 25, 32, 19, 21, 6, 22]
theorem independent : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false := by decide
theorem upper : Wins arc 9 := by
  have h := binary_wins arc label preds span legal init (by decide) independent
  exact h
theorem exact_value :
    (∃ a : V → V → Bool, Orientation 8 a ∧ Wins a (40-31)) ∧
    (∀ a : V → V → Bool, Orientation 8 a → ∀ k : Nat, Wins a k → k ≤ 40-31) :=
  ⟨⟨arc,orientation,upper⟩,Grid5x8A1.lower⟩
#print axioms exact_value
end Grid5x8A1Upper
