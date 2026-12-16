import Grid5x11A1
import GridBinary1
namespace Grid5x11A1Upper
open EternalGridCycleCert1 EternalGridRect1 EternalGridBinary1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 55
abbrev Cut := BitVec 13
def incoming (v : V) : List V := (#[[11], [0], [1, 13], [2], [3], [4, 16], [5], [6, 18], [7, 9], [20], [9], [12, 22], [1, 23], [12, 14, 24], [3, 25], [4, 14], [15, 17], [6], [17, 19], [8, 20], [21], [10], [33], [22], [23, 25], [26], [15], [16, 26, 38], [17, 27], [18, 28], [19, 29, 41], [20, 30, 42], [21, 31], [34, 44], [23, 45], [24, 34, 36], [25, 47], [26, 36], [37, 39, 49], [28, 50], [29, 39, 41], [52], [41, 43], [32], [45], [46], [35, 47], [48], [37], [48, 50], [51], [40, 52], [53], [42, 54], [43]] : Array (List V))[v.val]!
def arc (u v : V) : Bool := (incoming v).contains u
theorem orientation0 : ∀ v : V, (arc 0 v || arc v 0) = adjacent 11 0 v ∧ (arc 0 v && arc v 0) = false := by decide
theorem orientation1 : ∀ v : V, (arc 1 v || arc v 1) = adjacent 11 1 v ∧ (arc 1 v && arc v 1) = false := by decide
theorem orientation2 : ∀ v : V, (arc 2 v || arc v 2) = adjacent 11 2 v ∧ (arc 2 v && arc v 2) = false := by decide
theorem orientation3 : ∀ v : V, (arc 3 v || arc v 3) = adjacent 11 3 v ∧ (arc 3 v && arc v 3) = false := by decide
theorem orientation4 : ∀ v : V, (arc 4 v || arc v 4) = adjacent 11 4 v ∧ (arc 4 v && arc v 4) = false := by decide
theorem orientation5 : ∀ v : V, (arc 5 v || arc v 5) = adjacent 11 5 v ∧ (arc 5 v && arc v 5) = false := by decide
theorem orientation6 : ∀ v : V, (arc 6 v || arc v 6) = adjacent 11 6 v ∧ (arc 6 v && arc v 6) = false := by decide
theorem orientation7 : ∀ v : V, (arc 7 v || arc v 7) = adjacent 11 7 v ∧ (arc 7 v && arc v 7) = false := by decide
theorem orientation8 : ∀ v : V, (arc 8 v || arc v 8) = adjacent 11 8 v ∧ (arc 8 v && arc v 8) = false := by decide
theorem orientation9 : ∀ v : V, (arc 9 v || arc v 9) = adjacent 11 9 v ∧ (arc 9 v && arc v 9) = false := by decide
theorem orientation10 : ∀ v : V, (arc 10 v || arc v 10) = adjacent 11 10 v ∧ (arc 10 v && arc v 10) = false := by decide
theorem orientation11 : ∀ v : V, (arc 11 v || arc v 11) = adjacent 11 11 v ∧ (arc 11 v && arc v 11) = false := by decide
theorem orientation12 : ∀ v : V, (arc 12 v || arc v 12) = adjacent 11 12 v ∧ (arc 12 v && arc v 12) = false := by decide
theorem orientation13 : ∀ v : V, (arc 13 v || arc v 13) = adjacent 11 13 v ∧ (arc 13 v && arc v 13) = false := by decide
theorem orientation14 : ∀ v : V, (arc 14 v || arc v 14) = adjacent 11 14 v ∧ (arc 14 v && arc v 14) = false := by decide
theorem orientation15 : ∀ v : V, (arc 15 v || arc v 15) = adjacent 11 15 v ∧ (arc 15 v && arc v 15) = false := by decide
theorem orientation16 : ∀ v : V, (arc 16 v || arc v 16) = adjacent 11 16 v ∧ (arc 16 v && arc v 16) = false := by decide
theorem orientation17 : ∀ v : V, (arc 17 v || arc v 17) = adjacent 11 17 v ∧ (arc 17 v && arc v 17) = false := by decide
theorem orientation18 : ∀ v : V, (arc 18 v || arc v 18) = adjacent 11 18 v ∧ (arc 18 v && arc v 18) = false := by decide
theorem orientation19 : ∀ v : V, (arc 19 v || arc v 19) = adjacent 11 19 v ∧ (arc 19 v && arc v 19) = false := by decide
theorem orientation20 : ∀ v : V, (arc 20 v || arc v 20) = adjacent 11 20 v ∧ (arc 20 v && arc v 20) = false := by decide
theorem orientation21 : ∀ v : V, (arc 21 v || arc v 21) = adjacent 11 21 v ∧ (arc 21 v && arc v 21) = false := by decide
theorem orientation22 : ∀ v : V, (arc 22 v || arc v 22) = adjacent 11 22 v ∧ (arc 22 v && arc v 22) = false := by decide
theorem orientation23 : ∀ v : V, (arc 23 v || arc v 23) = adjacent 11 23 v ∧ (arc 23 v && arc v 23) = false := by decide
theorem orientation24 : ∀ v : V, (arc 24 v || arc v 24) = adjacent 11 24 v ∧ (arc 24 v && arc v 24) = false := by decide
theorem orientation25 : ∀ v : V, (arc 25 v || arc v 25) = adjacent 11 25 v ∧ (arc 25 v && arc v 25) = false := by decide
theorem orientation26 : ∀ v : V, (arc 26 v || arc v 26) = adjacent 11 26 v ∧ (arc 26 v && arc v 26) = false := by decide
theorem orientation27 : ∀ v : V, (arc 27 v || arc v 27) = adjacent 11 27 v ∧ (arc 27 v && arc v 27) = false := by decide
theorem orientation28 : ∀ v : V, (arc 28 v || arc v 28) = adjacent 11 28 v ∧ (arc 28 v && arc v 28) = false := by decide
theorem orientation29 : ∀ v : V, (arc 29 v || arc v 29) = adjacent 11 29 v ∧ (arc 29 v && arc v 29) = false := by decide
theorem orientation30 : ∀ v : V, (arc 30 v || arc v 30) = adjacent 11 30 v ∧ (arc 30 v && arc v 30) = false := by decide
theorem orientation31 : ∀ v : V, (arc 31 v || arc v 31) = adjacent 11 31 v ∧ (arc 31 v && arc v 31) = false := by decide
theorem orientation32 : ∀ v : V, (arc 32 v || arc v 32) = adjacent 11 32 v ∧ (arc 32 v && arc v 32) = false := by decide
theorem orientation33 : ∀ v : V, (arc 33 v || arc v 33) = adjacent 11 33 v ∧ (arc 33 v && arc v 33) = false := by decide
theorem orientation34 : ∀ v : V, (arc 34 v || arc v 34) = adjacent 11 34 v ∧ (arc 34 v && arc v 34) = false := by decide
theorem orientation35 : ∀ v : V, (arc 35 v || arc v 35) = adjacent 11 35 v ∧ (arc 35 v && arc v 35) = false := by decide
theorem orientation36 : ∀ v : V, (arc 36 v || arc v 36) = adjacent 11 36 v ∧ (arc 36 v && arc v 36) = false := by decide
theorem orientation37 : ∀ v : V, (arc 37 v || arc v 37) = adjacent 11 37 v ∧ (arc 37 v && arc v 37) = false := by decide
theorem orientation38 : ∀ v : V, (arc 38 v || arc v 38) = adjacent 11 38 v ∧ (arc 38 v && arc v 38) = false := by decide
theorem orientation39 : ∀ v : V, (arc 39 v || arc v 39) = adjacent 11 39 v ∧ (arc 39 v && arc v 39) = false := by decide
theorem orientation40 : ∀ v : V, (arc 40 v || arc v 40) = adjacent 11 40 v ∧ (arc 40 v && arc v 40) = false := by decide
theorem orientation41 : ∀ v : V, (arc 41 v || arc v 41) = adjacent 11 41 v ∧ (arc 41 v && arc v 41) = false := by decide
theorem orientation42 : ∀ v : V, (arc 42 v || arc v 42) = adjacent 11 42 v ∧ (arc 42 v && arc v 42) = false := by decide
theorem orientation43 : ∀ v : V, (arc 43 v || arc v 43) = adjacent 11 43 v ∧ (arc 43 v && arc v 43) = false := by decide
theorem orientation44 : ∀ v : V, (arc 44 v || arc v 44) = adjacent 11 44 v ∧ (arc 44 v && arc v 44) = false := by decide
theorem orientation45 : ∀ v : V, (arc 45 v || arc v 45) = adjacent 11 45 v ∧ (arc 45 v && arc v 45) = false := by decide
theorem orientation46 : ∀ v : V, (arc 46 v || arc v 46) = adjacent 11 46 v ∧ (arc 46 v && arc v 46) = false := by decide
theorem orientation47 : ∀ v : V, (arc 47 v || arc v 47) = adjacent 11 47 v ∧ (arc 47 v && arc v 47) = false := by decide
theorem orientation48 : ∀ v : V, (arc 48 v || arc v 48) = adjacent 11 48 v ∧ (arc 48 v && arc v 48) = false := by decide
theorem orientation49 : ∀ v : V, (arc 49 v || arc v 49) = adjacent 11 49 v ∧ (arc 49 v && arc v 49) = false := by decide
theorem orientation50 : ∀ v : V, (arc 50 v || arc v 50) = adjacent 11 50 v ∧ (arc 50 v && arc v 50) = false := by decide
theorem orientation51 : ∀ v : V, (arc 51 v || arc v 51) = adjacent 11 51 v ∧ (arc 51 v && arc v 51) = false := by decide
theorem orientation52 : ∀ v : V, (arc 52 v || arc v 52) = adjacent 11 52 v ∧ (arc 52 v && arc v 52) = false := by decide
theorem orientation53 : ∀ v : V, (arc 53 v || arc v 53) = adjacent 11 53 v ∧ (arc 53 v && arc v 53) = false := by decide
theorem orientation54 : ∀ v : V, (arc 54 v || arc v 54) = adjacent 11 54 v ∧ (arc 54 v && arc v 54) = false := by decide
theorem orientation : Orientation 11 arc := by
  intro u v
  have hu : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 ∨ u = 11 ∨ u = 12 ∨ u = 13 ∨ u = 14 ∨ u = 15 ∨ u = 16 ∨ u = 17 ∨ u = 18 ∨ u = 19 ∨ u = 20 ∨ u = 21 ∨ u = 22 ∨ u = 23 ∨ u = 24 ∨ u = 25 ∨ u = 26 ∨ u = 27 ∨ u = 28 ∨ u = 29 ∨ u = 30 ∨ u = 31 ∨ u = 32 ∨ u = 33 ∨ u = 34 ∨ u = 35 ∨ u = 36 ∨ u = 37 ∨ u = 38 ∨ u = 39 ∨ u = 40 ∨ u = 41 ∨ u = 42 ∨ u = 43 ∨ u = 44 ∨ u = 45 ∨ u = 46 ∨ u = 47 ∨ u = 48 ∨ u = 49 ∨ u = 50 ∨ u = 51 ∨ u = 52 ∨ u = 53 ∨ u = 54 := by omega
  rcases hu with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact orientation0 v
  · exact orientation1 v
  · exact orientation2 v
  · exact orientation3 v
  · exact orientation4 v
  · exact orientation5 v
  · exact orientation6 v
  · exact orientation7 v
  · exact orientation8 v
  · exact orientation9 v
  · exact orientation10 v
  · exact orientation11 v
  · exact orientation12 v
  · exact orientation13 v
  · exact orientation14 v
  · exact orientation15 v
  · exact orientation16 v
  · exact orientation17 v
  · exact orientation18 v
  · exact orientation19 v
  · exact orientation20 v
  · exact orientation21 v
  · exact orientation22 v
  · exact orientation23 v
  · exact orientation24 v
  · exact orientation25 v
  · exact orientation26 v
  · exact orientation27 v
  · exact orientation28 v
  · exact orientation29 v
  · exact orientation30 v
  · exact orientation31 v
  · exact orientation32 v
  · exact orientation33 v
  · exact orientation34 v
  · exact orientation35 v
  · exact orientation36 v
  · exact orientation37 v
  · exact orientation38 v
  · exact orientation39 v
  · exact orientation40 v
  · exact orientation41 v
  · exact orientation42 v
  · exact orientation43 v
  · exact orientation44 v
  · exact orientation45 v
  · exact orientation46 v
  · exact orientation47 v
  · exact orientation48 v
  · exact orientation49 v
  · exact orientation50 v
  · exact orientation51 v
  · exact orientation52 v
  · exact orientation53 v
  · exact orientation54 v
def label (v : V) : Cut := (#[1, 1, 2, 2, 2, 64, 64, 128, 4480, 4352, 4352, 1, 9, 3, 6, 4, 64, 64, 128, 128, 4352, 4352, 8, 8, 12, 4, 4, 1536, 1536, 1536, 2048, 256, 4096, 8, 40, 48, 20, 16, 1536, 512, 3072, 2048, 6144, 4096, 32, 32, 32, 16, 16, 1024, 1024, 1024, 2048, 2048, 4096] : Array Cut)[v.val]!
def preds (v : V) : List V := (#[[11], [0], [1, 13], [2], [3], [16], [5], [18], [7, 9], [20], [9], [12, 22], [1, 23], [12, 14, 24], [3, 25], [4, 14], [17], [6], [19], [8, 20], [21], [10], [33], [22], [23, 25], [26], [15], [38], [27], [28], [41], [20, 30, 42], [21, 31], [34, 44], [23, 45], [24, 34, 36], [25, 47], [26, 36], [39, 49], [28, 50], [29, 39, 41], [52], [41, 43], [32], [45], [46], [35, 47], [48], [37], [50], [51], [40, 52], [53], [42, 54], [43]] : Array (List V))[v.val]!
theorem span : ∀ v, label v = xorSum label (preds v) := by decide
theorem legal0 : ∀ u : V, u ∈ preds 0 → u ≠ 0 ∧ arc u 0 = true := by decide
theorem legal1 : ∀ u : V, u ∈ preds 1 → u ≠ 1 ∧ arc u 1 = true := by decide
theorem legal2 : ∀ u : V, u ∈ preds 2 → u ≠ 2 ∧ arc u 2 = true := by decide
theorem legal3 : ∀ u : V, u ∈ preds 3 → u ≠ 3 ∧ arc u 3 = true := by decide
theorem legal4 : ∀ u : V, u ∈ preds 4 → u ≠ 4 ∧ arc u 4 = true := by decide
theorem legal5 : ∀ u : V, u ∈ preds 5 → u ≠ 5 ∧ arc u 5 = true := by decide
theorem legal6 : ∀ u : V, u ∈ preds 6 → u ≠ 6 ∧ arc u 6 = true := by decide
theorem legal7 : ∀ u : V, u ∈ preds 7 → u ≠ 7 ∧ arc u 7 = true := by decide
theorem legal8 : ∀ u : V, u ∈ preds 8 → u ≠ 8 ∧ arc u 8 = true := by decide
theorem legal9 : ∀ u : V, u ∈ preds 9 → u ≠ 9 ∧ arc u 9 = true := by decide
theorem legal10 : ∀ u : V, u ∈ preds 10 → u ≠ 10 ∧ arc u 10 = true := by decide
theorem legal11 : ∀ u : V, u ∈ preds 11 → u ≠ 11 ∧ arc u 11 = true := by decide
theorem legal12 : ∀ u : V, u ∈ preds 12 → u ≠ 12 ∧ arc u 12 = true := by decide
theorem legal13 : ∀ u : V, u ∈ preds 13 → u ≠ 13 ∧ arc u 13 = true := by decide
theorem legal14 : ∀ u : V, u ∈ preds 14 → u ≠ 14 ∧ arc u 14 = true := by decide
theorem legal15 : ∀ u : V, u ∈ preds 15 → u ≠ 15 ∧ arc u 15 = true := by decide
theorem legal16 : ∀ u : V, u ∈ preds 16 → u ≠ 16 ∧ arc u 16 = true := by decide
theorem legal17 : ∀ u : V, u ∈ preds 17 → u ≠ 17 ∧ arc u 17 = true := by decide
theorem legal18 : ∀ u : V, u ∈ preds 18 → u ≠ 18 ∧ arc u 18 = true := by decide
theorem legal19 : ∀ u : V, u ∈ preds 19 → u ≠ 19 ∧ arc u 19 = true := by decide
theorem legal20 : ∀ u : V, u ∈ preds 20 → u ≠ 20 ∧ arc u 20 = true := by decide
theorem legal21 : ∀ u : V, u ∈ preds 21 → u ≠ 21 ∧ arc u 21 = true := by decide
theorem legal22 : ∀ u : V, u ∈ preds 22 → u ≠ 22 ∧ arc u 22 = true := by decide
theorem legal23 : ∀ u : V, u ∈ preds 23 → u ≠ 23 ∧ arc u 23 = true := by decide
theorem legal24 : ∀ u : V, u ∈ preds 24 → u ≠ 24 ∧ arc u 24 = true := by decide
theorem legal25 : ∀ u : V, u ∈ preds 25 → u ≠ 25 ∧ arc u 25 = true := by decide
theorem legal26 : ∀ u : V, u ∈ preds 26 → u ≠ 26 ∧ arc u 26 = true := by decide
theorem legal27 : ∀ u : V, u ∈ preds 27 → u ≠ 27 ∧ arc u 27 = true := by decide
theorem legal28 : ∀ u : V, u ∈ preds 28 → u ≠ 28 ∧ arc u 28 = true := by decide
theorem legal29 : ∀ u : V, u ∈ preds 29 → u ≠ 29 ∧ arc u 29 = true := by decide
theorem legal30 : ∀ u : V, u ∈ preds 30 → u ≠ 30 ∧ arc u 30 = true := by decide
theorem legal31 : ∀ u : V, u ∈ preds 31 → u ≠ 31 ∧ arc u 31 = true := by decide
theorem legal32 : ∀ u : V, u ∈ preds 32 → u ≠ 32 ∧ arc u 32 = true := by decide
theorem legal33 : ∀ u : V, u ∈ preds 33 → u ≠ 33 ∧ arc u 33 = true := by decide
theorem legal34 : ∀ u : V, u ∈ preds 34 → u ≠ 34 ∧ arc u 34 = true := by decide
theorem legal35 : ∀ u : V, u ∈ preds 35 → u ≠ 35 ∧ arc u 35 = true := by decide
theorem legal36 : ∀ u : V, u ∈ preds 36 → u ≠ 36 ∧ arc u 36 = true := by decide
theorem legal37 : ∀ u : V, u ∈ preds 37 → u ≠ 37 ∧ arc u 37 = true := by decide
theorem legal38 : ∀ u : V, u ∈ preds 38 → u ≠ 38 ∧ arc u 38 = true := by decide
theorem legal39 : ∀ u : V, u ∈ preds 39 → u ≠ 39 ∧ arc u 39 = true := by decide
theorem legal40 : ∀ u : V, u ∈ preds 40 → u ≠ 40 ∧ arc u 40 = true := by decide
theorem legal41 : ∀ u : V, u ∈ preds 41 → u ≠ 41 ∧ arc u 41 = true := by decide
theorem legal42 : ∀ u : V, u ∈ preds 42 → u ≠ 42 ∧ arc u 42 = true := by decide
theorem legal43 : ∀ u : V, u ∈ preds 43 → u ≠ 43 ∧ arc u 43 = true := by decide
theorem legal44 : ∀ u : V, u ∈ preds 44 → u ≠ 44 ∧ arc u 44 = true := by decide
theorem legal45 : ∀ u : V, u ∈ preds 45 → u ≠ 45 ∧ arc u 45 = true := by decide
theorem legal46 : ∀ u : V, u ∈ preds 46 → u ≠ 46 ∧ arc u 46 = true := by decide
theorem legal47 : ∀ u : V, u ∈ preds 47 → u ≠ 47 ∧ arc u 47 = true := by decide
theorem legal48 : ∀ u : V, u ∈ preds 48 → u ≠ 48 ∧ arc u 48 = true := by decide
theorem legal49 : ∀ u : V, u ∈ preds 49 → u ≠ 49 ∧ arc u 49 = true := by decide
theorem legal50 : ∀ u : V, u ∈ preds 50 → u ≠ 50 ∧ arc u 50 = true := by decide
theorem legal51 : ∀ u : V, u ∈ preds 51 → u ≠ 51 ∧ arc u 51 = true := by decide
theorem legal52 : ∀ u : V, u ∈ preds 52 → u ≠ 52 ∧ arc u 52 = true := by decide
theorem legal53 : ∀ u : V, u ∈ preds 53 → u ≠ 53 ∧ arc u 53 = true := by decide
theorem legal54 : ∀ u : V, u ∈ preds 54 → u ≠ 54 ∧ arc u 54 = true := by decide
theorem legal : ∀ v u, u ∈ preds v → u ≠ v ∧ arc u v = true := by
  intro v u
  have hall : ∀ v : V, v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 ∨ v = 12 ∨ v = 13 ∨ v = 14 ∨ v = 15 ∨ v = 16 ∨ v = 17 ∨ v = 18 ∨ v = 19 ∨ v = 20 ∨ v = 21 ∨ v = 22 ∨ v = 23 ∨ v = 24 ∨ v = 25 ∨ v = 26 ∨ v = 27 ∨ v = 28 ∨ v = 29 ∨ v = 30 ∨ v = 31 ∨ v = 32 ∨ v = 33 ∨ v = 34 ∨ v = 35 ∨ v = 36 ∨ v = 37 ∨ v = 38 ∨ v = 39 ∨ v = 40 ∨ v = 41 ∨ v = 42 ∨ v = 43 ∨ v = 44 ∨ v = 45 ∨ v = 46 ∨ v = 47 ∨ v = 48 ∨ v = 49 ∨ v = 50 ∨ v = 51 ∨ v = 52 ∨ v = 53 ∨ v = 54 := by decide
  have hv := hall v
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact legal0 u
  · exact legal1 u
  · exact legal2 u
  · exact legal3 u
  · exact legal4 u
  · exact legal5 u
  · exact legal6 u
  · exact legal7 u
  · exact legal8 u
  · exact legal9 u
  · exact legal10 u
  · exact legal11 u
  · exact legal12 u
  · exact legal13 u
  · exact legal14 u
  · exact legal15 u
  · exact legal16 u
  · exact legal17 u
  · exact legal18 u
  · exact legal19 u
  · exact legal20 u
  · exact legal21 u
  · exact legal22 u
  · exact legal23 u
  · exact legal24 u
  · exact legal25 u
  · exact legal26 u
  · exact legal27 u
  · exact legal28 u
  · exact legal29 u
  · exact legal30 u
  · exact legal31 u
  · exact legal32 u
  · exact legal33 u
  · exact legal34 u
  · exact legal35 u
  · exact legal36 u
  · exact legal37 u
  · exact legal38 u
  · exact legal39 u
  · exact legal40 u
  · exact legal41 u
  · exact legal42 u
  · exact legal43 u
  · exact legal44 u
  · exact legal45 u
  · exact legal46 u
  · exact legal47 u
  · exact legal48 u
  · exact legal49 u
  · exact legal50 u
  · exact legal51 u
  · exact legal52 u
  · exact legal53 u
  · exact legal54 u
def init : List V := [0, 2, 15, 22, 37, 44, 5, 7, 31, 39, 49, 30, 32]
theorem independent : ∀ e ∈ init, cross label (label e) e = true ∧
      ∀ g ∈ init, g ≠ e → cross label (label e) g = false := by decide
theorem upper : Wins arc 13 := by
  have h := binary_wins arc label preds span legal init (by decide) independent
  exact h
theorem exact_value :
    (∃ a : V → V → Bool, Orientation 11 a ∧ Wins a (55-42)) ∧
    (∀ a : V → V → Bool, Orientation 11 a → ∀ k : Nat, Wins a k → k ≤ 55-42) :=
  ⟨⟨arc,orientation,upper⟩,Grid5x11A1.lower⟩
#print axioms exact_value
end Grid5x11A1Upper
