import Std

namespace NonpartiteLinearity41

def swapAt {S T : Type} [DecidableEq S] (f : S → T) (a z x : S) : T :=
  if x = a then f z else if x = z then f a else f x

theorem swap_left {S T : Type} [DecidableEq S] (f : S → T) (a z : S) :
    swapAt f a z a = f z := by simp [swapAt]

theorem swap_right {S T : Type} [DecidableEq S] (f : S → T) (a z : S) :
    swapAt f a z z = f a := by
  by_cases h : a = z
  · subst z; simp [swapAt]
  · simp [swapAt, Ne.symm h]

theorem swap_other {S T : Type} [DecidableEq S] (f : S → T) (a z x : S)
    (ha : x ≠ a) (hz : x ≠ z) : swapAt f a z x = f x := by
  simp [swapAt, ha, hz]

/-- A newly created canonical event must use a touched domain. -/
theorem new_event_touches {I S T : Type} [DecidableEq S]
    (f : S → T) (a z : S) (dom : I → S) (img : I → T)
    (old : ¬ (∀ i, f (dom i) = img i))
    (new : ∀ i, swapAt f a z (dom i) = img i) :
    ∃ i, dom i = a ∨ dom i = z := by
  classical
  by_cases h : ∃ i, dom i = a ∨ dom i = z
  · exact h
  · exfalso
    apply old
    intro i
    have ha : dom i ≠ a := fun e => h ⟨i, Or.inl e⟩
    have hz : dom i ≠ z := fun e => h ⟨i, Or.inr e⟩
    rw [← swap_other f a z (dom i) ha hz]
    exact new i

/-- A forced-domain assignment in a new event must use the forced image;
all untouched assignments already held before forcing. -/
theorem case_at_a {I S T : Type} [DecidableEq S]
    (f : S → T) (a z : S) (b : T) (dom : I → S) (img : I → T)
    (hz : f z = b) (ia : I) (ha : dom ia = a)
    (new : ∀ i, swapAt f a z (dom i) = img i) :
    img ia = b ∧ (∀ i, dom i ≠ a → dom i ≠ z → f (dom i) = img i) := by
  constructor
  · have h := new ia
    rw [ha, swap_left, hz] at h
    exact h.symm
  · intro i h1 h2
    rw [← swap_other f a z (dom i) h1 h2]
    exact new i

/-- At the displaced domain the old image is precisely the forced image,
and the required new image was at the forced domain. -/
theorem case_at_z {I S T : Type} [DecidableEq S]
    (f : S → T) (a z : S) (b : T) (dom : I → S) (img : I → T)
    (hz : f z = b) (iz : I) (hd : dom iz = z)
    (new : ∀ i, swapAt f a z (dom i) = img i) :
    f z = b ∧ f a = img iz ∧
      (∀ i, dom i ≠ a → dom i ≠ z → f (dom i) = img i) := by
  refine ⟨hz, ?_, ?_⟩
  · have h := new iz
    rw [hd, swap_right] at h
    exact h
  · intro i h1 h2
    rw [← swap_other f a z (dom i) h1 h2]
    exact new i

/-- If both touched positions occur, the original canonical pattern is
obtained by reversing their two assignments. -/
theorem case_at_both {I S T : Type} [DecidableEq S]
    (f : S → T) (a z : S) (dom : I → S) (img : I → T)
    (ia iz : I) (ha : dom ia = a) (hz : dom iz = z)
    (new : ∀ i, swapAt f a z (dom i) = img i) :
    f z = img ia ∧ f a = img iz ∧
      (∀ i, dom i ≠ a → dom i ≠ z → f (dom i) = img i) := by
  have h1 := new ia
  have h2 := new iz
  rw [ha, swap_left] at h1
  rw [hz, swap_right] at h2
  refine ⟨h1, h2, ?_⟩
  intro i h1 h2
  rw [← swap_other f a z (dom i) h1 h2]
  exact new i

/-- Residual ordered-pair count after zero, one or two planted uses. -/
theorem residual_pair (d c : Int) (hc : 0 ≤ c ∧ c ≤ 2) :
    (d-c)*(d-c-1) = d*(d-1)-2*(d-1)*c+(if c=2 then 2 else 0) := by
  have h : c=0 ∨ c=1 ∨ c=2 := by omega
  rcases h with h | h | h <;> subst c <;> simp <;> grind

/-- The order-d terms in double-residual and planted-pair collision
intensities cancel before taking the limit. -/
theorem collision_cancellation (D x y : Rat) :
    (D*(1-x)+2*y)^2 + 2*(x*D^2-4*D*y) =
      D^2 + D^2*x^2 -4*D*y -4*D*x*y +4*y^2 := by
  grind

/-- The planted internal collision penalty makes the double-plant
exponent exactly twice the one-plant exponent. -/
theorem two_plant_factor (a b : Rat) :
    -(-2*a+4*b-4*b)-2*b = 2*(a-b) := by grind

#print axioms swap_left
#print axioms swap_right
#print axioms swap_other
#print axioms new_event_touches
#print axioms case_at_a
#print axioms case_at_z
#print axioms case_at_both
#print axioms residual_pair
#print axioms collision_cancellation
#print axioms two_plant_factor
end NonpartiteLinearity41
