import GridRect1
namespace Grid6x7A1
open EternalGridCycleCert1 EternalGridRect1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 42
def g0 : Group V := mkGroup [5, 9, 11, 14, 17, 19, 23, 29, 31, 33] [[25, 26, 27, 34, 41, 40, 39, 32], [0, 1, 8, 7]]
theorem card0 : g0.1.Nodup ∧ g0.1.length = 32 := by decide
theorem cover0 : groupCheck (near 7) g0.1 g0.2 = true := by decide
def g1 : Group V := mkGroup [7, 10, 12, 15, 18, 20, 23, 29, 31, 33] [[25, 26, 27, 34, 41, 40, 39, 32], [1, 2, 9, 8]]
theorem card1 : g1.1.Nodup ∧ g1.1.length = 32 := by decide
theorem cover1 : groupCheck (near 7) g1.1 g1.2 = true := by decide
def g2 : Group V := mkGroup [8, 10, 12, 15, 18, 23, 26, 29, 31, 34] [[32, 33, 40, 39], [0, 1, 2, 9, 16, 17, 24, 25, 32, 39, 38, 37, 36, 35, 28, 21, 14, 7], [0, 1, 2, 9, 16, 17, 24, 25, 32, 33, 40, 39, 38, 37, 36, 35, 28, 21, 14, 7]]
theorem card2 : g2.1.Nodup ∧ g2.1.length = 32 := by decide
theorem cover2 : groupCheck (near 7) g2.1 g2.2 = true := by decide
def g3 : Group V := mkGroup [8, 10, 12, 16, 18, 22, 26, 31, 36, 39] [[0, 1, 2, 3, 4, 5, 6, 13, 20, 27, 34, 33, 32, 25, 24, 23, 30, 29, 28, 21, 14, 7], [33, 34, 41, 40], [0, 1, 2, 3, 4, 5, 6, 13, 20, 27, 34, 41, 40, 33, 32, 25, 24, 23, 30, 29, 28, 21, 14, 7]]
theorem card3 : g3.1.Nodup ∧ g3.1.length = 32 := by decide
theorem cover3 : groupCheck (near 7) g3.1 g3.2 = true := by decide
def g4 : Group V := mkGroup [3, 9, 12, 15, 18, 23, 26, 29, 31, 40] [[4, 5, 6, 13, 20, 27, 34, 33, 32, 25, 24, 17, 10, 11], [0, 1, 8, 7]]
theorem card4 : g4.1.Nodup ∧ g4.1.length = 32 := by decide
theorem cover4 : groupCheck (near 7) g4.1 g4.2 = true := by decide
def g5 : Group V := mkGroup [8, 10, 12, 18, 20, 21, 23, 29, 31, 33] [[25, 26, 27, 34, 41, 40, 39, 32], [0, 1, 2, 9, 16, 15, 14, 7]]
theorem card5 : g5.1.Nodup ∧ g5.1.length = 32 := by decide
theorem cover5 : groupCheck (near 7) g5.1 g5.2 = true := by decide
def g6 : Group V := mkGroup [7, 10, 12, 15, 18, 23, 26, 29, 31, 40] [[2, 3, 4, 5, 6, 13, 20, 27, 34, 33, 32, 25, 24, 17, 16, 9], [1, 2, 9, 8], [1, 2, 3, 4, 5, 6, 13, 20, 27, 34, 33, 32, 25, 24, 17, 16, 9, 8]]
theorem card6 : g6.1.Nodup ∧ g6.1.length = 32 := by decide
theorem cover6 : groupCheck (near 7) g6.1 g6.2 = true := by decide
def groups : List (Group V) := [g0, g1, g2, g3, g4, g5, g6]
theorem cards : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = 32 := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact card0
  · exact card1
  · exact card2
  · exact card3
  · exact card4
  · exact card5
  · exact card6
theorem covers : ∀ g ∈ groups, groupCheck (near 7) g.1 g.2 = true := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact cover0
  · exact cover1
  · exact cover2
  · exact cover3
  · exact cover4
  · exact cover5
  · exact cover6
theorem incompatible : refute (groups.map Prod.snd) [] = true := by decide
theorem lower (a : V → V → Bool) (ha : Orientation 7 a) (k : Nat) (hw : Wins a k) : k ≤ 10 := by
  have hh := bound groups cards covers incompatible a ha k hw
  omega
#print axioms lower
end Grid6x7A1
