import Grid5x10A1
import GridBinary1
namespace Grid5x10A1Upper
open EternalGridCycleCert1 EternalGridRect1 EternalGridBinary1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 50
abbrev Cut := BitVec 12
def arcs : List (V × V) := [(0,1), (1,2), (1,11), (2,3), (3,4), (3,13), (4,5), (4,14), (5,6), (6,7), (6,16), (7,8), (8,9), (8,18), (9,19), (10,0), (11,10), (11,12), (12,2), (13,12), (13,14), (14,15), (14,24), (15,5), (16,15), (16,17), (17,7), (18,17), (18,19), (19,29), (20,10), (20,21), (21,11), (21,22), (21,31), (22,12), (22,32), (23,13), (23,22), (23,33), (24,23), (24,25), (24,34), (25,15), (25,26), (26,16), (26,27), (26,36), (27,17), (27,37), (28,18), (28,27), (28,38), (29,28), (29,39), (30,20), (31,30), (31,32), (32,42), (33,32), (33,34), (34,35), (34,44), (35,25), (36,35), (36,37), (37,47), (38,37), (38,39), (39,49), (40,30), (41,31), (41,40), (42,41), (43,33), (43,42), (44,43), (44,45), (45,35), (46,36), (46,45), (47,46), (48,38), (48,47), (49,48)]
def arc (u v : V) : Bool := arcs.contains (u,v)
theorem orientation : Orientation 10 arc := by unfold Orientation; decide
def label (v : V) : Cut := ([1, 1, 2, 2, 2, 64, 64, 128, 128, 128, 1, 9, 3, 6, 4, 64, 576, 192, 384, 256, 8, 8, 12, 4, 4, 512, 512, 768, 256, 256, 8, 40, 48, 20, 16, 512, 2560, 3072, 1280, 1024, 32, 32, 32, 16, 16, 2048, 2048, 2048, 1024, 1024] : List Cut)[v.val]!
def preds (v : V) : List V := ([[10], [0], [1, 12], [2], [3], [15], [5], [6, 17], [7], [8], [11, 20], [1, 21], [11, 13, 22], [3, 23], [4, 13], [16, 25], [6, 26], [16, 18, 27], [8, 28], [9, 18], [30], [20], [21, 23], [24], [14], [35], [25], [26, 28], [29], [19], [31, 40], [21, 41], [22, 31, 33], [23, 43], [24, 33], [36, 45], [26, 46], [27, 36, 38], [28, 48], [29, 38], [41], [42], [32, 43], [44], [34], [46], [47], [37, 48], [49], [39]] : List (List V))[v.val]!
theorem span : ∀ v, label v = xorSum label (preds v) := by decide
theorem legal : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true := by decide
def init : List V := [0, 2, 14, 20, 34, 40, 5, 7, 19, 25, 39, 45]
theorem independent : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false := by decide
theorem upper : Wins arc 12 := by
  have h := binary_wins arc label preds span legal init (by decide) independent
  exact h
theorem exact_value :
    (∃ a : V → V → Bool, Orientation 10 a ∧ Wins a (50-38)) ∧
    (∀ a : V → V → Bool, Orientation 10 a → ∀ k : Nat, Wins a k → k ≤ 50-38) :=
  ⟨⟨arc,orientation,upper⟩,Grid5x10A1.lower⟩
#print axioms exact_value
end Grid5x10A1Upper
