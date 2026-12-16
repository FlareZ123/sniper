module

public import Erdos881.Recursion
public import Erdos881.LabelCount
public import Erdos881.B5

public section

open Finset

namespace Erdos881No

/-- The order-12 level interval, with the BEL phase boundary exponent gamma = 141. -/
@[expose] def lo (i : ℕ) : ℕ := 2 ^ (141 * i)

/-- The next level endpoint. -/
@[expose] def hi (i : ℕ) : ℕ := 2 ^ 141 * lo i

@[expose] def C1 : ℕ := 2 ^ 256

/-- An allowed label avoids the forbidden residue class modulo Q'. -/
@[expose] def Al (Q Q' b' z : ℕ) : Prop := ¬ Q * z ≡ b' [MOD Q']

/--
Phase-level invariant for the 11-slot BEL step: no nonempty sum of fewer than
11 elements of G lands in Ta, and no 11-element sum of G lands in H.
This is the invariant preserved by one phase adding 11 labels.
-/
@[expose] def PhaseForbFree11 (H Ta G : Finset ℕ) : Prop :=
  ∀ s : Multiset ℕ, s ≠ 0 → (∀ x ∈ s, x ∈ G) →
    (s.card < 11 → s.sum ∉ Ta) ∧ (s.card = 11 → s.sum ∉ H)

/--
Stage-level order-13 obstruction. It is a different invariant from
PhaseForbFree11; the stage must establish the phase invariant by additional
structure rather than silently identifying the two predicates.
-/
@[expose] def StageForbFree13 (H Ta G : Finset ℕ) : Prop :=
  ∀ s : Multiset ℕ, s ≠ 0 → (∀ x ∈ s, x ∈ G) →
    (s.card < 13 → s.sum ∉ Ta) ∧ (s.card = 13 → s.sum ∉ H)

/-- One order-12 BEL phase at level i: 10 small rows and one big row. -/
@[expose] def BELStmt : Prop :=
  ∀ (Q Q' b' i S0 : ℕ) (H Ta Old G U : Finset ℕ),
    1 ≤ Q → Nat.Coprime Q Q' → 1024 ≤ Q' →
    C1 * (S0 + 1) ≤ 2 ^ i →
    #H ≤ S0 → #Ta ≤ S0 →
    (∀ g ∈ G, Q * g ∈ Old) →
    B5 (Old : Set ℕ) →
    2 * #Old ≤ (2 ^ i) ^ 14 →
    #G ≤ 3200 * 8192 ^ i →
    PhaseForbFree11 H Ta G →
    (∀ u ∈ U, lo i ≤ u ∧ u ≤ hi i ∧ u ∉ H) →
    ∃ V Bad : Finset ℕ,
      (∀ z ∈ V, lo i < 64 * z ∧ z ≤ hi i ∧ Al Q Q' b' z) ∧
      #V ≤ 11 * 8192 ^ i ∧
      B5 (oldU Q Old V : Set ℕ) ∧
      PhaseForbFree11 H Ta (G ∪ V) ∧
      Bad ⊆ U ∧ 2 ^ i * #Bad ≤ #U ∧
      ∀ u ∈ U, u ∉ Bad → IsSum 11 (V : Set ℕ) u

end Erdos881No
