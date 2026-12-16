import Std

namespace BimoduleMatching99

variable {H Y A : Type} (U : H → A → Prop) (V : Y → A → Prop) (NZ : A → Prop)

def Incl (P Q : A → Prop) : Prop := ∀ a, P a → Q a
def Same (P Q : A → Prop) : Prop := ∀ a, P a ↔ Q a

-- Only the abstract witness-submodule incidence part is formalized here.
-- The manuscript proves the division-ring pencil and length statements.
theorem mutual_inclusions_match
    (un : ∀ h, ∃ a, NZ a ∧ U h a)
    (vn : ∀ y, ∃ a, NZ a ∧ V y a)
    (ud : ∀ h h', h ≠ h' → ∀ a, NZ a → U h a → ¬ U h' a)
    (vd : ∀ y y', y ≠ y' → ∀ a, NZ a → V y a → ¬ V y' a)
    (forward : ∀ h, ∃ y, Incl (V y) (U h))
    (backward : ∀ y, ∃ h, Incl (U h) (V y)) :
    (∀ h, ∃ y, Same (U h) (V y) ∧ ∀ z, Same (U h) (V z) → z = y) ∧
    (∀ y, ∃ h, Same (U h) (V y) ∧ ∀ g, Same (U g) (V y) → g = h) := by
  classical
  constructor
  · intro h
    obtain ⟨y, hy⟩ := forward h
    obtain ⟨g, hg⟩ := backward y
    obtain ⟨a, na, ua⟩ := un g
    have ge : g = h := by
      apply Classical.byContradiction
      intro hn
      exact ud g h hn a na ua (hy a (hg a ua))
    subst g
    refine ⟨y, fun a => ⟨hg a, hy a⟩, ?_⟩
    intro z hz
    obtain ⟨b, nb, vb⟩ := vn z
    apply Classical.byContradiction
    intro hn
    exact vd z y hn b nb vb (hg b ((hz b).mpr vb))
  · intro y
    obtain ⟨h, hh⟩ := backward y
    obtain ⟨z, hz⟩ := forward h
    obtain ⟨a, na, va⟩ := vn z
    have ze : z = y := by
      apply Classical.byContradiction
      intro hn
      exact vd z y hn a na va (hh a (hz a va))
    subst z
    refine ⟨h, fun a => ⟨hh a, hz a⟩, ?_⟩
    intro g hg
    obtain ⟨b, nb, ub⟩ := un g
    apply Classical.byContradiction
    intro hn
    exact ud g h hn b nb ub (hz b ((hg b).mp ub))

theorem disjoint_unmatched
    (vd : ∀ y y', y ≠ y' → ∀ a, NZ a → V y a → ¬ V y' a)
    (h : H) (y z : Y) (hz : Same (U h) (V z)) (hne : z ≠ y) :
    ∀ a, NZ a → U h a → ¬ V y a := by
  intro a na ua
  exact vd z y hne a na ((hz a).mp ua)

theorem two_lifts_avoid {P Q : Type} (f : P → Q)
    (inj : ∀ x y, f x = f y → x = y) (a b : P) (hne : a ≠ b) (q : Q) :
    f a ≠ q ∨ f b ≠ q := by
  classical
  by_cases ha : f a = q
  · right
    intro hb
    exact hne (inj a b (ha.trans hb.symm))
  · exact Or.inl ha

-- An additive map which kills a complementary summand cannot vanish on
-- the other summand without vanishing everywhere.
theorem restriction_nonzero {B C : Type} [Add B] [Add C] [Zero C]
    (f : B → C) (P Q : B → Prop)
    (additive : ∀ x y, f (x + y) = f x + f y)
    (zero_add' : ∀ x : C, x + 0 = x)
    (span : ∀ x, ∃ h k, P h ∧ Q k ∧ x = h + k)
    (van : ∀ k, Q k → f k = 0)
    (nonzero : ∃ x, f x ≠ 0) : ∃ h, P h ∧ f h ≠ 0 := by
  obtain ⟨x, nx⟩ := nonzero
  obtain ⟨h, k, ph, qk, e⟩ := span x
  refine ⟨h, ph, ?_⟩
  intro hz
  apply nx
  rw [e, additive, van k qk, zero_add', hz]

theorem one_step_budget (m n a k : Nat) (hm : 2 ≤ m)
    (h : m - 1 + n - 1 ≤ a) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    m + n - 1 ≤ a + k := by omega

theorem two_step_budget (m n a k : Nat) (hm : 2 ≤ m) (hn : 2 ≤ n)
    (h : m - 1 + (n - 1) - 1 ≤ a) (hk : 2 ≤ k) :
    m + n - 1 ≤ a + k := by omega

#print axioms mutual_inclusions_match
#print axioms disjoint_unmatched
#print axioms two_lifts_avoid
#print axioms restriction_nonzero
#print axioms one_step_budget
#print axioms two_step_budget

end BimoduleMatching99
