import Std

/-! Independent asymmetric endpoint counting core, for arbitrary endpoint
palettes b,z >= 3 and a four-color first inward vertex. The semantic
branch/splicing reduction is in the companion manuscript. All scalars
are exact integers; no trusted numerical oracle. -/
namespace AsymBudget29

inductive LeftType where
  | P | Q | R | S | T
  deriving DecidableEq, Repr
inductive RightType where
  | I | II | III
  deriving DecidableEq, Repr

def lg (b : Int) : LeftType → Int
  | .P | .Q => b-1
  | .R | .S | .T => b

def ls (b : Int) : LeftType → Int
  | .P | .Q => b-1
  | .R => b-2
  | .S => b-1
  | .T => b

def rg (z : Int) : RightType → Int
  | .I | .II => z-1
  | .III => z

def rs (z : Int) : RightType → Int
  | .I => z-1
  | .II => z-2
  | .III => z-3

def rect (b z : Int) (l : LeftType) (r : RightType) : Int :=
  ls b l * rg z r + lg b l * rs z r - ls b l * rs z r

def target (b z : Int) : Int := (b-1)*(z-1)

/-- The extra row-count estimate for R/III: each strong left row is full,
and both nonstrong good rows contain at least z-2 cells. -/
def extra (b z : Int) (l : LeftType) (r : RightType) : Int :=
  match l, r with
  | .R, .III => (b-2)*z + 2*(z-2)
  | _, _ => rect b z l r

/-- A sharp lower bound with its exact equality types. -/
theorem bound_and_equality_types (b z F : Int) (l : LeftType) (r : RightType)
    (hb : b >= 3) (hz : z >= 3)
    (hrect : F >= rect b z l r) (hextra : F >= extra b z l r) :
    F >= target b z ∧
      (F = target b z → ((l = .P ∨ l = .Q) ∧ (r = .I ∨ r = .II)) ∨
        (z = 3 ∧ l = .R ∧ r = .II)) := by
  cases l <;> cases r <;> simp [rect, lg, ls, rg, rs, extra, target] at * <;> grind

/-- The shared four-color interior case; each left type has its direct
lower bound by counting intersections of wrong-color sets. -/
def sharedBound (b z : Int) : LeftType → Int
  | .P | .Q => (b-1)*(z-1)
  | .R => (b-2)*(z-1)+2*(z-2)
  | .S => (b-1)*(z-1)+(z-2)
  | .T => b*(z-1)

theorem shared_bound_and_equality (b z F : Int) (l : LeftType)
    (hb : b >= 3) (hz : z >= 3) (h : F >= sharedBound b z l) :
    F >= target b z ∧ (F = target b z → l = .P ∨ l = .Q ∨ (z = 3 ∧ l = .R)) := by
  cases l <;> simp [sharedBound, target] at * <;> grind

/-- Exact profile sums plus constant cell multiplicity force the ratio bound. -/
theorem ratio_bound (b z p g total : Int)
    (hprof : total >= p*target b z) (hbudget : total <= g*b*z) :
    p*target b z <= g*b*z := by omega

/-- In a saturated rectangle family, L and R are the omitted row/column
counts; N counts their intersection at a fixed pair. The scalar identities
are obtained by counting the constant coverage on its row, column, cell,
and on the whole endpoint rectangle. -/
theorem exact_intersection (b z p g L R N : Int)
    (hb : b >= 3) (hz : z >= 3)
    (htotal : p*(b-1)*(z-1) = g*b*z)
    (hrow : (p-L)*(z-1) = g*z)
    (hcol : (p-R)*(b-1) = g*b)
    (hcell : p-g = L+R-N) :
    b*z*N = p := by
  have hz0 : z-1 ≠ 0 := by omega
  have hb0 : b-1 ≠ 0 := by omega
  have hr : b*L=p := by
    have h1 : (b*(p-L)-p*(b-1))*(z-1)=0 := by grind
    have h2 : b*(p-L)-p*(b-1)=0 := by
      rcases Int.mul_eq_zero.mp h1 with h | h
      · exact h
      · exact False.elim (hz0 h)
    grind
  have hc : z*R=p := by
    have h1 : (z*(p-R)-p*(z-1))*(b-1)=0 := by grind
    have h2 : z*(p-R)-p*(z-1)=0 := by
      rcases Int.mul_eq_zero.mp h1 with h | h
      · exact h
      · exact False.elim (hb0 h)
    grind
  have hL : b*z*L=z*p := by grind
  have hR : b*z*R=b*p := by grind
  grind

/-- For the original asymmetric problem the saturated budget is impossible,
even before imposing any stronger structure on the strategy. -/
theorem original_asymmetric_no_equality (L R N : Int)
    (hrow : (4-L)*(4-1)=2*4) (hcol : (4-R)*(3-1)=2*3)
    (hcell : 4-2=L+R-N) : False := by
  have h := exact_intersection 3 4 4 2 L R N (by decide) (by decide)
    (by decide) hrow hcol hcell
  omega

/-- A map on four colors with both complementary pairs injective
cannot have a value of multiplicity three. This excludes the apparent
shared-interior equality exception. -/
theorem shared_R_exclusion (a b c d v : Fin 3) (hab : a ≠ b) (hcd : c ≠ d) :
    (if a = v then 1 else 0 : Nat) + (if b = v then 1 else 0) +
    (if c = v then 1 else 0) + (if d = v then 1 else 0) ≤ 2 := by
  by_cases ha : a = v <;> by_cases hb : b = v <;>
    by_cases hc : c = v <;> by_cases hd : d = v <;> simp_all <;> omega

/-- At the sharp three-color right endpoint bound, let h be the omission
count and let a_i and s_i be respectively rectangular low-row counts and
exceptional-pair incidences. Row counting gives this identity. -/
theorem three_row_count (b p g h a s : Int)
    (hb : b >= 3) (htotal : 3*b*g = 2*(b-1)*p)
    (hh : h = p-g) (hrow : 3*h = p+2*a+s) :
    b*(2*a+s) = 2*p := by grind

/-- If the exceptional pairs give one incidence per row and are all in a
single mid column, saturation forces that column's omission count to one;
combined with p=b/2, the endpoint palette has exactly four colors. -/
theorem one_incidence_forces_four (b p g h : Int)
    (hb : b >= 3) (hp : 2*p=b) (htotal : 3*b*g = 2*(b-1)*p)
    (hh : h=p-g) (hone : h=1) : b=4 := by
  have hz : b*(b-4)=0 := by grind
  rcases Int.mul_eq_zero.mp hz with he | he <;> omega

/-- The single-mid case with k=2 or 3: its positive d forces every
rectangular row count to be 1, hence A=b. The remaining scalar equations
are inconsistent. -/
theorem one_mid_small_impossible (b k D d : Int) (hb : b>4)
    (hk : k=2 ∨ k=3) (hd : 1≤d ∧ d≤2)
    (hD : 6*D=(b-4)*k) (he : (b-1)*d=b+D) : False := by
  have hd' : d=1 ∨ d=2 := by omega
  rcases hk with hk|hk <;> rcases hd' with hd'|hd' <;>
    subst k <;> subst d <;> omega

/-- With two mid columns all exceptional profiles have the same low
column r; its total low count U equals p/3, and h-U=k/3. -/
theorem two_mid_equations (b k p h U : Int) (hb : b>1)
    (hp : 2*p=b*k) (hh : 6*h=(b+2)*k)
    (he : (b-1)*U=b*h-p) : 3*U=p ∧ 3*(h-U)=k := by
  have hzero : (b-1)*(3*U-p)=0 := by grind
  have hc : 3*U-p=0 := by
    rcases Int.mul_eq_zero.mp hzero with he|he <;> omega
  have hlast : 3*(h-U)=k := by grind
  exact ⟨by omega, hlast⟩

/-- In the k=3, two-mid case, each mid column has exactly twice its
number of exceptional profiles in rectangular low profiles. -/
theorem two_mid_three_divisibility (b h U M : Int)
    (hh : 2*h=b+2) (hU : U=h-1) (hM : U=2*M) : b=4*M := by omega

/-- Sufficient balance equations for the single-mid construction.
The row-specific a is its rectangle count; the exceptional degree is
k-2a. For even d, each nonmid column receives L exceptional profiles. -/
theorem single_mid_schedule_balance (b k p h D e A L a : Int)
    (hp : 2*p=b*k) (hh : 6*h=(b+2)*k) (hD : D=p-2*h)
    (hA : A=(b-1)*(2*e)-D) (hL : 3*L=(b-1)*(k-3*e)) :
    p=A+2*L ∧ b*(2*e)-A=2*e+D ∧ A-b*e+L=h-e ∧
      (2*e-a)+2*(a-e)=a ∧
      (2*e+D)+a-(2*e-a)+(k-2*a)=h ∧ (h-e)+a-(a-e)=h := by grind

/-- Exact parametric base rows used by the construction. All quantities
are integers, with weights k-2a. These checks audit the arithmetic but
not the analytic bipartite-stub pairing argument. -/
theorem base4 (u : Int) (hu : u≥1) :
    let b:=3*u+1
    2*u+(u+1)=b ∧ 2*u+2*(u+1)=4*u+2 ∧
      2*(2*u)=2*(2*u) := by dsimp; omega

theorem base5 (u : Int) (hu : u≥0) :
    let b:=6*u+4
    (5*u+2)+(u+2)=b ∧ (5*u+2)+2*(u+2)=7*u+6 ∧
      3*(5*u+2)+(u+2)=2*(8*u+4) := by dsimp; omega

theorem base7 (u : Int) (hu : u≥0) :
    let b:=6*u+4
    u+(5*u+4)=b ∧ 2*u+3*(5*u+4)=17*u+12 ∧
      3*u+(5*u+4)=2*(4*u+2) := by dsimp; omega

theorem base8 (u : Int) (hu : u≥1) :
    let b:=3*u+1
    (u-1)+(2*u+2)=b ∧ 2*(u-1)+3*(2*u+2)=8*u+4 ∧
      4*(u-1)+2*(2*u+2)=2*(4*u) := by dsimp; omega

theorem base9 (u : Int) (hu : u≥1) :
    let b:=4*u+2
    3*u+1+(u+1)=b ∧ 2*(3*u)+3+4*(u+1)=10*u+7 ∧
      5*(3*u)+3+(u+1)=2*(8*u+2) := by dsimp; omega

/-- Literal five-cycle strategy, with palettes (2,4,4,3,3) and
one guess at every vertex, in cyclic order A,B,C,Y,Z. -/
def aGuess (b : Fin 4) (z : Fin 3) : Fin 2 :=
  ⟨if z.val < 2 then 1-z.val else 1-b.val/2, by split <;> omega⟩
def bGuess (a : Fin 2) (c : Fin 4) : Fin 4 :=
  ⟨2*a.val+(1-c.val/2), by omega⟩
def cGuess (b : Fin 4) (y : Fin 3) : Fin 4 :=
  ⟨2*(b.val%2)+(y.val-1), by omega⟩
def yGuess (c : Fin 4) (z : Fin 3) : Fin 3 :=
  ⟨if z.val = 2 then 2-c.val%2 else 0, by split <;> omega⟩
def zGuess (y : Fin 3) (a : Fin 2) : Fin 3 :=
  ⟨if y.val = 0 then 2 else a.val, by split <;> omega⟩

theorem literal_five_cycle : ∀ (a : Fin 2) (b c : Fin 4) (y z : Fin 3),
    aGuess b z = a ∨ bGuess a c = b ∨ cGuess b y = c ∨
    yGuess c z = y ∨ zGuess y a = z := by decide

#print axioms one_mid_small_impossible
#print axioms two_mid_equations
#print axioms two_mid_three_divisibility
#print axioms single_mid_schedule_balance
#print axioms base4
#print axioms base5
#print axioms base7
#print axioms base8
#print axioms base9
#print axioms literal_five_cycle
#print axioms shared_R_exclusion
#print axioms three_row_count
#print axioms one_incidence_forces_four
#print axioms bound_and_equality_types
#print axioms shared_bound_and_equality
#print axioms ratio_bound
#print axioms exact_intersection
#print axioms original_asymmetric_no_equality
end AsymBudget29
