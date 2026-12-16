import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Sniper.StrictSeed130

def tags : List Nat := [0,2,8,13,14,32,36,39,56,65,74,91,94,98,116,117,122,128]

def witnesses : Array (Nat × Nat) := #[
  (2,128), (14,117), (0,2), (39,94), (36,98), (13,122), (8,128), (39,98), (0,8),
  (65,74), (2,8), (13,128), (14,128), (0,13), (0,14), (2,13), (2,14), (56,91),
  (32,116), (32,117), (56,94), (8,13), (8,14), (36,117), (32,122), (39,116), (39,117),
  (13,14), (36,122), (65,94), (32,128), (39,122), (0,32), (65,98), (2,32), (74,91),
  (0,36), (39,128), (2,36), (0,39), (8,32), (2,39), (56,116), (56,117), (8,36),
  (13,32), (14,32), (8,39), (56,122), (13,36), (14,36), (65,116), (13,39), (14,39),
  (56,128), (91,94), (0,56), (65,122), (2,56), (91,98), (74,116), (74,117), (94,98),
  (65,128), (8,56), (0,65), (74,122), (2,65), (32,36), (13,56), (14,56), (32,39),
  (74,128), (8,65), (0,74), (36,39), (2,74), (91,116), (13,65), (14,65), (94,116),
  (94,117), (8,74), (91,122), (98,116), (98,117), (94,122), (13,74), (14,74), (91,128),
  (98,122), (0,91), (36,56), (2,91), (0,94), (39,56), (2,94), (32,65), (0,98),
  (8,91), (2,98), (36,65), (8,94), (116,117), (13,91), (14,91), (8,98), (13,94),
  (14,94), (117,122), (36,74), (13,98), (14,98), (39,74), (116,128), (117,128), (0,116),
  (0,117), (2,116), (2,117), (122,128), (56,65), (0,122), (32,91), (2,122), (8,117),
  (32,94), (36,91), (0,128), (13,116)
]

def a (t : Fin 130) : Nat := (witnesses[t.val]!).1
def b (t : Fin 130) : Nat := (witnesses[t.val]!).2

theorem tags_size : tags.length = 18 := by decide

theorem tags_nodup : tags.Nodup := by decide

theorem tags_range : ∀ x ∈ tags, x < 130 := by decide

theorem certificate : ∀ t : Fin 130, a t ∈ tags ∧ b t ∈ tags ∧
    a t < 130 ∧ b t < 130 ∧ a t ≠ b t ∧ (a t + b t) % 130 = t.val := by decide

theorem strict_cover : ∀ t : Fin 130, ∃ x y : Fin 130,
    x.val ∈ tags ∧ y.val ∈ tags ∧ x ≠ y ∧ (x.val + y.val) % 130 = t.val := by
  intro t
  obtain ⟨ha, hb, hra, hrb, hne, hsum⟩ := certificate t
  exact ⟨⟨a t,hra⟩, ⟨b t,hrb⟩, ha, hb, fun h => hne (congrArg Fin.val h), hsum⟩

#print axioms strict_cover
#print axioms tags_size
#print axioms tags_nodup
#print axioms tags_range

end Sniper.StrictSeed130
