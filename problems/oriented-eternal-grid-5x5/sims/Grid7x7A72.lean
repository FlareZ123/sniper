import GridBinary1
namespace Grid7x7A72
open EternalGridBinary1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 49
abbrev Cut := BitVec 12
-- Row-major labels; the full orientation is A1's FVS-12 witness.
def incoming (v : V) : List V := (#[[1], [2, 8], [3], [4, 10], [5], [6, 12], [13], [0], [7, 9], [2], [9, 11], [4], [11, 13], [20], [7, 15], [8, 16, 22], [9, 17], [10, 18, 24], [11, 25], [12, 18, 26], [19, 27], [14], [21, 23], [16], [23, 25], [32], [25, 27], [34], [21, 29], [22, 30, 36], [23, 37], [24, 30, 38], [31, 39], [26, 32], [33, 41], [28], [35, 37], [44], [37, 39], [40, 46], [33, 41], [48], [35], [36, 42], [43], [38, 44], [45], [40, 46], [47]] : Array (List V))[v.val]!
def arc (u v : V) : Bool := (incoming v).contains u
-- No extra arcs, exactly one direction for every grid edge.
def adjacent (u v : V) : Bool :=
  (u.val / 7 == v.val / 7 && (u.val + 1 == v.val || v.val + 1 == u.val)) ||
  (u.val + 7 == v.val || v.val + 7 == u.val)
def Orientation (a : V → V → Bool) : Prop :=
  ∀ u v, (a u v || a v u) = adjacent u v ∧ (a u v && a v u) = false
def label (v : V) : Cut := (#[1, 1, 6, 6, 2, 2, 208, 1, 1, 6, 4, 2, 210, 208, 32, 32, 8, 14, 66, 16, 208, 32, 40, 8, 72, 64, 128, 192, 256, 288, 1032, 576, 64, 192, 192, 256, 1280, 1024, 1536, 512, 2048, 2048, 256, 1024, 1024, 512, 512, 2048, 2048] : Array Cut)[v.val]!
def preds (v : V) : List V := (#[[1], [8], [3], [4, 10], [5], [6, 12], [13], [0], [7], [2], [9, 11], [4], [11, 13], [20], [15], [16, 22], [9, 17], [10, 18, 24], [11, 25], [12, 18, 26], [19, 27], [14], [21, 23], [16], [23, 25], [32], [25, 27], [34], [21, 29], [22, 30, 36], [23, 37], [24, 30, 38], [31, 39], [26, 32], [33], [28], [35, 37], [44], [37, 39], [46], [41], [48], [35], [36, 42], [43], [38, 44], [45], [40], [47]] : Array (List V))[v.val]!
def init : List V := [0, 5, 10, 16, 19, 21, 25, 26, 28, 39, 43, 48]
theorem orientation : Orientation arc := by unfold Orientation; decide
theorem span : ∀ v, label v = xorSum label (preds v) := by decide
theorem legal : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true := by decide
theorem independent : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false := by decide
theorem upper : Wins arc 12 := by
  exact binary_wins arc label preds span legal init (by decide) independent
theorem exists_orientation_twelve_holes : ∃ a : V → V → Bool, Orientation a ∧ Wins a (49-37) :=
  ⟨arc,orientation,upper⟩
#print axioms orientation
#print axioms span
#print axioms legal
#print axioms independent
#print axioms upper
#print axioms exists_orientation_twelve_holes
end Grid7x7A72
