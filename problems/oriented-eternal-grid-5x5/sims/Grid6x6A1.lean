import GridRect1
namespace Grid6x6A1
open EternalGridCycleCert1 EternalGridRect1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 36
def g0 : Group V := mkGroup [4, 7, 9, 13, 16, 20, 25, 28, 33] [[0, 1, 2, 8, 14, 15, 21, 27, 26, 32, 31, 30, 24, 18, 12, 6]]
theorem card0 : g0.1.Nodup ∧ g0.1.length = 27 := by decide
theorem cover0 : groupCheck (near 6) g0.1 g0.2 = true := by decide
def g1 : Group V := mkGroup [7, 8, 10, 15, 19, 22, 24, 26, 34] [[0, 1, 2, 3, 4, 5, 11, 17, 23, 29, 28, 27, 21, 20, 14, 13, 12, 6]]
theorem card1 : g1.1.Nodup ∧ g1.1.length = 27 := by decide
theorem cover1 : groupCheck (near 6) g1.1 g1.2 = true := by decide
def groups : List (Group V) := [g0, g1]
theorem cards : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = 27 := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl
  · exact card0
  · exact card1
theorem covers : ∀ g ∈ groups, groupCheck (near 6) g.1 g.2 = true := by
  intro g hg
  simp only [groups,List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl
  · exact cover0
  · exact cover1
theorem incompatible : refute (groups.map Prod.snd) [] = true := by decide
theorem lower (a : V → V → Bool) (ha : Orientation 6 a) (k : Nat) (hw : Wins a k) : k ≤ 9 := by
  have hh := bound groups cards covers incompatible a ha k hw
  omega
#print axioms lower
end Grid6x6A1
