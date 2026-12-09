import Std

namespace DegreeUniformizationAgent29
abbrev Row := Nat → Bool

/-- Earlier row a, later row b: the forbidden identity may not occur. -/
def Good (a b : Row) : Prop :=
  ∀ i j : Nat, i < j → a i = true → b i = false →
    a j = false → b j = true → False

def Up (a : Row) : Prop := ∀ i j : Nat, i < j → a i = true → a j = true
def Down (a : Row) : Prop := ∀ i j : Nat, i < j → a i = false → a j = false

theorem up_left (a b : Row) (ha : Up a) : Good a b := by
  intro i j hij hai _ haj _
  have := ha i j hij hai
  simp_all

theorem down_right (a b : Row) (hb : Down b) : Good a b := by
  intro i j hij _ hbi _ hbj
  have := hb i j hij hbi
  simp_all

def upStep (t : Nat) : Row := fun j => decide (t ≤ j)
def downStep (t : Nat) : Row := fun j => decide (j < t)

theorem upStep_up (t : Nat) : Up (upStep t) := by
  intro i j hij hi
  simp [upStep] at hi ⊢
  omega

theorem downStep_down (t : Nat) : Down (downStep t) := by
  intro i j hij hi
  simp [downStep] at hi ⊢
  omega

theorem outside_padding_compatible (t s : Nat) (r : Row) :
    Good (upStep t) r ∧ Good r (downStep s) ∧
    Good (upStep t) (upStep s) ∧ Good (downStep t) (downStep s) ∧
    Good (upStep t) (downStep s) := by
  exact ⟨up_left _ _ (upStep_up _), down_right _ _ (downStep_down _),
    up_left _ _ (upStep_up _), down_right _ _ (downStep_down _),
    up_left _ _ (upStep_up _)⟩

/-- A new row is charged at a gap if it changes oppositely to the witness. -/
def OppositeFlip (a b : Row) (i j : Nat) : Prop :=
  (a i = true ∧ b i = false ∧ a j = false ∧ b j = true) ∨
  (a i = false ∧ b i = true ∧ a j = true ∧ b j = false)

theorem opposite_flip_unique (a b : Row) (i j k l : Nat)
    (hij : i < j) (hjk : j ≤ k) (hkl : k < l)
    (hg : Good a b ∨ Good b a)
    (hf : OppositeFlip a b i j) (hf' : OppositeFlip a b k l) : False := by
  rcases hg with h | h <;>
  rcases hf with ⟨ai,bi,aj,bj⟩ | ⟨ai,bi,aj,bj⟩ <;>
  rcases hf' with ⟨ak,bk,al,bl⟩ | ⟨ak,bk,al,bl⟩
  · exact h i j hij ai bi aj bj
  · exact h i j hij ai bi aj bj
  · exact h k l hkl ak bk al bl
  · by_cases eq : j = k
    · subst k; simp_all
    · exact h j k (by omega) aj bj ak bk
  · by_cases eq : j = k
    · subst k; simp_all
    · exact h j k (by omega) bj aj bk ak
  · exact h k l hkl bk ak bl al
  · exact h i j hij bi ai bj aj
  · exact h i j hij bi ai bj aj

theorem balanced_padding_step (x y u d : Nat) (hu : y - x ≤ d) :
    x + u + d = y + (u + (x-y)) + (d-(y-x)) := by omega

theorem rise_compensation (x y stay down up : Nat)
    (h : x + stay + down = y + stay + up) (hxy : x ≤ y) :
    y-x ≤ down := by omega

theorem fall_compensation (x y stay down up : Nat)
    (h : x + stay + down = y + stay + up) (hyx : y ≤ x) :
    x-y ≤ up := by omega

theorem quadratic_bound (m : Nat) (hm : m ≥ 2) :
    m*m ≤ (2*m-1)*(m-1) + 1 := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hm
  have h1 : 2 * (2 + t) - 1 = 3 + 2 * t := by omega
  have h2 : 2 + t - 1 = 1 + t := by omega
  rw [h1, h2]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

#print axioms outside_padding_compatible
#print axioms opposite_flip_unique
#print axioms balanced_padding_step
#print axioms rise_compensation
#print axioms fall_compensation
#print axioms quadratic_bound
end DegreeUniformizationAgent29
