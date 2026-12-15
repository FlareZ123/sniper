import Std
open Lean.Grind Std
namespace GuillotineDiameter142
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

/-! Abstract monotone balancing / exact threshold oracle lemmas. Geometry,
IVT existence and the quantitative polyhedral projection bound are proved in
prose, not postulated as axioms of these declarations. -/
def Inc (f : R → R) : Prop := ∀ x y, x ≤ y → f x ≤ f y
def Dec (f : R → R) : Prop := ∀ x y, x ≤ y → f y ≤ f x

theorem common_value_unique (A B : R → R) (s t : R) (ha : Inc A) (hb : Dec B)
    (hs : A s=B s) (ht : A t=B t) : A s=A t := by
  by_cases h : s≤t
  · have h1 := ha s t h
    have h2 := hb s t h
    grind
  · have h1 := ha t s (by grind)
    have h2 := hb t s (by grind)
    grind

theorem balance_minimax (A B : R → R) (s t : R) (ha : Inc A) (hb : Dec B)
    (hs : A s=B s) : A s≤A t ∨ A s≤B t := by
  by_cases h : s≤t
  · exact Or.inl (ha s t h)
  · have h1 := hb t s (by grind)
    exact Or.inr (by grind)

theorem balanced_inclusion (AK BK AL BL : R → R) (s t : R)
    (hK : AK s=BK s) (hL : AL t=BL t)
    (ha : ∀ x y, x≤y → AK x≤AL y)
    (hb : ∀ x y, y≤x → BK x≤BL y) : AK s≤AL t := by
  by_cases h : s≤t
  · exact ha s t h
  · have h1 := hb s t (by grind)
    grind

-- At a feasible maximal-prefix offset, the tail decision suffices.
theorem greedy_threshold (A B : R → R) (s g D : R) (ha : Inc A) (hb : Dec B)
    (hs : A s=B s) (hg : A g≤D)
    (hmax : ∀ t, A t≤D → t≤g) : A s≤D ↔ B g≤D := by
  constructor
  · intro h
    have h1 := hb s g (hmax s h)
    grind
  · intro h
    by_cases hsg : s≤g
    · have h1 := ha s g hsg
      grind
    · have h1 := hb g s (by grind)
      grind

-- Each approximate balance incurs at most delta in both children;
-- the full sequence is bounded by the initial common value plus/minus n*delta.
theorem step_error (x y z d e : R) (hxy : x-d≤y ∧ y≤x+d)
    (hyz : y-e≤z ∧ z≤y+e) : x-(d+e)≤z ∧ z≤x+(d+e) := by grind

end GuillotineDiameter142

#print axioms GuillotineDiameter142.common_value_unique
#print axioms GuillotineDiameter142.balance_minimax
#print axioms GuillotineDiameter142.balanced_inclusion
#print axioms GuillotineDiameter142.greedy_threshold
#print axioms GuillotineDiameter142.step_error
