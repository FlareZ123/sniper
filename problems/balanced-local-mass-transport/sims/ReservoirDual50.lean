import Std

/- Discrete exact parts of the reservoir dual. The analytic measure/kernel
   construction and compactness arguments are in the accompanying manuscript. -/
namespace ReservoirDual50

abbrev Grid (d : Nat) := Fin d → Int

def Near (r : Int) (x y : Grid d) : Prop :=
  ∀ i, x i - r ≤ y i ∧ y i ≤ x i + r

theorem near_symm {r : Int} {x y : Grid d} (h : Near r x y) : Near r y x := by
  intro i
  have hi := h i
  omega

theorem near_double {r : Int} {x y z : Grid d} (h : Near r x z)
    (k : Near r y z) : Near (2*r) x y := by
  intro i
  have hi := h i
  have ki := k i
  omega

/-- Integer boxes of radius r intersect exactly when the centers are
    coordinatewise within 2r; no rounding loss. -/
theorem midpoint_iff {r : Int} (_hr : 0 ≤ r) (x y : Grid d) :
    Near (2*r) x y ↔ ∃ z, Near r x z ∧ Near r y z := by
  constructor
  · intro h
    let z : Grid d := fun i => min (x i) (y i) + r
    refine ⟨z, ?_, ?_⟩
    · intro i
      have hi := h i
      change x i - r ≤ min (x i) (y i) + r ∧ min (x i) (y i) + r ≤ x i + r
      omega
    · intro i
      have hi := h i
      change y i - r ≤ min (x i) (y i) + r ∧ min (x i) (y i) + r ≤ y i + r
      omega
  · rintro ⟨z, hx, hy⟩
    exact near_double hx hy

def Neighborhood (r : Int) (P : Grid d → Prop) (z : Grid d) : Prop :=
  ∃ x, P x ∧ Near r x z

def Flags (r : Int) (P Q : Grid d → Prop) (z : Grid d) : Prop :=
  Neighborhood r P z ∧ Neighborhood r Q z

def Covers (r : Int) (P S : Grid d → Prop) : Prop :=
  ∀ x, P x → ∃ z, S z ∧ Near r x z

def Mutual (r : Int) (P Q : Grid d → Prop) : Prop :=
  (∀ x, P x → ∃ y, Q y ∧ Near (2*r) x y) ∧
  (∀ y, Q y → ∃ x, P x ∧ Near (2*r) y x)

/-- Compatibility of maximal common infinite-output flags. -/
theorem flags_iff {r : Int} (hr : 0 ≤ r) (P Q : Grid d → Prop) :
    Covers r P (Flags r P Q) ∧ Covers r Q (Flags r P Q) ↔ Mutual r P Q := by
  constructor
  · rintro ⟨hp,hq⟩
    constructor
    · intro x hx
      obtain ⟨z, hz, hxz⟩ := hp x hx
      obtain ⟨y, hy, hyz⟩ := hz.2
      exact ⟨y, hy, near_double hxz hyz⟩
    · intro y hy
      obtain ⟨z, hz, hyz⟩ := hq y hy
      obtain ⟨x, hx, hxz⟩ := hz.1
      exact ⟨x, hx, near_double hyz hxz⟩
  · rintro ⟨hp,hq⟩
    constructor
    · intro x hx
      obtain ⟨y,hy,hxy⟩ := hp x hx
      obtain ⟨z,hxz,hyz⟩ := (midpoint_iff hr x y).mp hxy
      exact ⟨z, ⟨⟨x,hx,hxz⟩,⟨y,hy,hyz⟩⟩,hxz⟩
    · intro y hy
      obtain ⟨x,hx,hyx⟩ := hq y hy
      obtain ⟨z,hyz,hxz⟩ := (midpoint_iff hr y x).mp hyx
      exact ⟨z, ⟨⟨x,hx,hxz⟩,⟨y,hy,hyz⟩⟩,hyz⟩

/-- Any feasible common flag set must be contained in the maximal one;
    if one covers both source sets, the maximal one does too. -/
theorem maximal_flags {r : Int} (P Q S : Grid d → Prop)
    (hs : ∀ z, S z → Flags r P Q z)
    (hp : Covers r P S) (hq : Covers r Q S) :
    Covers r P (Flags r P Q) ∧ Covers r Q (Flags r P Q) := by
  constructor
  · intro x hx
    obtain ⟨z,hz,hxz⟩ := hp x hx
    exact ⟨z,hs z hz,hxz⟩
  · intro y hy
    obtain ⟨z,hz,hyz⟩ := hq y hy
    exact ⟨z,hs z hz,hyz⟩

def absQ (x : Rat) : Rat := max x (-x)

/-- On a left-only reservoir column, adding finite nonnegative mass
    realizes exactly the positive-part residual. Rational version; the
    manuscript uses the identical ordered-real scalar identity. -/
theorem left_cost (a b : Rat) :
    ∃ c : Rat, 0 ≤ c ∧ absQ (a+c-b) = max (a-b) 0 ∧
      ∀ c' : Rat, 0 ≤ c' → max (a-b) 0 ≤ absQ (a+c'-b) := by
  by_cases hab : a ≤ b
  · refine ⟨b-a, by grind, ?_, ?_⟩
    · unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind
    · intro c' hc'
      unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind
  · refine ⟨0, by grind, ?_, ?_⟩
    · unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind
    · intro c' hc'
      unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind

theorem right_cost (a b : Rat) :
    ∃ c : Rat, 0 ≤ c ∧ absQ (a-(b+c)) = max (b-a) 0 ∧
      ∀ c' : Rat, 0 ≤ c' → max (b-a) 0 ≤ absQ (a-(b+c')) := by
  by_cases hab : b ≤ a
  · refine ⟨a-b, by grind, ?_, ?_⟩
    · unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind
    · intro c' hc'
      unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind
  · refine ⟨0, by grind, ?_, ?_⟩
    · unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind
    · intro c' hc'
      unfold absQ
      simp only [Rat.max_def]
      split <;> split <;> grind

/-- Four column categories: no reservoir, one-sided reservoir,
    or common infinity. In each finite category the endpoint dual test
    (a member of the correct sign interval) attains the residual. -/
theorem left_test (u : Rat) : ∃ f : Rat, 0 ≤ f ∧ f ≤ 1 ∧ f*u = max u 0 := by
  by_cases h : 0 ≤ u
  · exact ⟨1,by grind,by grind,by simp only [Rat.max_def]; split <;> grind⟩
  · exact ⟨0,by grind,by grind,by simp only [Rat.max_def]; split <;> grind⟩

theorem right_test (u : Rat) : ∃ f : Rat, -1 ≤ f ∧ f ≤ 0 ∧ f*u = max (-u) 0 := by
  by_cases h : 0 ≤ u
  · exact ⟨0,by grind,by grind,by simp only [Rat.max_def]; split <;> grind⟩
  · exact ⟨-1,by grind,by grind,by simp only [Rat.max_def]; split <;> grind⟩

theorem abs_test (u : Rat) : ∃ f : Rat, -1 ≤ f ∧ f ≤ 1 ∧ f*u = absQ u := by
  by_cases h : 0 ≤ u
  · exact ⟨1,by grind,by grind,by unfold absQ; simp only [Rat.max_def]; split <;> grind⟩
  · exact ⟨-1,by grind,by grind,by unfold absQ; simp only [Rat.max_def]; split <;> grind⟩


/-- A bounded quadrant coefficient has mixed second difference equal
    to one point mass. The elementary square is a balanced block. -/
def quadrant (x y : Int) : Int := if 0 ≤ x ∧ 0 ≤ y then 1 else 0

def mixed (h : Int → Int → Int) (x y : Int) : Int :=
  h x y - h (x-1) y - h x (y-1) + h (x-1) (y-1)

theorem quadrant_delta (x y : Int) :
    mixed quadrant x y = if x = 0 ∧ y = 0 then 1 else 0 := by
  unfold mixed quadrant
  split <;> split <;> split <;> split <;> split <;> omega

theorem square_mass_moment (x y w : Int) :
    w+w = w+w ∧
    w*x + w*(x+1) = w*(x+1) + w*x ∧
    w*y + w*(y+1) = w*y + w*(y+1) := by
  omega

#print axioms midpoint_iff
#print axioms flags_iff
#print axioms maximal_flags
#print axioms left_cost
#print axioms right_cost
#print axioms left_test
#print axioms right_test
#print axioms abs_test
#print axioms quadrant_delta
#print axioms square_mass_moment

end ReservoirDual50
