import Std

/-! Independent certificate for the triangle-state obstruction in the binomial-edge
symbolic-square problem. All capacities are natural, and low/high layers are
r and r+1. For the original token sector k>=2 take r=k-2. The k=1 case
has exactly one state triangle (all counts zero).
-/
namespace NetSquareTriangleAgent85

structure State where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

def InBox (c a : State) : Prop := a.x <= c.x ∧ a.y <= c.y ∧ a.z <= c.z

def Low (c : State) (r : Nat) (a : State) : Prop :=
  InBox c a ∧ a.x + a.y + a.z = r

def High (c : State) (r : Nat) (a : State) : Prop :=
  InBox c a ∧ a.x + a.y + a.z = r + 1

def downX (a : State) : State := ⟨a.x - 1, a.y, a.z⟩
def upY (a : State) : State := ⟨a.x, a.y + 1, a.z⟩

-- The two moves share the pair edge obtained by deleting the changed coordinate.
theorem downX_low {c a : State} {r : Nat}
    (h : High c r a) (hx : 0 < a.x) : Low c r (downX a) := by
  rcases h with ⟨⟨h1,h2,h3⟩,hs⟩
  simp [Low, InBox, downX]
  omega

theorem upY_high {c a : State} {r : Nat}
    (h : Low c r a) (hy : a.y < c.y) : High c r (upY a) := by
  rcases h with ⟨⟨h1,h2,h3⟩,hs⟩
  simp [High, InBox, upY]
  omega

-- A high face on x=0 has no second completion of its yz pair.
theorem high_x_zero_boundary {c a t : State} {r : Nat}
    (ha : High c r a) (hx : a.x = 0)
    (ht : Low c r t ∨ High c r t) (hy : t.y = a.y) (hz : t.z = a.z) : t = a := by
  cases ht with
  | inl h =>
    rcases ha with ⟨_,hs⟩
    rcases h with ⟨_,hts⟩
    omega
  | inr h =>
    rcases ha with ⟨_,hs⟩
    rcases h with ⟨_,hts⟩
    have he : t.x = a.x := by omega
    cases a; cases t; simp_all

-- A low face on y=capacity has no second completion of its xz pair.
theorem low_y_cap_boundary {c a t : State} {r : Nat}
    (ha : Low c r a) (hy : a.y = c.y)
    (ht : Low c r t ∨ High c r t) (hx : t.x = a.x) (hz : t.z = a.z) : t = a := by
  cases ht with
  | inl h =>
    rcases ha with ⟨_,hs⟩
    rcases h with ⟨_,hts⟩
    have he : t.y = a.y := by omega
    cases a; cases t; simp_all
  | inr h =>
    rcases ha with ⟨_,hs⟩
    rcases h with ⟨⟨_,hc,_⟩,hts⟩
    omega

-- Abstract support of a 2-cycle: a boundary face is absent and membership
-- propagates over a shared pair. This needs no assumption on characteristic.
theorem no_high_support (c : State) (r : Nat) (P : State → Prop)
    (hx0 : ∀ a, High c r a → a.x = 0 → ¬ P a)
    (hycap : ∀ a, Low c r a → a.y = c.y → ¬ P a)
    (hdown : ∀ a, High c r a → 0 < a.x → P a → P (downX a))
    (hup : ∀ a, Low c r a → a.y < c.y → P a → P (upY a)) :
    ∀ a, High c r a → ¬ P a := by
  have aux : ∀ n : Nat, ∀ a : State, a.x = n → High c r a → ¬ P a := by
    intro n
    induction n with
    | zero =>
      intro a he hh
      exact hx0 a hh he
    | succ n ih =>
      intro a he hh hp
      have hx : 0 < a.x := by omega
      have hl := downX_low hh hx
      have hpl := hdown a hh hx hp
      by_cases hy : (downX a).y = c.y
      · exact hycap _ hl hy hpl
      · have hy' : (downX a).y < c.y := by
          have h := hl.1.2.1
          omega
        have hhigh := upY_high hl hy'
        have hph := hup _ hl hy' hpl
        have hdec : (upY (downX a)).x = n := by simp [upY, downX]; omega
        exact ih _ hdec hhigh hph
  intro a ha
  exact aux a.x a rfl ha

-- The low faces also vanish: either use the boundary or the upY move.
theorem no_closed_face_support (c : State) (r : Nat) (P : State → Prop)
    (hx0 : ∀ a, High c r a → a.x = 0 → ¬ P a)
    (hycap : ∀ a, Low c r a → a.y = c.y → ¬ P a)
    (hdown : ∀ a, High c r a → 0 < a.x → P a → P (downX a))
    (hup : ∀ a, Low c r a → a.y < c.y → P a → P (upY a)) :
    ∀ a, Low c r a ∨ High c r a → ¬ P a := by
  intro a ha
  cases ha with
  | inr hh => exact no_high_support c r P hx0 hycap hdown hup a hh
  | inl hl =>
    intro hp
    by_cases hy : a.y = c.y
    · exact hycap a hl hy hp
    · have hy' : a.y < c.y := by
        have h := hl.1.2.1
        omega
      exact no_high_support c r P hx0 hycap hdown hup _ (upY_high hl hy') (hup a hl hy' hp)

-- Common remaining total for a rectangle of pair states: L and U are the
-- admissible lower and upper total of the entire tuple. This is the exact
-- interval claim needed for all box dimensions, not just one-coordinate boxes.
theorem common_remaining_total (L U C s t : Int)
    (hc : 0 <= C) (h1 : L - s <= C) (h2 : 0 <= U - t)
    (h3 : t-s <= U-L) :
    ∃ z : Int, 0 <= z ∧ z <= C ∧ L <= s+z ∧ t+z <= U := by
  refine ⟨max 0 (L-s), ?_⟩
  omega

-- Clearing denominators from the generating-function Euler characteristic
-- identity for the state complex. Set A=z^c1, B=z^c2, C=z^c3. Each (1-z)
-- factor comes from a finite geometric sum. Equality is polynomial, so the
-- substitution is valid over the integers and in every field.
theorem euler_numerator (z A B C : Int) :
    (1-z*z*A)*(1-z*B)*(1-z*C)
      + (1-z*z*B)*(1-z*A)*(1-z*C)
      + (1-z*z*C)*(1-z*A)*(1-z*B)
      - (1-z*A)*(1-z*z*B*C)*(1-z)
      - (1-z*B)*(1-z*z*A*C)*(1-z)
      - (1-z*C)*(1-z*z*A*B)*(1-z)
      + (1-z*z*A*B*C)*(1-z)*(1-z)
      - (1+z)*(1-z*A)*(1-z*B)*(1-z*C)
      = z*z*(1-A)*(1-B)*(1-C) := by
  grind

#print axioms downX_low
#print axioms upY_high
#print axioms high_x_zero_boundary
#print axioms low_y_cap_boundary
#print axioms no_closed_face_support
#print axioms common_remaining_total
#print axioms euler_numerator
end NetSquareTriangleAgent85
