import Lean

namespace TwoPlanes44

-- Counting positions, not distinct vector values.
theorem forced_intersection (i u : Nat) (hi : i ≤ 4) (hu : u ≤ 10)
    (h : i + u = 14) : i = 4 ∧ u = 10 := by omega

theorem outside_three (u n : Nat) (hu : u = 10) (hn : u+n = 13) : n=3 := by omega

-- The two separate proper zero subsets have beta value one each; their union
-- cannot be another proper zero subset with that value.
theorem affine_atom (a b c : Fin 5) (ha : a = 1) (hb : b = 1)
    (hc : c = 1) (h : a+b=c) : False := by
  subst a; subst b; subst c
  exact (by decide : (1 : Fin 5) + 1 ≠ 1) h

def zsf3 (a b c : Fin 5) : Prop :=
  a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧ a+b ≠ 0 ∧ a+c ≠ 0 ∧ b+c ≠ 0 ∧ a+b+c ≠ 0

instance (a b c : Fin 5) : Decidable (zsf3 a b c) := by unfold zsf3; infer_instance

def inSums (x a b c : Fin 5) : Prop :=
  x=0 ∨ x=a ∨ x=b ∨ x=c ∨ x=a+b ∨ x=a+c ∨ x=b+c ∨ x=a+b+c

instance (x a b c : Fin 5) : Decidable (inSums x a b c) := by unfold inSums; infer_instance

-- A mixed zero-sum-free triple covers the entire line in characteristic five.
theorem mixed_triple_cover : ∀ a b c : Fin 5,
    zsf3 a b c → ¬ (a=b ∧ b=c) → ∀ x : Fin 5, inSums x a b c := by decide

#print axioms forced_intersection
#print axioms outside_three
#print axioms affine_atom
#print axioms mixed_triple_cover

end TwoPlanes44
