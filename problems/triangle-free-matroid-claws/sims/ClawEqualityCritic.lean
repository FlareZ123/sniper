import Std

namespace ClawEqualityCritic

-- A predicate containing a pair of the displayed triple.
def hasPair {V : Type} (P : V → Prop) (a b c : V) : Prop :=
  (P a ∧ P b) ∨ (P a ∧ P c) ∨ (P b ∧ P c)

def atMostThree {V : Type} (P : V → Prop) : Prop :=
  ∀ a b c d : V, P a → P b → P c → P d →
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d

theorem intersect_transitive {V : Type} (P Q : V → Prop) (a b c : V)
    (hp : hasPair P a b c) (hq : hasPair Q a b c) : ∃ x, P x ∧ Q x := by
  rcases hp with h | h | h <;> rcases hq with h' | h' | h' <;>
    first | exact ⟨a, h.1, h'.1⟩ | exact ⟨b, h.2, h'.1⟩ |
      exact ⟨b, h.2, h'.2⟩ | exact ⟨b, h.1, h'.2⟩ |
      exact ⟨c, h.2, h'.2⟩

-- If an edge meets both abc and abd in at least two vertices,
-- it contains ab, acd, or bcd.
theorem pair_cases {V : Type} (P : V → Prop) (a b c d : V)
    (h1 : hasPair P a b c) (h2 : hasPair P a b d) :
    (P a ∧ P b) ∨ (P a ∧ P c ∧ P d) ∨ (P b ∧ P c ∧ P d) := by
  unfold hasPair at *
  grind

theorem triple_exhausts {V : Type} (P : V → Prop) (a b c : V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hs : atMostThree P) (ha : P a) (hb : P b) (hc : P c) :
    ∀ x, P x → x = a ∨ x = b ∨ x = c := by
  intro x hx
  have h := hs a b c x ha hb hc hx
  grind

-- Once a nonstar edge acd is present, every other edge meeting the
-- three anchor edges in >=2 vertices lies on the same four vertices.
theorem nonstar_four {V : Type} (P : V → Prop) (a b c d : V)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hs : atMostThree P)
    (h1 : hasPair P a b c) (h2 : hasPair P a b d)
    (h3 : hasPair P a c d) : ∀ x, P x → x = a ∨ x = b ∨ x = c ∨ x = d := by
  intro x hx
  rcases pair_cases P a b c d h1 h2 with h | h | h
  · have hh : P c ∨ P d := by unfold hasPair at h3; grind
    rcases hh with hc | hd
    · have he := triple_exhausts P a b c hab hac hbc hs h.1 h.2 hc x hx
      grind
    · have he := triple_exhausts P a b d hab had hbd hs h.1 h.2 hd x hx
      grind
  · have he := triple_exhausts P a c d hac had hcd hs h.1 h.2.1 h.2.2 x hx
    grind
  · have he := triple_exhausts P b c d hbc hbd hcd hs h.1 h.2.1 h.2.2 x hx
    grind

theorem star_equality (k : Nat) (heq : 4 = k + 2 + k) : k = 1 := by omega

theorem block_counts (r t x y : Nat)
    (hr : r = 3*x + 4*y) (ht : 2*t = 2*x + 2*y) :
    x = 4*t-r ∧ y = r-3*t := by omega

-- Abstract deletion induction: the hypotheses isolate exactly the
-- hypergraph facts needed (degree sum and one-vertex deletion).
-- H is any class closed under the specified deletion.
theorem greedy5 {H : Type} (v m tau : H → Nat)
    (base : ∀ h, 6*tau h ≤ 2*v h + m h)
    (step : ∀ h, 3*m h ≤ 4*v h ∨ ∃ h',
      v h = v h'+1 ∧ m h ≥ m h'+5 ∧ tau h ≤ tau h'+1) :
    ∀ h, 33*tau h ≤ 13*v h + 4*m h := by
  have aux : ∀ k (h : H), v h ≤ k → 33*tau h ≤ 13*v h + 4*m h := by
    intro k
    induction k with
    | zero =>
      intro h hk
      rcases step h with hlo | ⟨h', hv, hm, ht⟩
      · have hb := base h
        omega
      · omega
    | succ k ih =>
      intro h hk
      rcases step h with hlo | ⟨h', hv, hm, ht⟩
      · have hb := base h
        omega
      · have hb := ih h' (by omega)
        omega
  intro h
  exact aux (v h) h (by omega)

theorem greedy6 {H : Type} (v m tau : H → Nat)
    (base : ∀ h, 33*tau h ≤ 13*v h + 4*m h)
    (step : ∀ h, 3*m h ≤ 5*v h ∨ ∃ h',
      v h = v h'+1 ∧ m h ≥ m h'+6 ∧ tau h ≤ tau h'+1) :
    ∀ h, 429*tau h ≤ 189*v h + 40*m h := by
  have aux : ∀ k (h : H), v h ≤ k → 429*tau h ≤ 189*v h + 40*m h := by
    intro k
    induction k with
    | zero =>
      intro h hk
      rcases step h with hlo | ⟨h', hv, hm, ht⟩
      · have hb := base h
        omega
      · omega
    | succ k ih =>
      intro h hk
      rcases step h with hlo | ⟨h', hv, hm, ht⟩
      · have hb := base h
        omega
      · have hb := ih h' (by omega)
        omega
  intro h
  exact aux (v h) h (by omega)

theorem claw_bound_rank5t (r n t tau : Nat)
    (hr : r = 5*t) (ht : tau + 2*t ≥ r) (hn : n ≥ r)
    (hb : 429*tau ≤ 189*r + 40*(n-r)) : 20*n ≥ 271*t := by omega

-- Equality forces even claw number, hence an odd cap makes the
-- Chvatal--McDiarmid inequality strict.
theorem odd_claw_strict (r n a k : Nat)
    (ha : a ≤ k) (hk : k % 2 = 1) (hb : 4*r ≤ n+4*a)
    (heq : 4*r = n+4*a → a % 2 = 0) : 4*r+1 ≤ n+4*k := by
  by_cases h : 4*r = n+4*a
  · have hpar := heq h
    omega
  · omega

theorem odd_extension_counts (r t x y : Nat)
    (hr : r = 3*x+4*y+1) (ht : x+y = t) :
    4*x+8*y+1+4*(2*t+1) = 4*r+1 := by omega

#print axioms intersect_transitive
#print axioms pair_cases
#print axioms triple_exhausts
#print axioms nonstar_four
#print axioms star_equality
#print axioms block_counts
#print axioms greedy5
#print axioms greedy6
#print axioms claw_bound_rank5t
#print axioms odd_claw_strict
#print axioms odd_extension_counts
end ClawEqualityCritic
