import Std

namespace ProtectedCore46

/-- The quotient median of a base point, a geodesic-intermediate fiber,
    and the terminal special fiber has residual equal to the intermediate one. -/
theorem intermediate_median_distance
    (a b c u v w : Nat)
    (hab : a+b=c) (ha : u+v=a) (hb : v+w=b)
    (hc : c ≤ u+w) : v=0 := by omega

/-- Product of positive skeleton sizes pays each extra base vertex once. -/
def product : List Nat → Nat
  | [] => 1
  | a::as => a * product as

def extras : List (Nat × Nat) → Nat
  | [] => 0
  | (_,x)::xs => x + extras xs

def base : List (Nat × Nat) → Nat
  | [] => 1
  | (s,_)::xs => s * base xs

def expanded : List (Nat × Nat) → Nat
  | [] => 1
  | (s,x)::xs => (s+x) * expanded xs

theorem base_pos (xs : List (Nat × Nat)) (h : ∀ a ∈ xs, 1 ≤ a.1) : 1 ≤ base xs := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    obtain ⟨s,x⟩ := a
    have hs : 1 ≤ s := h (s,x) (by simp)
    have hp : 1 ≤ base xs := ih (fun a ha => h a (by simp [ha]))
    simp only [base]
    exact Nat.mul_le_mul hs hp

theorem product_pays_extras (xs : List (Nat × Nat))
    (h : ∀ a ∈ xs, 1 ≤ a.1) : base xs + extras xs ≤ expanded xs := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    obtain ⟨s,x⟩ := a
    have hs : 1 ≤ s := h (s,x) (by simp)
    have htail : ∀ a ∈ xs, 1 ≤ a.1 := fun a ha => h a (by simp [ha])
    have hb := base_pos xs htail
    have he := ih htail
    simp only [base, extras, expanded]
    have hprod := Nat.mul_le_mul_left (s+x) he
    rw [Nat.mul_add, Nat.add_mul, Nat.add_mul] at hprod
    have hx : x ≤ x * base xs := by simpa using Nat.mul_le_mul_left x hb
    have hE : extras xs ≤ s * extras xs := by simpa using Nat.mul_le_mul_right (extras xs) hs
    omega

/-- Face-count polynomial is monotone in coordinate block sizes. -/
def monomial (s : Nat → Nat) : List Nat → Nat
  | [] => 1
  | j::js => s j * monomial s js

def polynomial (s : Nat → Nat) : List (List Nat) → Nat
  | [] => 0
  | f::fs => monomial s f + polynomial s fs

theorem monomial_mono (s t : Nat → Nat) (h : ∀ j, s j ≤ t j) (f : List Nat) :
    monomial s f ≤ monomial t f := by
  induction f with
  | nil => simp [monomial]
  | cons j js ih =>
    exact Nat.mul_le_mul (h j) ih

theorem polynomial_mono (s t : Nat → Nat) (h : ∀ j, s j ≤ t j)
    (fs : List (List Nat)) : polynomial s fs ≤ polynomial t fs := by
  induction fs with
  | nil => simp [polynomial]
  | cons f fs ih =>
    exact Nat.add_le_add (monomial_mono s t h f) ih

/-- For an active rank-two forest, the two subdivided tree tags per component
    have cost 4e+2c = 2e+2v, using v=e+c. -/
theorem rank_two_tag_cost (e c v : Nat) (h : v=e+c) :
    2*(e+v)=4*e+2*c ∧ 4*e+2*c=2*e+2*v := by omega

/-- In a forest, adding a selected edge adds one edge and at most two
    new incident vertices. Base savings >=6 always pay its tag increment. -/
theorem thin_dominates (B e v c n : Nat) (hn : n≤2) (hc : 6≤c) (hb : c≤B) :
    B-c+2*(e+1)+2*(v+n) ≤ B+2*e+2*v := by omega

/-- The global rank-two bound: mandatory outside inflation and port charges
    together pay the full profile objective. -/
theorem combine_budget (G H C X L D outside : Nat)
    (hg : H+L+outside ≤ G) (hh : C+X ≤ H) (hp : D≤L+X) :
    C+outside+D ≤ G := by omega

/-- Two-edge core with t and s unit square collars. Profile thresholds are
    derived exactly, including ties. -/
def tt (t s : Nat) := 9+5*t+5*s
def firstThin (t s : Nat) := 14+4*t+5*s
def ta (t s : Nat) := 14+5*t+4*s
def aa (t s : Nat) := 17+4*t+4*s

theorem both_thin_optimal (t s : Nat) :
    (aa t s ≤ tt t s ∧ aa t s ≤ firstThin t s ∧ aa t s ≤ ta t s) ↔
    (8≤t+s ∧ 3≤t ∧ 3≤s) := by simp [aa,tt,firstThin,ta]; omega

theorem both_thick_optimal (t s : Nat) :
    (tt t s ≤ firstThin t s ∧ tt t s ≤ ta t s ∧ tt t s ≤ aa t s) ↔
    (t≤5 ∧ s≤5 ∧ t+s≤8) := by simp [aa,tt,firstThin,ta]; omega

theorem first_thin_optimal (t s : Nat) :
    (firstThin t s ≤ tt t s ∧ firstThin t s ≤ ta t s ∧ firstThin t s ≤ aa t s) ↔
    (5≤t ∧ s≤3) := by simp [aa,tt,firstThin,ta]; omega

theorem example_57 : aa 5 5 = 57 ∧ tt 5 5 = 59 ∧ firstThin 5 5 = 59 ∧ ta 5 5 = 59 := by decide

#print axioms intermediate_median_distance
#print axioms product_pays_extras
#print axioms polynomial_mono
#print axioms rank_two_tag_cost
#print axioms thin_dominates
#print axioms combine_budget
#print axioms both_thin_optimal
#print axioms both_thick_optimal
#print axioms first_thin_optimal
#print axioms example_57

end ProtectedCore46
