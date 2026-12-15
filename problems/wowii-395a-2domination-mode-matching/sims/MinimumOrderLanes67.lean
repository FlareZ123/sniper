import Std

namespace Wowii395aMinimumOrder67

/--
The graph-theoretic reduction in Agent49's minimum-order proof yields
2 * (M - L + b + 1) <= a + (k % 2) and a <= M.
Here L is the leaf count, M the modal multiplicity, a the number
of degree-two vertices, and b = mu(B). This file kernel-checks the
arithmetic consequence and the three remaining near-perfect lanes; it
does not formalize the preceding graph-theoretic reduction or the SAT
encodings.
-/
theorem modal_bound (M L a b p : Nat)
    (hLM : L <= M) (ha : a <= M)
    (hneed : 2 * (M - L + b + 1) <= a + p) :
    M + 2*b + 2 <= 2*L + p := by
  omega

/-- Odd core order 11, two leaves: only the three stated (M,a,b) rows. -/
theorem lane_11_2 (M a b : Nat)
    (hM : 2 <= M) (ha : a <= M)
    (hneed : 2 * (M - 2 + b + 1) <= a + 1) :
    (M = 2 ∧ b = 0 ∧ (a = 1 ∨ a = 2)) ∨
    (M = 3 ∧ b = 0 ∧ a = 3) := by
  have hbnd : M + 2*b + 2 <= 5 :=
    modal_bound M 2 a b 1 (by omega) ha hneed
  have hMcases : M = 2 ∨ M = 3 := by omega
  rcases hMcases with h | h
  · subst M
    have hb : b = 0 := by omega
    have hA : a = 1 ∨ a = 2 := by omega
    exact Or.inl ⟨rfl, hb, hA⟩
  · subst M
    have hb : b = 0 := by omega
    have hA : a = 3 := by omega
    exact Or.inr ⟨rfl, hb, hA⟩

/-- Odd core order 11, three leaves: all seven possible rows. -/
theorem lane_11_3 (M a b : Nat)
    (hM : 3 <= M) (ha : a <= M)
    (hneed : 2 * (M - 3 + b + 1) <= a + 1) :
    (M = 3 ∧ b = 0 ∧ (a = 1 ∨ a = 2 ∨ a = 3)) ∨
    (M = 3 ∧ b = 1 ∧ a = 3) ∨
    (M = 4 ∧ b = 0 ∧ (a = 3 ∨ a = 4)) ∨
    (M = 5 ∧ b = 0 ∧ a = 5) := by
  have hbnd : M + 2*b + 2 <= 7 :=
    modal_bound M 3 a b 1 (by omega) ha hneed
  have hMcases : M = 3 ∨ M = 4 ∨ M = 5 := by omega
  rcases hMcases with h | h | h
  · subst M
    have hb : b = 0 ∨ b = 1 := by omega
    rcases hb with hb | hb
    · have hA : a = 1 ∨ a = 2 ∨ a = 3 := by omega
      exact Or.inl ⟨rfl, hb, hA⟩
    · have hA : a = 3 := by omega
      exact Or.inr (Or.inl ⟨rfl, hb, hA⟩)
  · subst M
    have hb : b = 0 := by omega
    have hA : a = 3 ∨ a = 4 := by omega
    exact Or.inr (Or.inr (Or.inl ⟨rfl, hb, hA⟩))
  · subst M
    have hb : b = 0 := by omega
    have hA : a = 5 := by omega
    exact Or.inr (Or.inr (Or.inr ⟨rfl, hb, hA⟩))

/-- Even core order 12, two leaves: the sole possible row. -/
theorem lane_12_2 (M a b : Nat)
    (hM : 2 <= M) (ha : a <= M)
    (hneed : 2 * (M - 2 + b + 1) <= a) :
    M = 2 ∧ b = 0 ∧ a = 2 := by
  have hbnd : M + 2*b + 2 <= 4 :=
    modal_bound M 2 a b 0 (by omega) ha hneed
  have hM' : M = 2 := by omega
  subst M
  have hb : b = 0 := by omega
  have hA : a = 2 := by omega
  exact ⟨rfl, hb, hA⟩

/-- The isolated-degree-two lower bound is weaker than the total-degree-two
bound whenever b is nonnegative. -/
theorem isolated_count_bound_redundant (s b p a : Nat)
    (h : 2 * (s + b + 1) <= a + p) :
    2 * (s + 1) <= a + p := by
  omega

#print axioms modal_bound
#print axioms lane_11_2
#print axioms lane_11_3
#print axioms lane_12_2
#print axioms isolated_count_bound_redundant

end Wowii395aMinimumOrder67
