import Std

namespace MinLuckRuns19

/-- Prefix sums U and D count the original zeros and ones before run j. -/
def Edge (t : Nat) (U D : Nat → Nat) (even : Nat → Prop) (i j : Nat) : Prop :=
  i < j ∧ j ≤ t ∧ D j ≤ U (i+1) ∧
  ∀ r, i < r → r < j → even r

theorem suffixEdge {t : Nat} {U D : Nat → Nat} {even : Nat → Prop}
    (hU : ∀ a b, a ≤ b → U a ≤ U b) {i j k : Nat}
    (h : Edge t U D even i k) (hij : i ≤ j) (hjk : j < k) :
    Edge t U D even j k := by
  rcases h with ⟨_, hk, hcap, hp⟩
  exact ⟨hjk, hk, Nat.le_trans hcap (hU _ _ (by omega)),
    fun r hjr hrk => hp r (by omega) hrk⟩

theorem adjacentEdge {t : Nat} {U D : Nat → Nat} {even : Nat → Prop}
    (hDyck : ∀ j, j ≤ t → D j ≤ U j) {i : Nat} (hi : i < t) :
    Edge t U D even i (i+1) := by
  exact ⟨by omega, by omega, hDyck _ (by omega), fun r h1 h2 => False.elim (by omega)⟩

inductive Path (E : Nat → Nat → Prop) : Nat → Nat → Nat → Prop where
  | nil (i : Nat) : Path E i i 0
  | cons {i j t k : Nat} : E i j → Path E j t k → Path E i t (k+1)

/-- A feasible path can be started later, with no more edges, by truncating its
    first crossed edge. Only strict increase and suffix-closure are needed. -/
theorem truncatePath {E : Nat → Nat → Prop}
    (_inc : ∀ a b, E a b → a < b)
    (suffix : ∀ a b c, E a c → a ≤ b → b < c → E b c)
    {a t k : Nat} (p : Path E a t k) :
    ∀ b, a ≤ b → b ≤ t → ∃ l, l ≤ k ∧ Path E b t l := by
  induction p with
  | nil i =>
    intro b h1 h2
    have hb : b = i := by omega
    subst b
    exact ⟨0, Nat.le_refl _, Path.nil _⟩
  | @cons i j t k e p ih =>
    intro b hib hbt
    by_cases h : b < j
    · exact ⟨k+1, Nat.le_refl _, Path.cons (suffix i b j e hib h) p⟩
    · obtain ⟨l, hl, q⟩ := ih b (by omega) hbt
      exact ⟨l, by omega, q⟩

inductive GreedyPath (g : Nat → Nat) (t : Nat) : Nat → Nat → Prop where
  | done : GreedyPath g t t 0
  | next {i k : Nat} : i < t → GreedyPath g t (g i) k → GreedyPath g t i (k+1)

/-- Greedy farthest-edge choice uses no more edges than any feasible path. -/
theorem greedyOptimal {E : Nat → Nat → Prop} {g : Nat → Nat} {t : Nat}
    (inc : ∀ a b, E a b → a < b)
    (suffix : ∀ a b c, E a c → a ≤ b → b < c → E b c)
    (bound : ∀ a b, E a b → b ≤ t)
    (valid : ∀ a, a < t → E a (g a))
    (far : ∀ a b, E a b → b ≤ g a) :
    ∀ k a, Path E a t k → ∃ l, l ≤ k ∧ GreedyPath g t a l := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro a p
    cases p with
    | nil => exact ⟨0, Nat.le_refl _, GreedyPath.done⟩
    | cons e q =>
      rename_i j k'
      have hit : a < t := by
        have h1 := inc a j e
        have h2 := bound a j e
        omega
      have hg := bound a (g a) (valid a hit)
      obtain ⟨m, hm, r⟩ := truncatePath inc suffix q (g a) (far a j e) hg
      obtain ⟨l, hl, gr⟩ := ih m (by omega) _ r
      exact ⟨l+1, by omega, GreedyPath.next hit gr⟩

/-- The arithmetic crossing budget. A reverse step uses one original zero;
    at a prefix crossing no generated high survives. -/
theorem crossingBudget {zeros oldHigh gapHigh steps : Nat}
    (used : steps ≤ zeros) (removed : oldHigh + gapHigh ≤ steps) :
    gapHigh ≤ zeros - oldHigh := by omega

/-- A terminal run cannot be skipped since it has positive zero mass. -/
theorem finalHead {U D : Nat} (h : U = D) {laterZeros : Nat}
    (pos : 0 < laterZeros) (hsub : laterZeros ≤ U) : ¬ D ≤ U - laterZeros := by omega

#print axioms suffixEdge
#print axioms adjacentEdge
#print axioms truncatePath
#print axioms greedyOptimal
#print axioms crossingBudget
#print axioms finalHead

end MinLuckRuns19
