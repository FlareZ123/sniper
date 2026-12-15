import Std

namespace JoinContext125

-- A binary relation that forbids a pair admits at most one outside value
-- compatible with both orientations of a flippable inside variable.
theorem unique_context_bit (R : Bool → Bool → Prop)
    (hn : ∃ a b, ¬ R a b) (b c : Bool)
    (hb : ∀ a, R a b) (hc : ∀ a, R a c) : b = c := by
  rcases hn with ⟨x,y,h⟩
  cases b <;> cases c
  · rfl
  · cases y
    · exact False.elim (h (hb x))
    · exact False.elim (h (hc x))
  · cases y
    · exact False.elim (h (hc x))
    · exact False.elim (h (hb x))
  · rfl

-- Two distinct 2-subsets of a three-color palette cannot be disjoint.
theorem two_lists_intersect (a b c d : Nat)
    (ha : a < 3) (hb : b < 3) (hc : c < 3) (hd : d < 3)
    (hab : a ≠ b) (hcd : c ≠ d) :
    a = c ∨ a = d ∨ b = c ∨ b = d := by omega

theorem physical_edge_nonuniversal (x y : Bool → Nat)
    (hx : ∀ a, x a < 3) (hy : ∀ a, y a < 3)
    (hxx : x false ≠ x true) (hyy : y false ≠ y true) :
    ∃ a b, ¬ (x a ≠ y b) := by
  rcases two_lists_intersect (x false) (x true) (y false) (y true)
    (hx false) (hx true) (hy false) (hy true) hxx hyy with h | h | h | h
  · exact ⟨false,false,fun ne => ne h⟩
  · exact ⟨false,true,fun ne => ne h⟩
  · exact ⟨true,false,fun ne => ne h⟩
  · exact ⟨true,true,fun ne => ne h⟩

-- Fibers for disjoint blocks intersect in at most one complete assignment.
theorem disjoint_fiber_unique {V A : Type} (P Q : V → Prop)
    (disj : ∀ v, P v → ¬ Q v) (x y : V → A)
    (hP : ∀ v, ¬ P v → x v = y v)
    (hQ : ∀ v, ¬ Q v → x v = y v) : x = y := by
  funext v
  by_cases h : P v
  · exact hQ v (disj v h)
  · exact hP v h

-- Relative to one model, "true" is its alternative orientation.
-- Any downward-built prefix of a target model, closed under positive
-- implications, is itself a model of a complement-symmetric implication set.
def Holds {V : Type} (x : V → Bool) (R : V → Bool → V → Bool → Prop) : Prop :=
  ∀ u a v b, R u a v b → x u = a → x v = b

theorem closed_flip_prefix {V : Type} (R : V → Bool → V → Bool → Prop)
    (contra : ∀ u a v b, R u a v b → R v (!b) u (!a))
    (T U : V → Bool)
    (base : Holds (fun _ => false) R) (target : Holds T R)
    (sub : ∀ u, U u = true → T u = true)
    (closed : ∀ u v, R u true v true → U u = true → U v = true) :
    Holds U R := by
  intro u a v b h huv
  cases a <;> cases b
  · by_cases hv : U v = false
    · exact hv
    · have hvt : U v = true := by cases hq : U v <;> simp_all
      have hc : R v true u true := contra u false v false h
      have hh := closed v u hc hvt
      simp_all
  · exact False.elim (by have q := base u false v true h rfl; contradiction)
  · by_cases hv : U v = false
    · exact hv
    · have hvt : U v = true := by cases hq : U v <;> simp_all
      have huf := target u true v false h (sub u huv)
      have hvf := sub v hvt
      simp_all
  · exact closed u v h huv

-- An outside vertex must differ in its part from at least one of two
-- representatives from distinct children of the contracted join node.
theorem mixed_child_witness {P : Type} (a b c : P) (h : a ≠ b) :
    c ≠ a ∨ c ≠ b := by
  by_cases e : c = a
  · exact Or.inr (fun f => h (e.symm.trans f))
  · exact Or.inl e

-- An uncovered full support lies across the join from one of the pivots.
theorem two_pivot_missing {P V : Type} (p : V → P) (E : V → V → Prop)
    (a b x : V) (hab : p a ≠ p b)
    (ha : ¬ E a x) (hb : ¬ E b x) :
    (p x ≠ p a ∧ ¬ E a x) ∨ (p x ≠ p b ∧ ¬ E b x) := by
  rcases mixed_child_witness (p a) (p b) (p x) hab with h | h
  · exact Or.inl ⟨h,ha⟩
  · exact Or.inr ⟨h,hb⟩

-- If B's interval lies strictly inside A and A has an occurrence strictly
-- inside B, the four anchors A,B,A,B alternate. Nonalternation forbids it.
theorem nested_gap (a b x c d : Nat)
    (hab : a < b) (_hbc : b < c) (_hcd : c < d)
    (hx : b < x ∧ x < c)
    (NA : ¬ (a < b ∧ b < x ∧ x < c)) : False := by
  exact NA ⟨hab,hx.1,hx.2⟩

#print axioms unique_context_bit
#print axioms two_lists_intersect
#print axioms physical_edge_nonuniversal
#print axioms disjoint_fiber_unique
#print axioms closed_flip_prefix
#print axioms mixed_child_witness
#print axioms two_pivot_missing
#print axioms nested_gap

end JoinContext125
