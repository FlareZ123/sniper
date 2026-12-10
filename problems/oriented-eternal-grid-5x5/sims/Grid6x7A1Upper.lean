import Grid6x7A1
import GridBinary1
namespace Grid6x7A1Upper
open EternalGridCycleCert1 EternalGridRect1 EternalGridBinary1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 42
abbrev Cut := BitVec 10
def arcs : List (V × V) := [(0,7), (1,0), (1,2), (2,9), (3,2), (4,3), (4,5), (5,6), (6,13), (7,8), (7,14), (8,1), (8,9), (8,15), (9,10), (9,16), (10,3), (10,17), (11,4), (11,10), (11,12), (12,5), (12,19), (13,12), (13,20), (14,21), (15,14), (15,16), (16,17), (16,23), (17,18), (18,11), (18,19), (19,20), (20,27), (21,22), (22,15), (22,23), (23,30), (24,17), (24,23), (24,31), (25,18), (25,24), (25,26), (26,19), (26,33), (27,26), (27,34), (28,21), (28,35), (29,22), (29,28), (29,30), (30,37), (31,30), (31,32), (32,25), (32,33), (33,34), (34,41), (35,36), (36,29), (36,37), (37,38), (38,31), (38,39), (39,32), (39,40), (40,33), (41,40)]
def arc (u v : V) : Bool := arcs.contains (u,v)
theorem orientation : Orientation 7 arc := by unfold Orientation; decide
def label (v : V) : Cut := ([1, 1, 24, 24, 16, 128, 128, 1, 1, 24, 8, 16, 128, 128, 2, 2, 24, 48, 16, 256, 256, 70, 2, 32, 32, 32, 256, 256, 68, 68, 4, 96, 32, 512, 512, 68, 68, 64, 64, 64, 512, 512] : List Cut)[v.val]!
def preds (v : V) : List V := ([[1], [8], [3], [4, 10], [11], [12], [5], [0], [7], [2], [9, 11], [18], [13], [6], [15], [22], [9], [10, 16, 24], [17, 25], [26], [19], [14, 28], [21, 29], [24], [25], [32], [27], [20], [29], [36], [23, 29, 31], [24, 38], [31, 39], [40], [33], [28], [35], [30, 36], [37], [38], [41], [34]] : List (List V))[v.val]!
theorem span : ∀ v, label v = xorSum label (preds v) := by decide
theorem legal : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true := by decide
def init : List V := [0, 14, 30, 10, 4, 23, 37, 5, 19, 33]
theorem independent : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false := by decide
theorem upper : Wins arc 10 := by
  have h := binary_wins arc label preds span legal init (by decide) independent
  exact h
theorem exact_value :
    (∃ a : V → V → Bool, Orientation 7 a ∧ Wins a (42-32)) ∧
    (∀ a : V → V → Bool, Orientation 7 a → ∀ k : Nat, Wins a k → k ≤ 42-32) :=
  ⟨⟨arc,orientation,upper⟩,Grid6x7A1.lower⟩
#print axioms exact_value
end Grid6x7A1Upper
