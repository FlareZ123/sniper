import Std

/-! Abstract metric-layer balance bridge used for GQ point-perp deletions.
    `tr` is the deleted-neighbor trace, and `has x b` says x has an
    adjacent vertex in fiber b.  The geometric hypotheses are proved in
    the accompanying manuscript, not assumed for arbitrary graphs. -/
namespace TraceFiberCover16

variable {V T : Type}
def has (E : V → V → Prop) (tr : V → T) (x : V) (b : T) : Prop :=
  ∃ y, tr y = b ∧ E x y

def Fiber (tr : V → T) (a : T) := {x : V // tr x = a}

-- If the plus layers are balanced for nonadjacent vertices in different
-- trace fibers, the same equivalence holds for all cross-fiber pairs.
theorem cross_balance (E : V → V → Prop) (tr : V → T)
    (sym : ∀ x y, E x y → E y x)
    (balanced : ∀ x y, tr x ≠ tr y → ¬ E x y →
       (has E tr x (tr y) ↔ has E tr y (tr x))) :
    ∀ x y, tr x ≠ tr y → (has E tr x (tr y) ↔ has E tr y (tr x)) := by
  intro x y h
  by_cases e : E x y
  · constructor
    · intro _
      exact ⟨x, rfl, sym x y e⟩
    · intro _
      exact ⟨y, rfl, e⟩
  · exact balanced x y h e

-- A single cross-fiber edge forces a neighbor at both ends of every
-- member of the two fibers.  No cardinality or global regularity assumed.
theorem total_on_edge (E : V → V → Prop) (tr : V → T)
    (sym : ∀ x y, E x y → E y x)
    (balanced : ∀ x y, tr x ≠ tr y → ¬ E x y →
      (has E tr x (tr y) ↔ has E tr y (tr x)))
    (x y : V) (diff : tr x ≠ tr y) (e : E x y) :
    (∀ a : Fiber tr (tr x), ∃ b : Fiber tr (tr y), E a.val b.val) ∧
    (∀ b : Fiber tr (tr y), ∃ a : Fiber tr (tr x), E b.val a.val) := by
  have bal := cross_balance E tr sym balanced
  constructor
  · intro a
    have h : tr a.val ≠ tr y := by simpa [a.property] using diff
    have hy : has E tr y (tr a.val) := ⟨x, a.property.symm, sym x y e⟩
    obtain ⟨b, hb, eb⟩ := (bal a.val y h).mpr hy
    exact ⟨⟨b, hb⟩, eb⟩
  · intro b
    have h : tr b.val ≠ tr x := by simpa [b.property] using Ne.symm diff
    have hx : has E tr x (tr b.val) := ⟨y, b.property.symm, e⟩
    obtain ⟨a, ha, ea⟩ := (bal b.val x h).mpr hx
    exact ⟨⟨a, ha⟩, ea⟩

-- If a vertex has at most one neighbor in each trace fiber, the edge
-- relation is the graph of mutually inverse functions on those fibers.
theorem fiber_matching (E : V → V → Prop) (tr : V → T)
    (sym : ∀ x y, E x y → E y x)
    (balanced : ∀ x y, tr x ≠ tr y → ¬ E x y →
      (has E tr x (tr y) ↔ has E tr y (tr x)))
    (uniq : ∀ a b c, tr b = tr c → E a b → E a c → b = c)
    (x y : V) (diff : tr x ≠ tr y) (e : E x y) :
    ∃ (F : Fiber tr (tr x) → Fiber tr (tr y))
      (G : Fiber tr (tr y) → Fiber tr (tr x)),
      (∀ a, E a.val (F a).val) ∧ (∀ b, E b.val (G b).val) ∧
      (∀ a, G (F a) = a) ∧ (∀ b, F (G b) = b) := by
  classical
  obtain ⟨hF,hG⟩ := total_on_edge E tr sym balanced x y diff e
  let F := fun a => Classical.choose (hF a)
  let G := fun b => Classical.choose (hG b)
  have EF : ∀ a, E a.val (F a).val := fun a => Classical.choose_spec (hF a)
  have EG : ∀ b, E b.val (G b).val := fun b => Classical.choose_spec (hG b)
  refine ⟨F,G,EF,EG,?_,?_⟩
  · intro a
    apply Subtype.ext
    exact uniq (F a).val (G (F a)).val a.val
      ((G (F a)).property.trans a.property.symm) (EG (F a))
      (sym a.val (F a).val (EF a))
  · intro b
    apply Subtype.ext
    exact uniq (G b).val (F (G b)).val b.val
      ((F (G b)).property.trans b.property.symm) (EF (G b))
      (sym b.val (G b).val (EG b))

-- Fixed direction's constant-difference property, in any characteristic-two
-- additive setting, implies a genuine additive function after normalization.
theorem constant_difference_additive {A B : Type} (plusA : A → A → A)
    (plusB : B → B → B) (zeroA : A) (f : A → B)
    (zero_left : ∀ a, plusA zeroA a = a)
    (cancel : ∀ a b c, plusB a b = c → a = plusB c b)
    (assoc : ∀ a b c, plusB (plusB a b) c = plusB a (plusB b c))
    (comm : ∀ a b, plusB a b = plusB b a)
    (constant : ∀ s t, plusB (f (plusA t s)) (f t) =
      plusB (f (plusA zeroA s)) (f zeroA)) :
    ∀ s t, plusB (f (plusA t s)) (f zeroA) =
      plusB (plusB (f t) (f zeroA)) (plusB (f s) (f zeroA)) := by
  intro s t
  have h := constant s t
  rw [zero_left] at h
  have h' := cancel _ _ _ h
  rw [h']
  rw [assoc]
  exact comm _ _

#print axioms cross_balance
#print axioms total_on_edge
#print axioms fiber_matching
#print axioms constant_difference_additive
end TraceFiberCover16
