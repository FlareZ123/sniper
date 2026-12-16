import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Sniper.StrictSeed99

def tags : List Nat := [3,6,11,12,22,24,44,48,51,55,75,77,87,88,93,96]

def witnesses : Array (Nat × Nat) := #[
  (3,96), (12,88), (24,77), (6,96), (48,55), (11,93), (12,93), (51,55), (11,96),
  (3,6), (22,87), (22,88), (24,87), (24,88), (3,11), (3,12), (22,93), (6,11),
  (6,12), (22,96), (44,75), (24,96), (44,77), (11,12), (48,75), (3,22), (48,77),
  (3,24), (6,22), (51,77), (6,24), (55,75), (44,87), (11,22), (12,22), (11,24),
  (12,24), (48,88), (44,93), (51,87), (51,88), (44,96), (48,93), (55,87), (55,88),
  (48,96), (22,24), (3,44), (51,96), (55,93), (6,44), (3,48), (55,96), (75,77),
  (3,51), (11,44), (12,44), (6,51), (3,55), (11,48), (12,48), (6,55), (11,51),
  (12,51), (75,88), (77,87), (11,55), (12,55), (24,44), (75,93), (22,48), (77,93),
  (24,48), (22,51), (77,96), (24,51), (87,88), (22,55), (3,75), (24,55), (3,77),
  (6,75), (88,93), (6,77), (87,96), (88,96), (11,75), (12,75), (11,77), (12,77),
  (3,87), (3,88), (44,48), (6,87), (6,88), (44,51), (3,93), (22,75), (11,87)
]

def a (t : Fin 99) : Nat := (witnesses[t.val]!).1
def b (t : Fin 99) : Nat := (witnesses[t.val]!).2

theorem tags_size : tags.length = 16 := by decide

theorem tags_nodup : tags.Nodup := by decide

theorem tags_range : ∀ x ∈ tags, x < 99 := by decide

theorem certificate : ∀ t : Fin 99, a t ∈ tags ∧ b t ∈ tags ∧
    a t < 99 ∧ b t < 99 ∧ a t ≠ b t ∧ (a t + b t) % 99 = t.val := by decide

theorem strict_cover : ∀ t : Fin 99, ∃ x y : Fin 99,
    x.val ∈ tags ∧ y.val ∈ tags ∧ x ≠ y ∧ (x.val + y.val) % 99 = t.val := by
  intro t
  obtain ⟨ha, hb, hra, hrb, hne, hsum⟩ := certificate t
  exact ⟨⟨a t,hra⟩, ⟨b t,hrb⟩, ha, hb, fun h => hne (congrArg Fin.val h), hsum⟩

#print axioms strict_cover
#print axioms tags_size
#print axioms tags_nodup
#print axioms tags_range

end Sniper.StrictSeed99
