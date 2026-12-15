import Lean

/-! Finite certificate for universal positivity of cubic exponential polynomials.
    No native_decide, external axioms, or unbounded enumeration. -/
namespace ExpPolyPos11

structure Term where
  base : Int
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  deriving DecidableEq, Repr

def value (t : Term) (n : Nat) : Int :=
  t.base ^ n * (t.c0 + t.c1*(n:Int) + t.c2*(n:Int)^2 + t.c3*(n:Int)^3)

def step (a : Nat) (t : Term) : Term :=
  ⟨t.base,
   t.base*(t.c0+t.c1+t.c2+t.c3)-(a:Int)*t.c0,
   t.base*(t.c1+2*t.c2+3*t.c3)-(a:Int)*t.c1,
   t.base*(t.c2+3*t.c3)-(a:Int)*t.c2,
   (t.base-(a:Int))*t.c3⟩

theorem step_value (a : Nat) (t : Term) (n : Nat) :
  value (step a t) n = value t (n+1) - (a:Int)*value t n := by
  simp only [value, step, Int.pow_succ, Int.natCast_succ]
  grind

def vals : List Term → Nat → Int
  | [], _ => 0
  | t::ts, n => value t n + vals ts n

theorem step_vals (a : Nat) (ts : List Term) (n : Nat) :
  vals (ts.map (step a)) n = vals ts (n+1) - (a:Int)*vals ts n := by
  induction ts with
  | nil => simp [vals]
  | cons t ts ih =>
    simp only [List.map_cons, vals, step_value, ih]
    grind

def zeroTerm (t : Term) : Bool :=
  decide (t.c0 = 0 ∧ t.c1 = 0 ∧ t.c2 = 0 ∧ t.c3 = 0)

theorem zeroTerm_value (t : Term) (h : zeroTerm t = true) (n : Nat) : value t n = 0 := by
  have hz : t.c0 = 0 ∧ t.c1 = 0 ∧ t.c2 = 0 ∧ t.c3 = 0 := of_decide_eq_true h
  simp [value, hz.1, hz.2.1, hz.2.2.1, hz.2.2.2]

theorem allZero_vals (ts : List Term) (h : ts.all zeroTerm = true) (n : Nat) : vals ts n = 0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    simp [vals, zeroTerm_value t h.1 n, ih h.2]

def cert : List Nat → List Term → Nat → Bool
  | [], ts, _ => ts.all zeroTerm
  | a::as, ts, N => decide (0 ≤ vals ts N) && cert as (ts.map (step a)) N

theorem cert_nonneg (as : List Nat) (ts : List Term) (N : Nat) (h : cert as ts N = true) :
  ∀ k : Nat, 0 ≤ vals ts (N+k) := by
  induction as generalizing ts with
  | nil =>
    intro k
    rw [allZero_vals ts h (N+k)]
    decide
  | cons a as ih =>
    simp only [cert, Bool.and_eq_true, decide_eq_true_eq] at h
    have hd := ih (ts.map (step a)) h.2
    intro k
    induction k with
    | zero => simpa using h.1
    | succ k hk =>
      have hdelta := hd k
      rw [step_vals] at hdelta
      have hm : 0 ≤ (a:Int)*vals ts (N+k) := Int.mul_nonneg (Int.natCast_nonneg a) hk
      have he : N + (k+1) = N+k+1 := by omega
      rw [he]
      omega

theorem cert_pos (a : Nat) (as : List Nat) (ts : List Term) (N : Nat)
    (ha : 0 < a) (h0 : 0 < vals ts N) (h : cert (a::as) ts N = true) :
    ∀ k : Nat, 0 < vals ts (N+k) := by
  have htail : cert as (ts.map (step a)) N = true := by
    simp only [cert, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2
  have hd := cert_nonneg as (ts.map (step a)) N htail
  intro k
  induction k with
  | zero => simpa using h0
  | succ k hk =>
    have hdelta := hd k
    rw [step_vals] at hdelta
    have hm : 0 < (a:Int)*vals ts (N+k) := Int.mul_pos (by omega) hk
    have he : N + (k+1) = N+k+1 := by omega
    rw [he]
    omega

-- The coefficient of t^(n+2)/(n+2)! in source G1, written in n.
def g1Terms : List Term :=
  [⟨4,678,-87,3,0⟩,⟨3,-1248,12,-6,0⟩,⟨2,670,65,3,0⟩,⟨1,-100,-26,0,0⟩]
def g1 (n : Nat) := vals g1Terms n

theorem g1_correspondence (m : Nat) :
    let n : Int := (m:Int)+2
    g1 m = 3*4^m*(n^2-33*n+288)-2*3^(m+1)*(n^2-6*n+216)+2^m*(3*n^2+53*n+552)-2*(13*n+24) := by
  simp only [g1, g1Terms, vals, value, Int.one_pow, Int.pow_succ]
  grind

theorem g1_tail : ∀ k : Nat, 0 < g1 (9+k) :=
  cert_pos 1 [1,2,2,2,3,3,3,4,4,4] g1Terms 9 (by decide) (by decide) (by decide)

theorem g1_positive (m : Nat) (hm : 2 ≤ m) : 0 < g1 m := by
  by_cases h : 9 ≤ m
  · have he : m = 9+(m-9) := by omega
    rw [he]
    exact g1_tail _
  · have hs : m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 := by omega
    rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem g1_initial : g1 0 = 0 ∧ g1 1 = 0 ∧ g1 2 = 120 := by decide

-- The coefficient of t^(n+3)/(n+3)! in source G2, written in n.
def g2Terms : List Term :=
  [⟨3,-1650,431,-36,1⟩,⟨2,1674,217,-4,1⟩,⟨1,-24,5,7,-2⟩]
def g2 (n : Nat) := vals g2Terms n

theorem g2_correspondence (m : Nat) :
    let n : Int := (m:Int)+3
    g2 m = 3^m*(n^3-45*n^2+674*n-3294)+2^m*(n^3-13*n^2+268*n+960)-(2*n^3-25*n^2+91*n-78) := by
  simp only [g2, g2Terms, vals, value, Int.one_pow]
  grind

theorem g2_tail : ∀ k : Nat, 0 < g2 (4+k) :=
  cert_pos 1 [1,1,1,2,2,2,2,3,3,3,3] g2Terms 4 (by decide) (by decide) (by decide)

theorem g2_positive (m : Nat) (hm : 2 ≤ m) : 0 < g2 m := by
  by_cases h : 4 ≤ m
  · have he : m = 4+(m-4) := by omega
    rw [he]
    exact g2_tail _
  · have hs : m = 2 ∨ m = 3 := by omega
    rcases hs with rfl|rfl <;> decide

theorem g2_initial : g2 0 = 0 ∧ g2 1 = 0 ∧ g2 2 = 82 := by decide

-- The coefficient of t^(n+3)/(n+3)! in source G3, written in n.
def g3Terms : List Term :=
  [⟨4,-4514,927,-54,1⟩,⟨3,8658,-813,96,-3⟩,⟨2,-4770,-157,-68,3⟩,⟨1,626,109,8,-1⟩]
def g3 (n : Nat) := vals g3Terms n

theorem g3_correspondence (m : Nat) :
    let n : Int := (m:Int)+3
    g3 m = 4^m*(n^3-63*n^2+1278*n-7808)-3^m*(3*n^3-123*n^2+1470*n-12042)+2^m*(3*n^3-95*n^2+332*n-4992)-(n^3-17*n^2-34*n-398) := by
  simp only [g3, g3Terms, vals, value, Int.one_pow]
  grind

theorem g3_tail : ∀ k : Nat, 0 < g3 (3+k) :=
  cert_pos 1 [1,1,1,2,2,2,2,3,3,3,3,4,4,4,4] g3Terms 3 (by decide) (by decide) (by decide)

theorem g3_positive (m : Nat) (hm : 1 ≤ m) : 0 < g3 m := by
  by_cases h : 3 ≤ m
  · have he : m = 3+(m-3) := by omega
    rw [he]
    exact g3_tail _
  · have hs : m = 1 ∨ m = 2 := by omega
    rcases hs with rfl|rfl <;> decide

theorem g3_initial : g3 0 = 0 ∧ g3 1 = 12 := by decide

-- Literal source polynomial times exponential coefficients: n! [t^n].
def coef (t : Term) (n : Nat) : Int :=
  t.c0*t.base^n +
  (if 1 ≤ n then t.c1*(n:Int)*t.base^(n-1) else 0) +
  (if 2 ≤ n then t.c2*(n:Int)*((n:Int)-1)*t.base^(n-2) else 0) +
  (if 3 ≤ n then t.c3*(n:Int)*((n:Int)-1)*((n:Int)-2)*t.base^(n-3) else 0)
def coefs : List Term → Nat → Int
  | [], _ => 0
  | t::ts, n => coef t n + coefs ts n

def sourceG1 : List Term := [⟨4,54,-24,3,0⟩,⟨3,-144,10,-6,0⟩,⟨2,138,28,3,0⟩,⟨1,-48,-26,0,0⟩]
def sourceG2 : List Term := [⟨3,-122,70,-14,1⟩,⟨2,120,64,-5,1⟩,⟨1,78,-68,19,-2⟩,⟨0,-76,-18,0,0⟩]
def sourceG3 : List Term := [⟨4,-122,76,-15,1⟩,⟨3,446,-150,38,-3⟩,⟨2,-624,60,-43,3⟩,⟨1,398,50,14,-1⟩,⟨0,-98,-36,0,0⟩]

theorem literalG1 (m : Nat) : coefs sourceG1 (m+2) = g1 m := by
  have h1 : 1 ≤ m+2 := by omega
  have h2 : 2 ≤ m+2 := by omega
  have h3 : m+2-1 = m+1 := by omega
  simp only [sourceG1, coefs, coef, h1, h2, h3, Nat.add_sub_cancel, ite_true, g1, g1Terms, vals, value, Int.natCast_add, Int.pow_succ, Int.one_pow]
  grind

theorem literalG2 (m : Nat) : coefs sourceG2 (m+3) = g2 m := by
  have h1 : 1 ≤ m+3 := by omega
  have h2 : 2 ≤ m+3 := by omega
  have h3 : 3 ≤ m+3 := by omega
  have e1 : m+3-1 = m+2 := by omega
  have e2 : m+3-2 = m+1 := by omega
  simp only [sourceG2, coefs, coef, h1, h2, h3, e1, e2, Nat.add_sub_cancel, ite_true, g2, g2Terms, vals, value, Int.natCast_add, Int.pow_succ, Int.one_pow]
  grind

theorem literalG3 (m : Nat) : coefs sourceG3 (m+3) = g3 m := by
  have h1 : 1 ≤ m+3 := by omega
  have h2 : 2 ≤ m+3 := by omega
  have h3 : 3 ≤ m+3 := by omega
  have e1 : m+3-1 = m+2 := by omega
  have e2 : m+3-2 = m+1 := by omega
  simp only [sourceG3, coefs, coef, h1, h2, h3, e1, e2, Nat.add_sub_cancel, ite_true, g3, g3Terms, vals, value, Int.natCast_add, Int.pow_succ, Int.one_pow]
  grind

theorem sourceG1_nonneg (n : Nat) : 0 ≤ coefs sourceG1 n := by
  by_cases h : 4 ≤ n
  · have e : n = (n-2)+2 := by omega
    rw [e, literalG1]
    exact Int.le_of_lt (g1_positive _ (by omega))
  · have hn : n=0 ∨ n=1 ∨ n=2 ∨ n=3 := by omega
    rcases hn with rfl|rfl|rfl|rfl <;> decide

theorem sourceG2_nonneg (n : Nat) : 0 ≤ coefs sourceG2 n := by
  by_cases h : 5 ≤ n
  · have e : n = (n-3)+3 := by omega
    rw [e, literalG2]
    exact Int.le_of_lt (g2_positive _ (by omega))
  · have hn : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 := by omega
    rcases hn with rfl|rfl|rfl|rfl|rfl <;> decide

theorem sourceG3_nonneg (n : Nat) : 0 ≤ coefs sourceG3 n := by
  by_cases h : 4 ≤ n
  · have e : n = (n-3)+3 := by omega
    rw [e, literalG3]
    exact Int.le_of_lt (g3_positive _ (by omega))
  · have hn : n=0 ∨ n=1 ∨ n=2 ∨ n=3 := by omega
    rcases hn with rfl|rfl|rfl|rfl <;> decide

theorem source_positive_witness : coefs sourceG1 4 = 120 ∧ coefs sourceG2 5 = 82 ∧ coefs sourceG3 4 = 12 := by decide
#print axioms sourceG1_nonneg
#print axioms sourceG2_nonneg
#print axioms sourceG3_nonneg
#print axioms source_positive_witness
#print axioms literalG1
#print axioms literalG2
#print axioms literalG3
#print axioms cert_nonneg
#print axioms cert_pos
#print axioms g1_correspondence
#print axioms g1_positive
#print axioms g1_initial
#print axioms g2_correspondence
#print axioms g2_positive
#print axioms g2_initial
#print axioms g3_correspondence
#print axioms g3_positive
#print axioms g3_initial
end ExpPolyPos11
