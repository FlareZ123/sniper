import Std

/-! Core checks for the all-order Moore-forcing argument.
The graph-theoretic bridges from girth/geodeticity to the shortcut interface,
and the imported distance-regular classification, are analytic in the note.
The rectangle construction below is a literal simple-cycle construction on
vertex lists, not an assertion of the whole graph classification in Lean. -/
namespace CubicMooreShift87

universe u
variable {V : Type u}

-- The two off-cycle connecting paths cannot simultaneously respect girth.
theorem shortcut_intersection_impossible (r a b d : Nat)
    (ha : a ≤ r) (hb : b ≤ r) (hd : d ≤ r)
    (h₁ : 2*r+1 ≤ a+b+d)
    (h₂ : 2*r+1 ≤ (r-a)+(r-b)+d) : False := by
  omega

-- Two distinct complementary paths with an interior meeting vertex cannot
-- have distinct prefixes AND distinct suffixes, by the cycle-length bound.
theorem complementary_both_diverge_impossible (r a b : Nat)
    (ha : a ≤ r+1) (hb : b ≤ r+1) (hr : 0 < r)
    (h₁ : 2*r+1 ≤ a+b)
    (h₂ : 2*r+1 ≤ (r+1-a)+(r+1-b)) : False := by
  omega

-- If the prefixes coincide and are nonempty, the distinct suffixes are too
-- short to make a girth cycle. The common-suffix case is the reverse one.
theorem complementary_common_prefix_impossible (r a : Nat)
    (ha : 0 < a) (ha' : a ≤ r+1)
    (h : 2*r+1 ≤ 2*(r+1-a)) : False := by
  omega

-- Walk from a to b with exactly the listed interior vertices.
def Walk (E : V → V → Prop) (a : V) (mid : List V) (b : V) : Prop :=
  match mid with
  | [] => E a b
  | w :: ws => E a w ∧ Walk E w ws b

theorem walk_concat {E : V → V → Prop} {a b c : V} {p q : List V}
    (hp : Walk E a p b) (hq : Walk E b q c) :
    Walk E a (p ++ b :: q) c := by
  induction p generalizing a with
  | nil => exact ⟨hp, hq⟩
  | cons w ws ih =>
    exact ⟨hp.1, ih hp.2⟩

-- A simple cycle of length L represented by a start vertex and its
-- remaining vertices (the final return to the start is implicit).
def Cycle (E : V → V → Prop) (a : V) (vs : List V) (L : Nat) : Prop :=
  Walk E a vs a ∧ (a :: vs).Nodup ∧ vs.length + 1 = L

-- The rectangle construction. Paths a--p--b and z--q--w have r edges;
-- the two short edges b--z,w--a close the rectangle. All listed vertices
-- are distinct, exactly the disjointness provided by the shortcut lemma.
-- The result also exhibits the shifted window p ++ [b,z] as an actual
-- consecutive vertex segment of the constructed cycle.
theorem rectangle_shift {E : V → V → Prop} {a b z w : V} {p q : List V}
    (r : Nat) (hp : Walk E a p b) (hq : Walk E z q w)
    (hbz : E b z) (hwa : E w a)
    (hpn : p.length + 1 = r) (hqn : q.length + 1 = r)
    (ha : a ∉ p ++ [b,z] ++ q ++ [w])
    (hN : (p ++ [b,z] ++ q ++ [w]).Nodup) :
    ∃ vs : List V, Cycle E a vs (2*r+2) ∧
      vs = (p ++ [b,z]) ++ (q ++ [w]) ∧ (p ++ [b,z]).length = r+1 := by
  refine ⟨p ++ [b,z] ++ q ++ [w], ?_, ?_, ?_⟩
  · constructor
    · have hza : Walk E z (q ++ [w]) a := walk_concat hq (show Walk E w [] a from hwa)
      have hba : Walk E b (z :: (q ++ [w])) a := ⟨hbz, hza⟩
      have hcycle := walk_concat hp hba
      simpa only [List.append_assoc, List.cons_append, List.nil_append] using hcycle
    · exact ⟨List.nodup_cons.mpr ⟨ha,hN⟩, by simp only [List.length_append, List.length_cons, List.length_nil]; omega⟩
  · simp only [List.append_assoc]
  · simp only [List.length_append, List.length_cons, List.length_nil]
    omega

-- An arbitrary relation models forward shifts. Its reflexive transitive
-- closure is explicit, and the invariant propagates for unbounded walks.
inductive Reach (R : V → V → Prop) : V → V → Prop where
  | refl (a : V) : Reach R a a
  | step {a b c : V} : Reach R a b → R b c → Reach R a c

theorem propagate {R : V → V → Prop} {P : V → Prop}
    (hclose : ∀ a b, R a b → P a → P b)
    {a b : V} (hab : Reach R a b) (ha : P a) : P b := by
  induction hab with
  | refl => exact ha
  | step _ hed ih => exact hclose _ _ hed ih

theorem all_double_of_one {R : V → V → Prop} {Double : V → Prop}
    (strong : ∀ a b, Reach R a b)
    (shift : ∀ a b, R a b → Double a → Double b)
    (existsDouble : ∃ a, Double a) : ∀ b, Double b := by
  obtain ⟨a, ha⟩ := existsDouble
  intro b
  exact propagate shift (strong a b) ha

-- Every (r+1)-path extension of a double r-path is nongeodesic if its
-- endpoints have a path of length r. This is the numerical core of D≤r.
theorem extended_path_not_shortest (r d : Nat) (h : d ≤ r) : d < r+1 := by omega

#print axioms shortcut_intersection_impossible
#print axioms complementary_both_diverge_impossible
#print axioms complementary_common_prefix_impossible
#print axioms rectangle_shift
#print axioms all_double_of_one
#print axioms extended_path_not_shortest
end CubicMooreShift87
