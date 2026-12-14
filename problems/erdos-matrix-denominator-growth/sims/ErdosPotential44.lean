import Std

namespace ErdosPotential44

def qsum {α : Type} : List α → (α → Rat) → Rat
  | [], _ => 0
  | a :: as, f => f a + qsum as f

theorem qsum_congr {α : Type} (as : List α) (f g : α → Rat)
    (h : ∀ a, f a = g a) : qsum as f = qsum as g := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [qsum, h a, ih]

theorem qsum_add {α : Type} (as : List α) (f g : α → Rat) :
    qsum as (fun a => f a + g a) = qsum as f + qsum as g := by
  induction as with
  | nil => simp only [qsum]; decide
  | cons a as ih => simp only [qsum, ih]; grind

theorem qsum_mul_left {α : Type} (as : List α) (c : Rat) (f : α → Rat) :
    qsum as (fun a => c * f a) = c * qsum as f := by
  induction as with
  | nil => simp [qsum]
  | cons a as ih => simp only [qsum, ih]; grind

theorem qsum_zero {α : Type} (as : List α) : qsum as (fun _ => 0) = 0 := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [qsum, ih, Rat.zero_add]

theorem qsum_swap {α β : Type} (as : List α) (bs : List β)
    (f : α → β → Rat) :
    qsum as (fun a => qsum bs (f a)) =
      qsum bs (fun b => qsum as (fun a => f a b)) := by
  induction as with
  | nil => simp only [qsum, qsum_zero]
  | cons a as ih =>
    simp only [qsum]
    rw [ih, ← qsum_add]

theorem qsum_map {α β : Type} (as : List α) (g : α → β) (f : β → Rat) :
    qsum (as.map g) f = qsum as (fun a => f (g a)) := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [List.map_cons, qsum, ih]

theorem qsum_perm {α : Type} {as bs : List α} (h : as.Perm bs)
    (f : α → Rat) : qsum as f = qsum bs f := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [qsum, ih]
  | swap a b as => simp only [qsum]; grind
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem qsum_le {α : Type} (as : List α) (f g : α → Rat)
    (h : ∀ a, f a ≤ g a) : qsum as f ≤ qsum as g := by
  induction as with
  | nil => exact Rat.le_refl
  | cons a as ih =>
    simp only [qsum]
    have ha := h a
    grind

def indices (n : Nat) : List (Fin n) := List.ofFn (fun i => i)

def IsPermutation (n : Nat) (σ : Fin n → Fin n) : Prop :=
  ((indices n).map σ).Perm (indices n)

def normSq (n : Nat) (E : Fin n → Fin n → Rat) : Rat :=
  qsum (indices n) (fun i => qsum (indices n) (fun j => E i j * E i j))

def diagonal (n : Nat) (E : Fin n → Fin n → Rat) (σ : Fin n → Fin n) : Rat :=
  qsum (indices n) (fun i => E i (σ i))

def DoublyStochastic (n : Nat) (E : Fin n → Fin n → Rat) : Prop :=
  (∀ i j, 0 ≤ E i j) ∧
  (∀ i, qsum (indices n) (E i) = 1) ∧
  (∀ j, qsum (indices n) (fun i => E i j) = 1)

-- Maximum equality is written as an upper bound on every actual permutation
-- diagonal together with a diagonal attaining it. This is equivalent to the
-- usual finite maximum, without an assumed abstract maximum functional.
def Erdos (n : Nat) (E : Fin n → Fin n → Rat) : Prop :=
  DoublyStochastic n E ∧
  (∀ σ, IsPermutation n σ → diagonal n E σ ≤ normSq n E) ∧
  (∃ σ, IsPermutation n σ ∧ diagonal n E σ = normSq n E)

theorem additive_energy (n : Nat) (E : Fin n → Fin n → Rat)
    (u v : Fin n → Rat)
    (hr : ∀ i, qsum (indices n) (E i) = 1)
    (hc : ∀ j, qsum (indices n) (fun i => E i j) = 1)
    (hs : ∀ i j, E i j ≠ 0 → E i j = u i + v j) :
    normSq n E = qsum (indices n) u + qsum (indices n) v := by
  have he (i j : Fin n) :
      E i j * E i j = u i * E i j + v j * E i j := by
    by_cases hz : E i j = 0
    · simp only [hz, Rat.mul_zero, Rat.zero_add]
    · have h := hs i j hz
      grind
  unfold normSq
  calc
    qsum (indices n) (fun i => qsum (indices n) (fun j => E i j * E i j)) =
        qsum (indices n) (fun i => qsum (indices n)
          (fun j => u i * E i j + v j * E i j)) := by
      apply qsum_congr
      intro i
      apply qsum_congr
      intro j
      exact he i j
    _ = qsum (indices n) u +
        qsum (indices n) (fun i => qsum (indices n) (fun j => v j * E i j)) := by
      have hrow (i : Fin n) :
          qsum (indices n) (fun j => u i * E i j + v j * E i j) =
          u i + qsum (indices n) (fun j => v j * E i j) := by
        rw [qsum_add, qsum_mul_left, hr]
        grind
      rw [qsum_congr _ _ _ hrow, qsum_add]
    _ = qsum (indices n) u + qsum (indices n) v := by
      rw [qsum_swap]
      congr 1
      apply qsum_congr
      intro j
      rw [qsum_mul_left, hc]
      grind

theorem permutation_potential_sum (n : Nat) (u v : Fin n → Rat)
    (σ : Fin n → Fin n) (hp : IsPermutation n σ) :
    qsum (indices n) (fun i => u i + v (σ i)) =
      qsum (indices n) u + qsum (indices n) v := by
  rw [qsum_add]
  congr 1
  rw [← qsum_map]
  exact qsum_perm hp v

theorem additive_erdos (n : Nat) (E : Fin n → Fin n → Rat)
    (u v : Fin n → Rat)
    (hr : ∀ i, qsum (indices n) (E i) = 1)
    (hc : ∀ j, qsum (indices n) (fun i => E i j) = 1)
    (hp : ∀ i j, 0 ≤ u i + v j)
    (hs : ∀ i j, E i j ≠ 0 → E i j = u i + v j)
    (τ : Fin n → Fin n) (hτ : IsPermutation n τ)
    (hw : ∀ i, E i (τ i) ≠ 0) : Erdos n E := by
  have hn : ∀ i j, 0 ≤ E i j := by
    intro i j
    by_cases hz : E i j = 0
    · rw [hz]
      exact Rat.le_refl
    · rw [hs i j hz]
      exact hp i j
  have henergy := additive_energy n E u v hr hc hs
  have hbound : ∀ i j, E i j ≤ u i + v j := by
    intro i j
    by_cases hz : E i j = 0
    · rw [hz]
      exact hp i j
    · rw [hs i j hz]
      exact Rat.le_refl
  refine ⟨⟨hn, hr, hc⟩, ?_, ?_⟩
  · intro σ hσ
    unfold diagonal
    calc
      qsum (indices n) (fun i => E i (σ i)) ≤
          qsum (indices n) (fun i => u i + v (σ i)) :=
        qsum_le _ _ _ (fun i => hbound i (σ i))
      _ = qsum (indices n) u + qsum (indices n) v :=
        permutation_potential_sum n u v σ hσ
      _ = normSq n E := henergy.symm
  · refine ⟨τ, hτ, ?_⟩
    unfold diagonal
    calc
      qsum (indices n) (fun i => E i (τ i)) =
          qsum (indices n) (fun i => u i + v (τ i)) :=
        qsum_congr _ _ _ (fun i => hs i (τ i) (hw i))
      _ = qsum (indices n) u + qsum (indices n) v :=
        permutation_potential_sum n u v τ hτ
      _ = normSq n E := henergy.symm

#print axioms additive_energy
#print axioms permutation_potential_sum
#print axioms additive_erdos

end ErdosPotential44
