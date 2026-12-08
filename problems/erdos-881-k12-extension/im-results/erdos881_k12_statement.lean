import Lean

/-!
# Predicate-level formalization of the order-12 instance of Erdős Problem 881.

Sets are represented by predicates on Nat. IsInfinite is represented by
unboundedness, equivalent to infinitude for subsets of Nat. Sums use exactly
k terms, with repetition allowed.
-/

def sumFin : (k : Nat) → (Fin k → Nat) → Nat
  | 0, _ => 0
  | k + 1, f => f 0 + sumFin k (fun i => f i.succ)

/-- An asymptotic additive basis using exactly k summands. -/
def IsAsymptoticBasis (A : Nat → Prop) (k : Nat) : Prop :=
  ∃ N, ∀ n, N ≤ n → ∃ f : Fin k → Nat,
    (∀ i, A (f i)) ∧ sumFin k f = n

/-- A subset of Nat is infinite iff it is unbounded. -/
def IsInfinite (B : Nat → Prop) : Prop :=
  ∀ N, ∃ b, B b ∧ N ≤ b

def IsBounded (B : Nat → Prop) : Prop :=
  ∃ N, ∀ b, B b → b < N

/-- On Nat, unboundedness is exactly the negation of boundedness. -/
theorem isInfinite_iff_not_bounded (B : Nat → Prop) :
    IsInfinite B ↔ ¬ IsBounded B := by
  constructor
  · intro h ⟨N, hN⟩
    obtain ⟨b, hb, hNb⟩ := h N
    have hbN := hN b hb
    omega
  · intro h N
    apply Classical.byContradiction
    intro hNo
    have hBound : ∀ b, B b → b < N := by
      intro b hb
      apply Classical.byContradiction
      intro hnot
      have hNb : N ≤ b := by omega
      exact hNo ⟨b, hb, hNb⟩
    exact h ⟨N, hBound⟩

def IsSubset (B A : Nat → Prop) : Prop := ∀ n, B n → A n

def Delete (A B : Nat → Prop) : Nat → Prop := fun n => A n ∧ ¬ B n

/-- Minimality under deletion of every infinite subset. -/
def IsMinimalAsymptoticBasis (k : Nat) (A : Nat → Prop) : Prop :=
  IsAsymptoticBasis A k ∧
  ∀ B, IsSubset B A → IsInfinite B → ¬ IsAsymptoticBasis (Delete A B) k

/-- The order-12 counterexample problem: the k=12 instance fails. -/
def Order12Counterexample : Prop :=
  ∃ A, IsMinimalAsymptoticBasis 12 A ∧
    ∀ B, IsSubset B A → IsInfinite B →
      ¬ IsAsymptoticBasis (Delete A B) 13

/-- The universal statement of Erdős Problem 881 in the same convention. -/
def Erdos881Question : Prop :=
  ∀ k, 2 ≤ k → ∀ A, IsMinimalAsymptoticBasis k A →
    ∃ B, IsSubset B A ∧ IsInfinite B ∧
      IsAsymptoticBasis (Delete A B) (k + 1)

/-- The order-12 counterexample is precisely the negation of the k=12 instance. -/
theorem order12_counterexample_iff_not_instance :
    Order12Counterexample ↔
      ¬ (∀ A, IsMinimalAsymptoticBasis 12 A →
        ∃ B, IsSubset B A ∧ IsInfinite B ∧
          IsAsymptoticBasis (Delete A B) 13) := by
  constructor
  · intro h hAll
    obtain ⟨A, hMin, hNo⟩ := h
    obtain ⟨B, hBA, hInf, hBasis⟩ := hAll A hMin
    exact hNo B hBA hInf hBasis
  · intro h
    apply Classical.byContradiction
    intro hNot
    have hAll : ∀ A, IsMinimalAsymptoticBasis 12 A →
        ∃ B, IsSubset B A ∧ IsInfinite B ∧
          IsAsymptoticBasis (Delete A B) 13 := by
      intro A hMin
      apply Classical.byContradiction
      intro hNoB
      apply hNot
      refine ⟨A, hMin, ?_⟩
      intro B hBA hInf hBasis
      apply hNoB
      exact ⟨B, hBA, hInf, hBasis⟩
    exact h hAll

/-- A concrete order-12 counterexample refutes the universal Erdős 881 statement. -/
theorem order12_counterexample_refutes_question
    (h : Order12Counterexample) : ¬ Erdos881Question := by
  intro hQ
  obtain ⟨A, hMin, hNo⟩ := h
  obtain ⟨B, hBA, hInf, hBasis⟩ := hQ 12 (by omega) A hMin
  exact hNo B hBA hInf hBasis


/-- With zero in A, exact and at-most basis properties are equivalent. -/
theorem basis_conventions_iff {A : Nat → Prop} {k : Nat}
    (h0 : A 0) :
    IsAsymptoticBasis A k ↔ IsAtMostAsymptoticBasis A k := by
  constructor
  · exact exact_to_atMost
  · exact atMost_to_exact h0

/-- At-most minimality implies exact minimality when zero belongs to A. -/
theorem atMostMinimal_to_exactMinimal {A : Nat → Prop} {k : Nat}
    (h0 : A 0) (h : IsMinimalAtMostBasis k A) :
    IsMinimalAsymptoticBasis k A := by
  constructor
  · exact atMost_to_exact h0 h.1
  · intro B hBA hBinf hExact
    exact h.2 B hBA hBinf (exact_to_atMost hExact)

/-- Exact and at-most minimality coincide for zero-containing sets. -/
theorem minimal_conventions_iff {A : Nat → Prop} {k : Nat}
    (h0 : A 0) :
    IsMinimalAsymptoticBasis k A ↔ IsMinimalAtMostBasis k A := by
  constructor
  · exact exactMinimal_to_atMostMinimal h0
  · exact atMostMinimal_to_exactMinimal h0
