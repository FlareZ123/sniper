import GridPrune1
namespace Grid5x11A1
open EternalGridCycleCert1 EternalGridRect1 EternalGridPrune1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 55
def g0 : Group V := mkGroup [6, 12, 14, 16, 18, 20, 24, 30, 34, 36, 38, 42, 50] [[40, 41, 52, 51], [28, 29, 40, 39], [0, 1, 2, 3, 4, 15, 26, 37, 48, 47, 46, 45, 44, 33, 22, 11]]
theorem card0 : g0.1.Nodup ∧ g0.1.length = 42 := by decide
theorem cover0 : groupCheck (near 11) g0.1 g0.2 = true := by decide
def g1 : Group V := mkGroup [12, 14, 16, 18, 20, 24, 26, 30, 34, 38, 40, 42, 47] [[6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 39, 28, 17], [0, 1, 2, 3, 4, 5, 6, 17, 28, 39, 50, 49, 48, 37, 36, 35, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 49, 48, 37, 36, 35, 46, 45, 44, 33, 22, 11]]
theorem card1 : g1.1.Nodup ∧ g1.1.length = 42 := by decide
theorem cover1 : groupCheck (near 11) g1.1 g1.2 = true := by decide
def g2 : Group V := mkGroup [8, 12, 14, 16, 18, 24, 28, 31, 34, 36, 38, 41, 43] [[9, 10, 21, 20], [39, 40, 51, 50], [0, 1, 2, 3, 4, 15, 26, 37, 48, 47, 46, 45, 44, 33, 22, 11]]
theorem card2 : g2.1.Nodup ∧ g2.1.length = 42 := by decide
theorem cover2 : groupCheck (near 11) g2.1 g2.2 = true := by decide
def g3 : Group V := mkGroup [3, 12, 16, 18, 20, 24, 26, 30, 34, 36, 39, 42, 51] [[6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 29, 28, 17], [37, 38, 49, 48], [0, 1, 2, 13, 14, 15, 4, 5, 6, 17, 28, 27, 38, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 13, 14, 15, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 29, 28, 27, 38, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 13, 14, 15, 4, 5, 6, 17, 28, 27, 38, 37, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 13, 14, 15, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 29, 28, 27, 38, 37, 48, 47, 46, 45, 44, 33, 22, 11]]
theorem card3 : g3.1.Nodup ∧ g3.1.length = 42 := by decide
theorem cover3 : groupCheck (near 11) g3.1 g3.2 = true := by decide
def g4 : Group V := mkGroup [12, 14, 16, 18, 21, 24, 28, 31, 34, 36, 38, 40, 42] [[8, 9, 20, 19], [4, 5, 6, 7, 8, 19, 30, 41, 52, 51, 50, 49, 48, 37, 26, 15], [4, 5, 6, 7, 8, 9, 20, 19, 30, 41, 52, 51, 50, 49, 48, 37, 26, 15], [0, 1, 2, 3, 4, 15, 26, 37, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 19, 30, 41, 52, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 20, 19, 30, 41, 52, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11]]
theorem card4 : g4.1.Nodup ∧ g4.1.length = 42 := by decide
theorem cover4 : groupCheck (near 11) g4.1 g4.2 = true := by decide
def g5 : Group V := mkGroup [12, 14, 16, 18, 20, 24, 28, 30, 34, 37, 42, 46, 51] [[38, 39, 50, 49], [25, 26, 27, 38, 49, 48, 47, 36], [25, 26, 27, 38, 39, 50, 49, 48, 47, 36], [4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 39, 38, 27, 26, 15], [4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 39, 50, 49, 38, 27, 26, 15], [4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 39, 38, 49, 48, 47, 36, 25, 26, 15], [4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 39, 50, 49, 48, 47, 36, 25, 26, 15]]
theorem card5 : g5.1.Nodup ∧ g5.1.length = 42 := by decide
theorem cover5 : groupCheck (near 11) g5.1 g5.2 = true := by decide
def g6 : Group V := mkGroup [2, 12, 14, 16, 18, 20, 26, 30, 33, 35, 38, 40, 42] [[6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 39, 28, 17], [36, 37, 48, 47], [23, 24, 25, 36, 47, 46, 45, 34], [23, 24, 25, 36, 37, 48, 47, 46, 45, 34]]
theorem card6 : g6.1.Nodup ∧ g6.1.length = 42 := by decide
theorem cover6 : groupCheck (near 11) g6.1 g6.2 = true := by decide
def g7 : Group V := mkGroup [12, 14, 16, 18, 20, 24, 26, 30, 34, 37, 39, 42, 52] [[27, 28, 29, 40, 51, 50, 49, 38], [35, 36, 47, 46], [0, 1, 2, 3, 4, 5, 6, 17, 28, 29, 40, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 17, 28, 27, 38, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 17, 28, 29, 40, 51, 50, 49, 48, 47, 36, 35, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 17, 28, 27, 38, 49, 48, 47, 36, 35, 46, 45, 44, 33, 22, 11]]
theorem card7 : g7.1.Nodup ∧ g7.1.length = 42 := by decide
theorem cover7 : groupCheck (near 11) g7.1 g7.2 = true := by decide
def g8 : Group V := mkGroup [12, 14, 16, 18, 20, 24, 28, 30, 34, 37, 39, 42, 47] [[40, 41, 52, 51], [4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 49, 38, 27, 26, 15], [4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 51, 50, 49, 38, 27, 26, 15], [0, 1, 2, 3, 4, 15, 26, 25, 36, 35, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 49, 38, 27, 26, 25, 36, 35, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 40, 51, 50, 49, 38, 27, 26, 25, 36, 35, 46, 45, 44, 33, 22, 11]]
theorem card8 : g8.1.Nodup ∧ g8.1.length = 42 := by decide
theorem cover8 : groupCheck (near 11) g8.1 g8.2 = true := by decide
def g9 : Group V := mkGroup [12, 14, 16, 18, 20, 26, 28, 30, 34, 36, 40, 42, 49] [[2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 39, 38, 37, 48, 47, 46, 35, 24, 13], [22, 23, 24, 35, 46, 45, 44, 33], [2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 39, 38, 37, 48, 47, 46, 45, 44, 33, 22, 23, 24, 13], [0, 1, 2, 13, 24, 35, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 39, 38, 37, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 13, 24, 23, 22, 11], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 21, 32, 43, 54, 53, 52, 51, 50, 39, 38, 37, 48, 47, 46, 35, 24, 23, 22, 11]]
theorem card9 : g9.1.Nodup ∧ g9.1.length = 42 := by decide
theorem cover9 : groupCheck (near 11) g9.1 g9.2 = true := by decide
def g10 : Group V := mkGroup [12, 15, 18, 20, 24, 26, 28, 32, 34, 36, 38, 40, 42] [[5, 6, 17, 16], [2, 3, 14, 13], [0, 1, 2, 3, 4, 5, 6, 7, 8, 19, 30, 41, 52, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 3, 4, 5, 16, 17, 6, 7, 8, 19, 30, 41, 52, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 13, 14, 3, 4, 5, 6, 7, 8, 19, 30, 41, 52, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11], [0, 1, 2, 13, 14, 3, 4, 5, 16, 17, 6, 7, 8, 19, 30, 41, 52, 51, 50, 49, 48, 47, 46, 45, 44, 33, 22, 11]]
theorem card10 : g10.1.Nodup ∧ g10.1.length = 42 := by decide
theorem cover10 : groupCheck (near 11) g10.1 g10.2 = true := by decide
def g11 : Group V := mkGroup [4, 12, 14, 16, 18, 20, 24, 28, 34, 36, 38, 41, 53] [[8, 9, 10, 21, 32, 31, 30, 19], [39, 40, 51, 50], [31, 32, 43, 42], [8, 9, 10, 21, 32, 43, 42, 31, 30, 19]]
theorem card11 : g11.1.Nodup ∧ g11.1.length = 42 := by decide
theorem cover11 : groupCheck (near 11) g11.1 g11.2 = true := by decide
def g12 : Group V := mkGroup [12, 15, 17, 20, 24, 27, 30, 34, 37, 39, 42, 46, 52] [[7, 8, 19, 18], [3, 4, 5, 6, 7, 18, 29, 40, 51, 50, 49, 48, 47, 36, 25, 14], [3, 4, 5, 6, 7, 8, 19, 18, 29, 40, 51, 50, 49, 48, 47, 36, 25, 14], [2, 3, 14, 13], [2, 3, 4, 5, 6, 7, 18, 29, 40, 51, 50, 49, 48, 47, 36, 25, 14, 13], [2, 3, 4, 5, 6, 7, 8, 19, 18, 29, 40, 51, 50, 49, 48, 47, 36, 25, 14, 13]]
theorem card12 : g12.1.Nodup ∧ g12.1.length = 42 := by decide
theorem cover12 : groupCheck (near 11) g12.1 g12.2 = true := by decide
def g13 : Group V := mkGroup [4, 12, 14, 16, 18, 20, 24, 28, 31, 34, 36, 38, 40] [[8, 9, 10, 21, 32, 43, 42, 41, 30, 19], [8, 9, 10, 21, 32, 43, 54, 53, 52, 41, 30, 19], [41, 42, 43, 54, 53, 52], [42, 43, 54, 53], [8, 9, 10, 21, 32, 43, 54, 53, 42, 41, 30, 19], [8, 9, 10, 21, 32, 43, 42, 53, 52, 41, 30, 19], [41, 42, 53, 52]]
theorem card13 : g13.1.Nodup ∧ g13.1.length = 42 := by decide
theorem cover13 : groupCheck (near 11) g13.1 g13.2 = true := by decide
def groups : List (Group V) := [g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13]
theorem cards : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = 42 := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
theorem covers : ∀ g ∈ groups, groupCheck (near 11) g.1 g.2 = true := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
theorem incompatible : prune groups.length (groups.map Prod.snd) = true := by decide
theorem lower (a : V → V → Bool) (ha : Orientation 11 a) (k : Nat) (hw : Wins a k) : k ≤ 13 := by
  have hh := prune_bound groups cards covers incompatible a ha k hw
  omega
#print axioms lower
end Grid5x11A1
