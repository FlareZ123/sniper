import Std

namespace Agent71

-- A literal two-coordinate slice of a normalized separable fooling-set kernel.
def ZeroPair (a a' : Int) : Prop := a = 0 ∧ a' = 0
def SelectorPair (a a' : Int) : Prop := (a = 1 ∧ a' = 0) ∨ (a = 0 ∧ a' = 1)

theorem local_classification (a a' b b' : Int)
    (ha : a * a' = 0) (hb : b * b' = 0)
    (h1 : (a + b - 1) * (a' + b' - 1) = 0)
    (h2 : (a + b' - 1) * (a' + b - 1) = 0) :
    (ZeroPair a a' ∧ SelectorPair b b') ∨
    (SelectorPair a a' ∧ ZeroPair b b') := by
  rcases Int.mul_eq_zero.mp ha with ha | ha
  all_goals rcases Int.mul_eq_zero.mp hb with hb | hb
  all_goals rcases Int.mul_eq_zero.mp h1 with h1 | h1
  all_goals rcases Int.mul_eq_zero.mp h2 with h2 | h2
  all_goals simp only [ZeroPair, SelectorPair]
  all_goals omega

theorem pair_disjoint (a b : Int) (hz : ZeroPair a b) (hs : SelectorPair a b) : False := by
  rcases hz with ⟨ha, hb⟩
  rcases hs with ⟨hc, hd⟩ | ⟨hc, hd⟩ <;> omega

-- No group law is needed here, only negation as an involution fixing the origin.
-- For cyclic CRT factors, take `Carrier = Z/modulus`, flip x = -x.
structure Axis where
  Carrier : Type
  origin : Carrier
  flip : Carrier → Carrier
  u : Carrier → Int
  nontrivial : ∃ x, x ≠ origin
  involutive : ∀ x, flip (flip x) = x
  flip_nonzero : ∀ x, x ≠ origin → flip x ≠ origin
  normalized : u origin = 1
  axis_product : ∀ x, x ≠ origin → u x * u (flip x) = 0

def Axis.Z (A : Axis) : Prop := ∀ x, x ≠ A.origin → ZeroPair (A.u x) (A.u (A.flip x))
def Axis.S (A : Axis) : Prop := ∀ x, x ≠ A.origin → SelectorPair (A.u x) (A.u (A.flip x))

def Mixed (A B : Axis) : Prop := ∀ x y, x ≠ A.origin → y ≠ B.origin →
  (A.u x + B.u y - 1) * (A.u (A.flip x) + B.u (B.flip y) - 1) = 0

theorem slice_classification (A B : Axis) (hm : Mixed A B)
    (x : A.Carrier) (y : B.Carrier) (hx : x ≠ A.origin) (hy : y ≠ B.origin) :
    (ZeroPair (A.u x) (A.u (A.flip x)) ∧ SelectorPair (B.u y) (B.u (B.flip y))) ∨
    (SelectorPair (A.u x) (A.u (A.flip x)) ∧ ZeroPair (B.u y) (B.u (B.flip y))) := by
  apply local_classification _ _ _ _ (A.axis_product x hx) (B.axis_product y hy) (hm x y hx hy)
  have h := hm x (B.flip y) hx (B.flip_nonzero y hy)
  simpa only [B.involutive y] using h

theorem two_axis_classification (A B : Axis) (hm : Mixed A B) :
    (A.Z ∧ B.S) ∨ (A.S ∧ B.Z) := by
  obtain ⟨x0, hx0⟩ := A.nontrivial
  obtain ⟨y0, hy0⟩ := B.nontrivial
  rcases slice_classification A B hm x0 y0 hx0 hy0 with ⟨az, bs⟩ | ⟨as, bz⟩
  · left
    constructor
    · intro x hx
      rcases slice_classification A B hm x y0 hx hy0 with ⟨h, _⟩ | ⟨_, h⟩
      · exact h
      · exact (pair_disjoint _ _ h bs).elim
    · intro y hy
      rcases slice_classification A B hm x0 y hx0 hy with ⟨_, h⟩ | ⟨h, _⟩
      · exact h
      · exact (pair_disjoint _ _ az h).elim
  · right
    constructor
    · intro x hx
      rcases slice_classification A B hm x y0 hx hy0 with ⟨_, h⟩ | ⟨h, _⟩
      · exact (pair_disjoint _ _ bz h).elim
      · exact h
    · intro y hy
      rcases slice_classification A B hm x0 y hx0 hy with ⟨h, _⟩ | ⟨_, h⟩
      · exact (pair_disjoint _ _ h as).elim
      · exact h

theorem axis_disjoint (A : Axis) (hz : A.Z) (hs : A.S) : False := by
  obtain ⟨x, hx⟩ := A.nontrivial
  exact pair_disjoint _ _ (hz x hx) (hs x hx)

theorem three_axis_impossible (A B C : Axis)
    (hab : Mixed A B) (hac : Mixed A C) (hbc : Mixed B C) : False := by
  rcases two_axis_classification A B hab with ⟨az, bs⟩ | ⟨as, bz⟩
  · rcases two_axis_classification A C hac with ⟨_, cs⟩ | ⟨aS, _⟩
    · rcases two_axis_classification B C hbc with ⟨bZ, _⟩ | ⟨_, cZ⟩
      · exact axis_disjoint B bZ bs
      · exact axis_disjoint C cZ cs
    · exact axis_disjoint A az aS
  · rcases two_axis_classification A C hac with ⟨aZ, _⟩ | ⟨_, cz⟩
    · exact axis_disjoint A aZ as
    · rcases two_axis_classification B C hbc with ⟨_, cS⟩ | ⟨bS, _⟩
      · exact axis_disjoint C cz cS
      · exact axis_disjoint B bz bS

-- Conversely the literal kernel of a delta axis and a selector axis has
-- zero off-diagonal paired product (mixed case), all signs integral.
theorem mixed_converse (A B : Axis) (hz : A.Z) (hs : B.S) : Mixed A B := by
  intro x y hx hy
  obtain ⟨a, a'⟩ := hz x hx
  rcases hs y hy with ⟨b, b'⟩ | ⟨b, b'⟩ <;> simp [a, a', b, b']

#print axioms local_classification
#print axioms slice_classification
#print axioms two_axis_classification
#print axioms three_axis_impossible
#print axioms mixed_converse

end Agent71
