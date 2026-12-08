module

public import Erdos881.Recursion
public import Erdos881.LabelCount
public import Erdos881.B5

public section

open Finset

namespace Erdos881No

/-- The order-12 level interval, with the boundary exponent gamma = 141. -/
@[expose] def lo (i : ℕ) : ℕ := 2 ^ (141 * i)

/-- The next level endpoint. -/
@[expose] def hi (i : ℕ) : ℕ := 2 ^ 141 * lo i

@[expose] def C1 : ℕ := 2 ^ 256

/-- An allowed label avoids the forbidden residue class modulo Q'. -/
@[expose] def Al (Q Q' b' z : ℕ) : Prop := ¬ Q * z ≡ b' [MOD Q']

/-- No nonempty multiset of fewer than 13 elements of G sums into Ta,
and no 13-element multiset of G sums into H. -/
@[expose] def ForbFree (H Ta G : Finset ℕ) : Prop :=
  ∀ s : Multiset ℕ, s ≠ 0 → (∀ x ∈ s, x ∈ G) →
    (s.card < 13 → s.sum ∉ Ta) ∧ (s.card = 13 → s.sum ∉ H)

/-- The set Old union Q times X. -/
@[expose] def oldU (Q : ℕ) (Old X : Finset ℕ) : Finset ℕ :=
  Old ∪ X.image (Q * ·)

/-- One order-12 phase at level i: 10 small rows and one big row. -/
@[expose] def BELStmt : Prop :=
  ∀ (Q Q' b' i S0 : ℕ) (H Ta Old G U : Finset ℕ),
    1 ≤ Q → Nat.Coprime Q Q' → 1024 ≤ Q' →
    C1 * (S0 + 1) ≤ 2 ^ i →
    #H ≤ S0 → #Ta ≤ S0 →
    (∀ g ∈ G, Q * g ∈ Old) →
    B5 (Old : Set ℕ) →
    #Old ≤ (4 ^ i) ^ 4 →
    #G ≤ 3200 * 8192 ^ i →
    ForbFree H Ta G →
    (∀ u ∈ U, lo i ≤ u ∧ u ≤ hi i ∧ u ∉ H) →
    ∃ V Bad : Finset ℕ,
      (∀ z ∈ V, lo i < 64 * z ∧ z ≤ hi i ∧ Al Q Q' b' z) ∧
      #V ≤ 11 * 8192 ^ i ∧
      B5 (oldU Q Old V : Set ℕ) ∧
      ForbFree H Ta (G ∪ V) ∧
      Bad ⊆ U ∧ 2 ^ i * #Bad ≤ #U ∧
      ∀ u ∈ U, u ∉ Bad → IsSum 11 (V : Set ℕ) u

end Erdos881No
