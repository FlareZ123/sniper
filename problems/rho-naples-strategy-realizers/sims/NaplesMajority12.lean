import Std

namespace NaplesMajority12

def majority (x y z : Bool) : Bool := (x && y) || (x && z) || (y && z)

-- If the untouched variable is independent of the two-variable update,
-- any collapsed edge contradicts a majority residual function.
theorem no_first_edge {A : Type} (f : Bool → Bool → A)
    (g : A → Bool → Bool)
    (h : ∀ x y z, g (f x y) z = majority x y z) (y : Bool) :
    f false y ≠ f true y := by
  intro e
  cases y
  · have h0 := h false false true
    have h1 := h true false true
    rw [e] at h0
    simp [majority] at h0 h1
    exact Bool.noConfusion (h0.symm.trans h1)
  · have h0 := h false true false
    have h1 := h true true false
    rw [e] at h0
    simp [majority] at h0 h1
    exact Bool.noConfusion (h0.symm.trans h1)

theorem no_second_edge {A : Type} (f : Bool → Bool → A)
    (g : A → Bool → Bool)
    (h : ∀ x y z, g (f x y) z = majority x y z) (x : Bool) :
    f x false ≠ f x true := by
  intro e
  cases x
  · have h0 := h false false true
    have h1 := h false true true
    rw [e] at h0
    simp [majority] at h0 h1
    exact Bool.noConfusion (h0.symm.trans h1)
  · have h0 := h true false false
    have h1 := h true true false
    rw [e] at h0
    simp [majority] at h0 h1
    exact Bool.noConfusion (h0.symm.trans h1)

-- A failure depending on a single block cannot be confined to the
-- losing corners of the majority cube.
theorem survival_one_block (s : Bool → Bool)
    (h : ∀ x y z, majority x y z = true → s x = true) :
    ∀ x, s x = true := by
  intro x
  exact h x true true (by cases x <;> rfl)

-- Local arithmetic model. 0 denotes an absent left candidate and
-- N denotes an absent right candidate; N exceeds all genuine holes.
def crossChoice (L a _N p q x : Nat) : Nat :=
  if L ≤ x ∧ x ≤ a then x
  else if L ≤ p then p
  else if a < x then x else q

-- A straddling block with an eligible low endpoint makes the right
-- neighbour irrelevant, for either value of its own bit.
theorem eligible_cross_local (L a N p q₁ q₂ x₀ x₁ : Nat)
    (h₀ : L ≤ x₀) (h₁ : x₀ ≤ a) (h₂ : a < x₁) (b : Bool) :
    crossChoice L a N p q₁ (if b then x₁ else x₀) =
    crossChoice L a N p q₂ (if b then x₁ else x₀) := by
  cases b <;> simp [crossChoice, h₀, h₁, h₂, Nat.not_le.mpr h₂]

-- With an ineligible low endpoint, every left block lies even
-- farther left. Thus the left neighbour is irrelevant.
theorem ineligible_cross_local (L a N p₁ p₂ q x₀ x₁ : Nat)
    (h₀ : x₀ < L) (h₁ : x₀ ≤ a) (h₂ : a < x₁)
    (h₃ : p₁ < x₀) (h₄ : p₂ < x₀) (b : Bool) :
    crossChoice L a N p₁ q (if b then x₁ else x₀) =
    crossChoice L a N p₂ q (if b then x₁ else x₀) := by
  have p₁L : ¬ L ≤ p₁ := by omega
  have p₂L : ¬ L ≤ p₂ := by omega
  have x₀L : ¬ L ≤ x₀ := by omega
  cases b <;> simp [crossChoice, p₁L, p₂L, x₀L, h₂, Nat.not_le.mpr h₂, Nat.not_lt.mpr h₁]

-- The rightmost candidate to the left of the preference controls
-- whether *any* predecessor exists. The comparison is universal in
-- the street length and positions.
theorem predecessor_dominates (L a p x : Nat)
    (hx : x ≤ p) (hp : p ≤ a) :
    (L ≤ x ∧ x ≤ a) → (L ≤ p ∧ p ≤ a) := by omega

theorem no_earlier_predecessor (L p x : Nat)
    (hx : x ≤ p) (hp : p < L) : x < L := by omega

-- Equal future states cannot carry distinct Boolean outcomes.
theorem distinct_state {A : Type} (f : A → Bool) (x y : A)
    (h₁ : f x = false) (h₂ : f y = true) : x ≠ y := by
  intro e
  rw [e, h₂] at h₁
  contradiction

#print axioms no_first_edge
#print axioms no_second_edge
#print axioms survival_one_block
#print axioms eligible_cross_local
#print axioms ineligible_cross_local
#print axioms predecessor_dominates
#print axioms no_earlier_predecessor
#print axioms distinct_state
end NaplesMajority12
