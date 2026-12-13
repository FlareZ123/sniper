import Std

namespace MedialMonoid10

universe u
variable {A : Type u}

def Comm (m : A → A → A) : Prop := ∀ a b, m a b = m b a
def Med (m : A → A → A) : Prop := ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d)
def Assoc (m : A → A → A) : Prop := ∀ a b c, m (m a b) c = m a (m b c)
def LeftUnit (m : A → A → A) (e : A) : Prop := ∀ a, m e a = a

theorem square_intertwine (m : A → A → A) (e : A) (hm : Med m) (a b : A) :
    m (m e e) (m a b) = m (m e a) (m e b) := hm e e a b

theorem square_translation_surj (m : A → A → A) (e : A) (hm : Med m)
    (hT : ∀ z, ∃ x, m e x = z) : ∀ z, ∃ x, m (m e e) x = z := by
  intro z
  obtain ⟨a, ha⟩ := hT e
  -- Use an arbitrary decomposition of z as a product, which exists by hT.
  obtain ⟨c, hc⟩ := hT z
  obtain ⟨d, hd⟩ := hT c
  refine ⟨m a d, ?_⟩
  rw [square_intertwine m e hm, ha, hd, hc]

def iso (m : A → A → A) (f : A → A) (x y : A) : A := f (m x y)

theorem iso_left_unit (m : A → A → A) (f : A → A) (e : A)
    (hL : ∀ x, f (m e x) = x) : LeftUnit (iso m f) e := hL

theorem iso_comm (m : A → A → A) (f : A → A) (hc : Comm m) : Comm (iso m f) := by
  intro a b
  exact congrArg f (hc a b)

theorem iso_medial (m : A → A → A) (f : A → A) (e : A)
    (hm : Med m) (hR : ∀ x, m e (f x) = x)
    (hU : ∀ x y, m (m e e) x = m (m e e) y → x = y) :
    Med (iso m f) := by
  intro a b c d
  unfold iso
  apply congrArg f
  apply hU
  rw [square_intertwine m e hm, square_intertwine m e hm, hR, hR, hR, hR]
  exact hm a b c d

theorem assoc_of_medial_unit (m : A → A → A) (e : A)
    (hc : Comm m) (hm : Med m) (he : LeftUnit m e) : Assoc m := by
  intro a b c
  have h := hm a b e c
  rw [he c, hc a e, he a] at h
  exact h

theorem isotope_assoc (m : A → A → A) (f : A → A) (e : A)
    (hc : Comm m) (hm : Med m) (hL : ∀ x, f (m e x) = x)
    (hR : ∀ x, m e (f x) = x)
    (hU : ∀ x y, m (m e e) x = m (m e e) y → x = y) :
    Assoc (iso m f) :=
  assoc_of_medial_unit _ e (iso_comm m f hc) (iso_medial m f e hm hR hU)
    (iso_left_unit m f e hL)

def D (m : A → A → A) (a b x : A) : Prop := m a x ≠ m b x

theorem disagree_descends (m : A → A → A) (_ha : Assoc m)
    (a b t x : A) (h : D m (m a t) (m b t) x) : D m a b t := by
  intro heq
  exact h (congrArg (fun z => m z x) heq)

theorem disagree_descends_right (m : A → A → A) (ha : Assoc m) (hc : Comm m)
    (a b t x : A) (h : D m (m a t) (m b t) x) : D m a b x := by
  intro heq
  apply h
  rw [ha a t x, ha b t x, hc t x, ← ha a x t, ← ha b x t, heq]

-- A finite minimum-cardinality disagreement set has this stability property.
theorem minimal_disagreement_submonoid (m : A → A → A) (ha : Assoc m)
    (a b : A)
    (hmin : ∀ t, D m a b t → ∀ x, D m a b x → D m (m a t) (m b t) x) :
    ∀ x y, D m a b x → D m a b y → D m a b (m x y) := by
  intro x y hx hy
  have h := hmin x hx y hy
  unfold D at *
  rwa [ha a x y, ha b x y] at h

theorem minimal_disagreement_factor (m : A → A → A) (ha : Assoc m) (hc : Comm m)
    (a b x y : A) (h : D m a b (m x y)) : D m a b x ∧ D m a b y := by
  have h' : D m (m a x) (m b x) y := by
    unfold D at *
    rwa [ha a x y, ha b x y]
  exact ⟨disagree_descends m ha a b x y h', disagree_descends_right m ha hc a b x y h'⟩

-- Every proper idempotent has a distinct identity row in a monoid.
theorem idempotent_separator (m : A → A → A) (e p q : A)
    (he : LeftUnit m e) (h : m e p ≠ m q p) : p ≠ m q p := by
  rwa [he p] at h

-- Exact weighted equalizer transfer: a saturated descendant agrees on every
-- generator in I. The finite maximal-product argument constructs it in the text.
theorem saturated_pair_agreement (m : A → A → A) (ha : Assoc m)
    (a b t : A) (I : A → Prop)
    (hs : ∀ x, I x → m a (m t x) = m b (m t x)) :
    ∀ x, I x → m (m a t) x = m (m b t) x := by
  intro x hx
  rw [ha a t x, ha b t x]
  exact hs x hx

-- Superadditivity of overlap under disjoint input restrictions.
theorem min_add_nat (a b c d : Nat) : min a c + min b d ≤ min (a+b) (c+d) := by
  apply Nat.le_min.mpr
  exact ⟨Nat.add_le_add (Nat.min_le_left a c) (Nat.min_le_left b d),
    Nat.add_le_add (Nat.min_le_right a c) (Nat.min_le_right b d)⟩

-- If the two values are monotone in the same index (as in nested level
-- sets), the inequality is equality. This is the scalar layer identity.
theorem min_add_nested (a b c d : Nat) (h1 : a ≤ c) (h2 : b ≤ d) :
    min (a+b) (c+d) = min a c + min b d := by
  rw [Nat.min_eq_left (Nat.add_le_add h1 h2), Nat.min_eq_left h1, Nat.min_eq_left h2]

-- The exact upper bound for the inherited 729-element-field Boolean witness
-- is unchanged by replacing the averaging operation by group addition.
def q729 : Nat := 729
def w729 : Nat := q729^36
def e729 : Nat := 10 + 56*q729^35 + 70*q729^28 + 56*q729^21 +
  28*q729^14 + 8*q729^7
def n729 : Nat := 28*w729 + e729
theorem monoid_half_failure_arithmetic :
    2*(13*q729*w729 + 420*w729 + 2*q729*e729) < q729*n729 := by decide

-- A second exact witness: add a single identity to A24's 42-word code.
def q757 : Nat := 757
def w757 : Nat := q757^16
def e757 : Nat := 588*q757^15 + 1001*q757^12 + 364*q757^9 +
  91*q757^6 + 14*q757^3 + 1
theorem code_with_identity_half_failure :
    2*(20*q757*w757 + 462*w757) + q757*(e757+3) < 42*q757*w757 := by decide

#print axioms square_intertwine
#print axioms square_translation_surj
#print axioms isotope_assoc
#print axioms minimal_disagreement_submonoid
#print axioms minimal_disagreement_factor
#print axioms saturated_pair_agreement
#print axioms min_add_nat
#print axioms min_add_nested
#print axioms monoid_half_failure_arithmetic
#print axioms code_with_identity_half_failure

end MedialMonoid10
