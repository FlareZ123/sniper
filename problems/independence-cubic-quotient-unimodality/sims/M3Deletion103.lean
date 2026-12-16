import Std

/-! Arithmetic and abstract induction for the clique deletion bound.
The external Frohmader/FFK and Turan statements, and their application to
actual graph clique sets, remain mathematical inputs. -/
namespace M3Deletion

/-- Coefficients of `(1+x)^3*(1+a*x-D*x^2+p*x^3)` in positive degrees. -/
def productCoeffs (a D p : Int) : List Int :=
  [1, a+3, 3*a+3-D, 3*a+1-3*D+p, a-3*D+3*p, 3*p-D, p]

def targetCoeffs (n D p : Int) : List Int :=
  [1,n,3*n-6-D,3*n-8-3*D+p,n-3-3*D+3*p,3*p-D,p]

theorem coeff_match (n D p : Int) : productCoeffs (n-3) D p = targetCoeffs n D p := by
  simp [productCoeffs,targetCoeffs]
  omega

theorem exact_multiplicity (n D p : Int) (hn : 6 ≤ n) (hD : 1 ≤ D) (hp : 1 ≤ p) :
    1-(n-3)-D-p < 0 := by omega

theorem edge_cap (n D : Int) (hn : n ≤ 48) (hD : 1 ≤ D) :
    3*n-6-D ≤ 137 := by omega

/-- A graph count state records clique cap `r`, target layer `k`, and
    the two preceding clique counts. `Realizes s c` abstracts the
    existence of a graph with state `s` and target count `c`. -/
structure State where
  r : Nat
  k : Nat
  a : Nat
  b : Nat
  deriving DecidableEq

def residual (s : State) (l x : Nat) : State := ⟨s.r,s.k,s.a-l,s.b-x⟩
def link (s : State) (l x : Nat) : State := ⟨s.r-1,s.k-1,l,x⟩

/-- The arithmetic recurrence uses only smaller states: the link has
    smaller target layer and the residual has smaller first count. -/
theorem residual_decreases (s : State) (l x : Nat) (hl : 1 ≤ l) (ha : l ≤ s.a) :
    (residual s l x).a < s.a := by simp [residual]; omega

theorem link_decreases (s : State) (l x : Nat) (hk : 4 < s.k) :
    (link s l x).k < s.k := by simp [link]; omega

/-- Soundness of one minimization step, including the case `k=4`
    in which the independent triangle bound replaces recursive link loss. -/
theorem deletion_step_sound
    (R : State → Nat → Prop) (s : State) (B : Nat)
    (allowed : Nat → Nat → Prop) (lossLower : Nat → Nat → Nat)
    (restLower : State → Nat)
    (decompose : ∀ c, R s c → ∃ l x lost rest,
      allowed l x ∧ c = lost + rest ∧ lossLower l x ≤ lost ∧ R (residual s l x) rest)
    (rest_sound : ∀ l x, allowed l x → ∀ c, R (residual s l x) c → restLower (residual s l x) ≤ c)
    (minimum : ∀ l x, allowed l x → B ≤ lossLower l x + restLower (residual s l x)) :
    ∀ c, R s c → B ≤ c := by
  intro c hc
  obtain ⟨l,x,lost,rest,ha,he,hlo,hr⟩ := decompose c hc
  have h1 := rest_sound l x ha rest hr
  have h2 := minimum l x ha
  omega

/-- If all allowed deletion decompositions have too large a sum of
    independently certified lower bounds, then the state is impossible. -/
theorem exclusion
    (R : State → Nat → Prop) (s : State) (actual bound : Nat)
    (sound : ∀ c, R s c → bound ≤ c) (h : actual < bound) : ¬ R s actual := by
  intro hR
  have := sound actual hR
  omega

/-- Incidence averaging: if every element is at least `m`,
    then the sum is at least length times `m`. -/
theorem sum_ge_mul (m : Nat) (xs : List Nat) (h : ∀ x ∈ xs, m ≤ x) :
    xs.length * m ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ x ∈ xs, m ≤ x := by
      intro x hx
      exact h x (by simp [hx])
    have hi := ih hx
    simp only [List.length_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem exists_le_floor_average (xs : List Nat) (hn : 0 < xs.length) :
    ∃ x ∈ xs, x ≤ xs.sum / xs.length := by
  apply Classical.byContradiction
  intro h
  have hh : ∀ x ∈ xs, xs.sum / xs.length + 1 ≤ x := by
    intro x hx
    apply Classical.byContradiction
    intro h'
    apply h
    exact ⟨x,hx,by omega⟩
  have low := sum_ge_mul (xs.sum / xs.length + 1) xs hh
  have divbound := Nat.mod_add_div xs.sum xs.length
  have rem := Nat.mod_lt xs.sum hn
  rw [Nat.mul_add,Nat.mul_one] at low
  omega

/-- Exact five exceptional vectors of the finite certificate, after
    independent arithmetic shadow enumeration. The `lower` values are
    supplied by the standalone integer recursion, not axiomatized as facts
    about a particular graph. -/
def five : List (Nat × Nat) := [(142,128),(142,128),(140,127),(139,128),(540,515)]

theorem all_strict : ∀ x ∈ five, x.2 < x.1 := by
  decide

#print axioms coeff_match
#print axioms exact_multiplicity
#print axioms edge_cap
#print axioms residual_decreases
#print axioms link_decreases
#print axioms deletion_step_sound
#print axioms exclusion
#print axioms sum_ge_mul
#print axioms exists_le_floor_average
#print axioms all_strict
end M3Deletion
