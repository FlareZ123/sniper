import GridPrune1
namespace Grid5x8A1
open EternalGridCycleCert1 EternalGridRect1 EternalGridPrune1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 40
def g0 : Group V := mkGroup [5, 9, 12, 14, 18, 25, 28, 30, 35] [[21, 22, 23, 31, 39, 38, 37, 29], [0, 1, 2, 10, 11, 19, 27, 26, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 11, 19, 27, 26, 34, 33, 32, 24, 16, 8], [2, 3, 11, 10]]
theorem card0 : g0.1.Nodup ∧ g0.1.length = 31 := by decide
theorem cover0 : groupCheck (near 8) g0.1 g0.2 = true := by decide
def g1 : Group V := mkGroup [9, 12, 14, 18, 21, 25, 28, 35, 38] [[0, 1, 2, 3, 11, 19, 27, 26, 34, 33, 32, 24, 16, 8], [2, 3, 11, 10], [0, 1, 2, 10, 11, 19, 27, 26, 34, 33, 32, 24, 16, 8], [22, 23, 31, 30]]
theorem card1 : g1.1.Nodup ∧ g1.1.length = 31 := by decide
theorem cover1 : groupCheck (near 8) g1.1 g1.2 = true := by decide
def g2 : Group V := mkGroup [4, 9, 11, 14, 21, 26, 28, 30, 33] [[5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 19, 20, 12, 13], [0, 1, 2, 10, 18, 17, 16, 8], [16, 17, 25, 24], [0, 1, 2, 10, 18, 17, 25, 24, 16, 8]]
theorem card2 : g2.1.Nodup ∧ g2.1.length = 31 := by decide
theorem cover2 : groupCheck (near 8) g2.1 g2.2 = true := by decide
def g3 : Group V := mkGroup [8, 10, 12, 14, 21, 24, 26, 28, 30] [[3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 19, 11], [17, 18, 19, 27, 35, 34, 33, 25], [3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 25, 17, 18, 19, 11], [1, 2, 3, 11, 19, 27, 35, 34, 33, 25, 17, 9], [1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 25, 17, 9], [1, 2, 3, 11, 19, 18, 17, 9], [1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 19, 18, 17, 9]]
theorem card3 : g3.1.Nodup ∧ g3.1.length = 31 := by decide
theorem cover3 : groupCheck (near 8) g3.1 g3.2 = true := by decide
def g4 : Group V := mkGroup [6, 9, 11, 13, 18, 21, 25, 27, 30] [[14, 15, 23, 22], [28, 29, 37, 36], [0, 1, 2, 3, 4, 12, 20, 28, 36, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 12, 20, 28, 29, 37, 36, 35, 34, 33, 32, 24, 16, 8]]
theorem card4 : g4.1.Nodup ∧ g4.1.length = 31 := by decide
theorem cover4 : groupCheck (near 8) g4.1 g4.2 = true := by decide
def g5 : Group V := mkGroup [4, 9, 11, 14, 21, 24, 26, 28, 30] [[5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 19, 20, 12, 13], [17, 18, 19, 27, 35, 34, 33, 25], [5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 25, 17, 18, 19, 20, 12, 13], [0, 1, 2, 10, 18, 17, 16, 8], [0, 1, 2, 10, 18, 19, 27, 35, 34, 33, 25, 17, 16, 8], [0, 1, 2, 10, 18, 19, 20, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 25, 17, 16, 8]]
theorem card5 : g5.1.Nodup ∧ g5.1.length = 31 := by decide
theorem cover5 : groupCheck (near 8) g5.1 g5.2 = true := by decide
def g6 : Group V := mkGroup [9, 10, 12, 14, 21, 25, 27, 28, 30] [[3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 26, 18, 19, 11], [16, 17, 18, 26, 34, 33, 32, 24], [3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 17, 18, 19, 11], [0, 1, 2, 3, 11, 19, 18, 26, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 11, 19, 18, 17, 16, 8], [0, 1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 26, 18, 17, 16, 8]]
theorem card6 : g6.1.Nodup ∧ g6.1.length = 31 := by decide
theorem cover6 : groupCheck (near 8) g6.1 g6.2 = true := by decide
def g7 : Group V := mkGroup [9, 12, 14, 16, 21, 25, 28, 30, 35] [[18, 19, 27, 26], [10, 11, 19, 18], [10, 11, 19, 27, 26, 18], [2, 3, 11, 10], [2, 3, 11, 19, 18, 10], [2, 3, 11, 19, 27, 26, 18, 10]]
theorem card7 : g7.1.Nodup ∧ g7.1.length = 31 := by decide
theorem cover7 : groupCheck (near 8) g7.1 g7.2 = true := by decide
def g8 : Group V := mkGroup [5, 9, 11, 14, 21, 25, 28, 30, 34] [[2, 3, 4, 12, 20, 19, 18, 10], [0, 1, 2, 3, 4, 12, 20, 19, 18, 17, 16, 8], [0, 1, 2, 10, 18, 17, 16, 8], [18, 19, 27, 26], [2, 3, 4, 12, 20, 19, 27, 26, 18, 10], [0, 1, 2, 3, 4, 12, 20, 19, 27, 26, 18, 17, 16, 8]]
theorem card8 : g8.1.Nodup ∧ g8.1.length = 31 := by decide
theorem cover8 : groupCheck (near 8) g8.1 g8.2 = true := by decide
def g9 : Group V := mkGroup [3, 8, 12, 14, 18, 21, 25, 28, 30] [[1, 2, 10, 9], [9, 10, 11, 19, 27, 35, 34, 33, 32, 24, 16, 17], [1, 2, 10, 11, 19, 27, 35, 34, 33, 32, 24, 16, 17, 9], [26, 27, 35, 34], [9, 10, 11, 19, 27, 26, 34, 33, 32, 24, 16, 17], [1, 2, 10, 11, 19, 27, 26, 34, 33, 32, 24, 16, 17, 9]]
theorem card9 : g9.1.Nodup ∧ g9.1.length = 31 := by decide
theorem cover9 : groupCheck (near 8) g9.1 g9.2 = true := by decide
def g10 : Group V := mkGroup [1, 4, 11, 14, 17, 21, 26, 28, 30] [[5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 19, 20, 12, 13], [24, 25, 33, 32], [8, 9, 10, 18, 19, 27, 35, 34, 33, 25, 24, 16], [5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 25, 24, 16, 8, 9, 10, 18, 19, 20, 12, 13], [8, 9, 10, 18, 19, 27, 35, 34, 33, 32, 24, 16], [5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8, 9, 10, 18, 19, 20, 12, 13]]
theorem card10 : g10.1.Nodup ∧ g10.1.length = 31 := by decide
theorem cover10 : groupCheck (near 8) g10.1 g10.2 = true := by decide
def g11 : Group V := mkGroup [4, 10, 14, 17, 19, 21, 25, 28, 30] [[0, 1, 9, 8], [26, 27, 35, 34], [1, 2, 3, 11, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8, 9], [0, 1, 2, 3, 11, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8], [1, 2, 3, 11, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 26, 34, 33, 32, 24, 16, 8, 9], [0, 1, 2, 3, 11, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 26, 34, 33, 32, 24, 16, 8]]
theorem card11 : g11.1.Nodup ∧ g11.1.length = 31 := by decide
theorem cover11 : groupCheck (near 8) g11.1 g11.2 = true := by decide
def g12 : Group V := mkGroup [2, 6, 11, 13, 18, 22, 25, 27, 29] [[30, 31, 39, 38], [0, 1, 9, 8], [8, 9, 17, 16], [0, 1, 9, 17, 16, 8]]
theorem card12 : g12.1.Nodup ∧ g12.1.length = 31 := by decide
theorem cover12 : groupCheck (near 8) g12.1 g12.2 = true := by decide
def g13 : Group V := mkGroup [9, 10, 14, 19, 21, 25, 26, 28, 30] [[4, 5, 13, 12], [3, 4, 12, 11], [3, 4, 5, 13, 12, 11], [0, 1, 2, 3, 11, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 11, 12, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 12, 13, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8]]
theorem card13 : g13.1.Nodup ∧ g13.1.length = 31 := by decide
theorem cover13 : groupCheck (near 8) g13.1 g13.2 = true := by decide
def g14 : Group V := mkGroup [9, 11, 13, 14, 18, 21, 25, 28, 30] [[4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 19, 20, 12], [26, 27, 35, 34], [4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 26, 27, 19, 20, 12], [0, 1, 2, 3, 4, 12, 20, 19, 27, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 12, 20, 19, 27, 26, 34, 33, 32, 24, 16, 8], [0, 1, 2, 3, 4, 5, 6, 7, 15, 23, 31, 39, 38, 37, 36, 35, 27, 26, 34, 33, 32, 24, 16, 8]]
theorem card14 : g14.1.Nodup ∧ g14.1.length = 31 := by decide
theorem cover14 : groupCheck (near 8) g14.1 g14.2 = true := by decide
def groups : List (Group V) := [g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13, g14]
theorem cards : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = 31 := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact card0
  · exact card1
  · exact card2
  · exact card3
  · exact card4
  · exact card5
  · exact card6
  · exact card7
  · exact card8
  · exact card9
  · exact card10
  · exact card11
  · exact card12
  · exact card13
  · exact card14
theorem covers : ∀ g ∈ groups, groupCheck (near 8) g.1 g.2 = true := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact cover0
  · exact cover1
  · exact cover2
  · exact cover3
  · exact cover4
  · exact cover5
  · exact cover6
  · exact cover7
  · exact cover8
  · exact cover9
  · exact cover10
  · exact cover11
  · exact cover12
  · exact cover13
  · exact cover14
theorem incompatible : prune groups.length (groups.map Prod.snd) = true := by decide
theorem lower (a : V → V → Bool) (ha : Orientation 8 a) (k : Nat) (hw : Wins a k) : k ≤ 9 := by
  have hh := prune_bound groups cards covers incompatible a ha k hw
  omega
#print axioms lower
end Grid5x8A1
