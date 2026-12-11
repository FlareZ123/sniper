import Std

/-- The imbalance of the four antipodal signature pairs is constant. -/
theorem tetrahedral_imbalance (a b c d : Int)
    (h1 : a + b - c - d = 0) (h2 : a - b + c - d = 0)
    (h3 : a - b - c + d = 0) : a = b ∧ b = c ∧ c = d := by omega

/-- In dimension two, the two antipodal pair imbalances vanish. -/
theorem planar_imbalance (a b : Int) (h1 : a+b=0) (h2 : a-b=0) : a=0 ∧ b=0 := by omega

/-- A balanced sign pattern on a tetrahedral basis is a signed coordinate. -/
def sign (b : Bool) : Int := if b then 1 else -1

theorem tetrahedral_signs : ∀ a b c d : Bool,
    sign a + sign b + sign c + sign d = 0 →
    (a = b ∧ c = d ∧ a ≠ c) ∨
    (a = c ∧ b = d ∧ a ≠ b) ∨
    (a = d ∧ b = c ∧ a ≠ b) := by decide

/-- Coordinate functions agreeing on the four tetrahedral vectors agree everywhere. -/
theorem tetrahedral_determines_int (x y z : Int)
    (h1 : x+y+z=0) (h2 : x-y-z=0) (h3 : -x+y-z=0) (_h4 : -x-y+z=0) :
    x=0 ∧ y=0 ∧ z=0 := by omega

/-- When three blocked labels cover the endpoint colour once or twice,
exactly two or one remain to be guessed by the next vertex. -/
def bit (b : Bool) : Nat := if b then 1 else 0

theorem tight_blocked_count : ∀ a b c r : Bool,
    bit a + bit b + bit c = 1 + bit r →
    bit (!a) + bit (!b) + bit (!c) = 2 - bit r := by decide

/-- Two distinct required outputs consume both available guesses. -/
theorem two_required_saturate {α : Type} (x y b c : α)
    (hne : b ≠ c) (hb : x=b ∨ y=b) (hc : x=c ∨ y=c) :
    (x=b ∧ y=c) ∨ (x=c ∧ y=b) := by
  rcases hb with h | h <;> rcases hc with k | k
  · exact False.elim (hne (h.symm.trans k))
  · exact Or.inl ⟨h,k⟩
  · exact Or.inr ⟨k,h⟩
  · exact False.elim (hne (h.symm.trans k))

/-- The two projections of a nonempty rectangle inherit containment. -/
theorem rectangle_containment {α β : Type} (A C : α → Prop) (B D : β → Prop)
    (ha : ∃ a, A a) (hb : ∃ b, B b)
    (h : ∀ a b, A a → B b → C a ∧ D b) :
    (∀ a, A a → C a) ∧ (∀ b, B b → D b) := by
  rcases ha with ⟨a,ha⟩
  rcases hb with ⟨b,hb⟩
  exact ⟨fun x hx => (h x b hx hb).1, fun y hy => (h a y ha hy).2⟩

#print axioms tetrahedral_imbalance
#print axioms planar_imbalance
#print axioms tetrahedral_signs
#print axioms tetrahedral_determines_int
#print axioms tight_blocked_count
#print axioms two_required_saturate
#print axioms rectangle_containment

/-- The six possible balanced sign assignments on the tetrahedral signatures
are exactly the signed coordinate linear functionals, over Q. -/
theorem tetrahedral_linear_form (x y z : Rat)
    (h1 : x+y+z=1 ∨ x+y+z= -1)
    (h2 : x-y-z=1 ∨ x-y-z= -1)
    (h3 : -x+y-z=1 ∨ -x+y-z= -1)
    (h4 : -x-y+z=1 ∨ -x-y+z= -1) :
    ((x=1 ∨ x= -1) ∧ y=0 ∧ z=0) ∨
    (x=0 ∧ (y=1 ∨ y= -1) ∧ z=0) ∨
    (x=0 ∧ y=0 ∧ (z=1 ∨ z= -1)) := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;>
    rcases h3 with h3|h3 <;> rcases h4 with h4|h4 <;> grind

#print axioms tetrahedral_linear_form
