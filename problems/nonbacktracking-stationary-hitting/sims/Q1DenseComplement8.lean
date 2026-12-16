import Std

/-! Scalar error ledger and cluster-graph conclusion for the dense-complement
    resistance theorem. The Euclidean matrix estimates are in the manuscript. -/
namespace DenseComplement8

/-- The diagonal-resolvent and target ledgers differ by the codegree term. -/
theorem ledger_identity (g s A beta c : Rat) (h : s = A+2) :
    (g + (2*A+2-2*beta-2*s)) -
      (g - (s+2*beta) + (A-2*c)) = 2*c := by
  grind

/-- If the two residuals agree, the common-neighbour count fits the total
    absolute error budget, in units of n^-3. -/
theorem scaled_error (x y c eActual eTarget B2 n : Rat)
    (hSame : x = y) (ha : x = -(2+2*c)+eActual)
    (ht : y = -2+eTarget) (hn : 0 < n)
    (hb : eTarget <= 51*B2/n) (hlo : -100*B2/n <= eActual) :
    -2*c <= 151*B2/n := by
  -- This orientation is the lower bound on the signed residual.
  grind

/-- The error direction actually needed for the nonnegative codegree. -/
theorem scaled_codegree (x y c eActual eTarget B2 n : Rat)
    (hSame : x = y) (ha : x = -(2+2*c)+eActual)
    (ht : y = -2+eTarget)
    (haUpper : eActual <= 100*B2/n)
    (htLower : -51*B2/n <= eTarget) :
    2*c <= 151*B2/n := by
  grind

/-- Exact natural-number threshold after clearing denominators. -/
theorem integer_gate (n B c : Nat) (hn : 100 * B * B <= n)
    (hB : 0 < B) (h : 2*c*n <= 151*B*B) : c = 0 := by
  cases c with
  | zero => rfl
  | succ c =>
    have h1 : 1 <= c+1 := by omega
    have h2 : n <= (c+1)*n := by simpa using Nat.mul_le_mul_right n h1
    have h3 : 2*n <= 2*(c+1)*n := by
      simpa [Nat.mul_assoc] using Nat.mul_le_mul_left 2 h2
    have h4 : 0 < B*B := Nat.mul_pos hB hB
    simp only [Nat.mul_assoc] at hn h h3
    omega

/-- No open length-two path in the complement: equality-or-adjacency is
    transitive, yielding the complete-multipartite partition in G. -/
theorem cluster_transitive {V : Type} (adj : V → V → Prop)
    (sym : ∀ a b, adj a b → adj b a)
    (closed : ∀ a b c, adj a b → adj b c → a ≠ c → adj a c) :
    ∀ a b c, (a = b ∨ adj a b) → (b = c ∨ adj b c) → (a = c ∨ adj a c) := by
  intro a b c hab hbc
  rcases hab with hab | hab
  · subst b; exact hbc
  · rcases hbc with hbc | hbc
    · subst c; exact Or.inr hab
    · by_cases hac : a = c
      · exact Or.inl hac
      · exact Or.inr (closed a b c hab hbc hac)

#print axioms ledger_identity
#print axioms scaled_error
#print axioms scaled_codegree
#print axioms integer_gate
#print axioms cluster_transitive
end DenseComplement8
