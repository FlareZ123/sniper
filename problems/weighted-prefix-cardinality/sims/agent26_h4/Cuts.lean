import Std

namespace RankTail26

-- The exact linearization is valid on the Boolean cube, not merely numerically.
theorem booleanProductLower (x y : Nat) (hx : x ≤ 1) (hy : y ≤ 1) :
    x + y ≤ 1 + x * y := by
  have h1 : x = 0 ∨ x = 1 := by omega
  have h2 : y = 0 ∨ y = 1 := by omega
  rcases h1 with h | h <;> rcases h2 with k | k <;> simp [h,k]

-- If a whole incompatible pair rectangle contributes at least c normalized
-- lists to a slot, its two group counts are Boolean. This is stronger than
-- separately linearizing all constituent pair products.
theorem rectangleCut (fixed singleton other a b c : Nat)
    (ha : a ≤ 1) (hb : b ≤ 1)
    (h : fixed + singleton + other + c * (a*b) ≤ 1) :
    fixed + singleton + c*a + c*b ≤ 1+c := by
  have h1 : a = 0 ∨ a = 1 := by omega
  have h2 : b = 0 ∨ b = 1 := by omega
  rcases h1 with hA | hA <;> rcases h2 with hB | hB <;>
    simp [hA,hB] at h ⊢ <;> omega

private theorem sumZero (xs : List Nat) (h : ∀ x ∈ xs, x = 0) : xs.sum = 0 := by
  induction xs with
  | nil => simp
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht : ∀ x ∈ zs, x = 0 := by
      intro x hx
      exact h x (by simp [hx])
    simp [hz, ih ht]

-- A list of selected incompatible candidates has at most one selected member.
theorem incompatibleSum (xs : List Nat)
    (hbits : ∀ x ∈ xs, x ≤ 1)
    (hpair : xs.Pairwise (fun x y => x+y ≤ 1)) : xs.sum ≤ 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.pairwise_cons] at hpair
    have hb : x ≤ 1 := hbits x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 1 := by
      intro y hy
      exact hbits y (by simp [hy])
    have hs : xs.sum ≤ 1 := ih ht hpair.2
    have hx : x = 0 ∨ x = 1 := by omega
    rcases hx with hx | hx
    · simp [hx, hs]
    · have hzero : ∀ y ∈ xs, y = 0 := by
        intro y hy
        have hh := hpair.1 y hy
        omega
      have hh : xs.sum = 0 := sumZero xs hzero
      simp [hx,hh]

-- A transport potential is simply evaluated on the uniquely selected indices,
-- including a null index. The checked pointwise potential inequality suffices.
theorem transportPotential {I J : Type} (c : I → J → Int)
    (α : I → Int) (β : J → Int)
    (h : ∀ i j, α i + β j ≤ c i j) (i : I) (j : J) :
    α i + β j ≤ c i j := h i j

#print axioms booleanProductLower
#print axioms rectangleCut
#print axioms incompatibleSum
#print axioms transportPotential
end RankTail26
