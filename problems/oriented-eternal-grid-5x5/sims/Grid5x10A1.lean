import GridRect1
namespace Grid5x10A1
open EternalGridCycleCert1 EternalGridRect1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 50
def g0 : Group V := mkGroup [6, 11, 13, 15, 18, 22, 26, 31, 33, 35, 37, 38] [[7, 8, 9, 19, 29, 28, 27, 17], [0, 1, 2, 3, 4, 14, 24, 34, 44, 43, 42, 41, 40, 30, 20, 10]]
theorem card0 : g0.1.Nodup ∧ g0.1.length = 38 := by decide
theorem cover0 : groupCheck (near 10) g0.1 g0.2 = true := by decide
def g1 : Group V := mkGroup [11, 13, 15, 17, 19, 22, 26, 31, 33, 35, 37, 38] [[4, 5, 6, 7, 8, 18, 28, 29, 39, 49, 48, 47, 46, 45, 44, 34, 24, 14], [0, 1, 2, 3, 4, 14, 24, 34, 44, 43, 42, 41, 40, 30, 20, 10], [0, 1, 2, 3, 4, 5, 6, 7, 8, 18, 28, 29, 39, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 30, 20, 10]]
theorem card1 : g1.1.Nodup ∧ g1.1.length = 38 := by decide
theorem cover1 : groupCheck (near 10) g1.1 g1.2 = true := by decide
def g2 : Group V := mkGroup [3, 11, 15, 16, 18, 22, 24, 27, 31, 33, 36, 38] [[34, 35, 45, 44], [0, 1, 2, 12, 13, 14, 4, 5, 6, 7, 8, 9, 19, 29, 39, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 30, 20, 10], [0, 1, 2, 12, 13, 14, 4, 5, 6, 7, 8, 9, 19, 29, 39, 49, 48, 47, 46, 45, 35, 34, 44, 43, 42, 41, 40, 30, 20, 10]]
theorem card2 : g2.1.Nodup ∧ g2.1.length = 38 := by decide
theorem cover2 : groupCheck (near 10) g2.1 g2.2 = true := by decide
def g3 : Group V := mkGroup [11, 13, 15, 16, 18, 22, 27, 31, 34, 36, 38, 42] [[4, 5, 6, 7, 8, 9, 19, 29, 39, 49, 48, 47, 46, 45, 35, 25, 24, 14], [23, 24, 25, 35, 45, 44, 43, 33], [4, 5, 6, 7, 8, 9, 19, 29, 39, 49, 48, 47, 46, 45, 44, 43, 33, 23, 24, 14]]
theorem card3 : g3.1.Nodup ∧ g3.1.length = 38 := by decide
theorem cover3 : groupCheck (near 10) g3.1 g3.2 = true := by decide
def groups : List (Group V) := [g0, g1, g2, g3]
theorem cards : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = 38 := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl
  · exact card0
  · exact card1
  · exact card2
  · exact card3
theorem covers : ∀ g ∈ groups, groupCheck (near 10) g.1 g.2 = true := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl
  · exact cover0
  · exact cover1
  · exact cover2
  · exact cover3
theorem incompatible : refute (groups.map Prod.snd) [] = true := by decide
theorem lower (a : V → V → Bool) (ha : Orientation 10 a) (k : Nat) (hw : Wins a k) : k ≤ 12 := by
  have hh := bound groups cards covers incompatible a ha k hw
  omega
#print axioms lower
end Grid5x10A1
