import Std

/-! Coefficient algebra for the Euler-annihilator in the finite-layer
Gaussian stability proof. The actual operator is twice (u*d/du - alpha),
with k and e denoting twice the corresponding exponents. The analytic
Mellin, distribution and almost-periodic arguments are not formalized. -/
namespace FiniteLayerEuler80

abbrev Coeff := Nat → Int

def step (k e : Int) (q : Coeff) : Coeff
  | 0 => (k-e) * q 0
  | j+1 => (k-e + 2 * ((j+1 : Nat) : Int)) * q (j+1) - 2 * q j

def op (k : Int) : List Int → Coeff → Coeff
  | [], q => q
  | e :: es, q => op k es (step k e q)

def one : Coeff
  | 0 => 1
  | _+1 => 0

def lowZero (q : Coeff) (r : Nat) : Prop := ∀ j < r, q j = 0

def highZero (q : Coeff) (d : Nat) : Prop := ∀ j > d, q j = 0

theorem step_high (k e : Int) (q : Coeff) (d : Nat)
    (H : highZero q d) : highZero (step k e q) (d+1) := by
  intro j hj
  cases j with
  | zero => omega
  | succ j =>
    have h1 : j+1 > d := by omega
    have h2 : j > d := by omega
    simp [step, H (j+1) h1, H j h2]

theorem step_top (k e : Int) (q : Coeff) (d : Nat)
    (H : highZero q d) : step k e q (d+1) = (-2) * q d := by
  have h : d+1 > d := by omega
  simp [step, H (d+1) h]
  omega

theorem op_degree (k : Int) (es : List Int) (q : Coeff) (d : Nat)
    (H : highZero q d) :
    highZero (op k es q) (d+es.length) ∧
      op k es q (d+es.length) = (-2 : Int)^es.length * q d := by
  induction es generalizing q d with
  | nil => simp [op, H]
  | cons e es ih =>
    have Hs := step_high k e q d H
    have T := ih (step k e q) (d+1) Hs
    have hd : d+1+es.length = d+(e::es).length := by simp; omega
    rw [hd] at T
    constructor
    · exact T.1
    · change op k es (step k e q) (d+(e::es).length) = _
      rw [T.2, step_top k e q d H]
      simp [Int.pow_succ, Int.mul_assoc]

theorem step_low (k e : Int) (q : Coeff) (r : Nat)
    (H : lowZero q r) : lowZero (step k e q) r := by
  intro j hj
  cases j with
  | zero => simp [step, H 0 hj]
  | succ j =>
    have h2 : j < r := by omega
    simp [step, H (j+1) hj, H j h2]

theorem step_raise (k : Int) (q : Coeff) (r : Nat)
    (H : lowZero q r) : lowZero (step k (k+2*(r:Int)) q) (r+1) := by
  intro j hj
  by_cases h : j < r
  · exact step_low k _ q r H j h
  have heq : j=r := by omega
  subst j
  cases r with
  | zero => simp [step]
  | succ r =>
    have h0 : r < r+1 := by omega
    have hq := H r h0
    simp [step, hq]
    grind

-- All Euler factors commute, so the low-order annihilators may be placed first.
theorem step_commute (k e f : Int) (q : Coeff) :
    step k e (step k f q) = step k f (step k e q) := by
  funext j
  cases j with
  | zero => simp [step]; ac_rfl
  | succ j =>
    cases j with
    | zero => simp [step]; grind
    | succ j => simp [step]; grind

theorem op_append (k : Int) (a b : List Int) (q : Coeff) :
    op k (a++b) q = op k b (op k a q) := by
  induction a generalizing q with
  | nil => rfl
  | cons e es ih => simp [op, ih]

theorem op_perm (k : Int) {a b : List Int} (H : a.Perm b) (q : Coeff) :
    op k a q = op k b q := by
  induction H generalizing q with
  | nil => rfl
  | cons e H ih => exact ih (step k e q)
  | swap e f es => simp only [op, step_commute k e f q]
  | trans H1 H2 ih1 ih2 => exact (ih1 q).trans (ih2 q)

theorem op_low (k : Int) (es : List Int) (q : Coeff) (r : Nat)
    (H : lowZero q r) : lowZero (op k es q) r := by
  induction es generalizing q with
  | nil => exact H
  | cons e es ih => exact ih (step k e q) (step_low k e q r H)

-- An ordered prefix e=k,k+2,...,k+2(R-1) kills the first R coefficients.
def roots (k : Int) : Nat → List Int
  | 0 => []
  | r+1 => roots k r ++ [k+2*(r:Int)]

theorem roots_low (k : Int) (R : Nat) (q : Coeff) :
    lowZero (op k (roots k R) q) R := by
  induction R with
  | zero => intro j h; omega
  | succ r ih =>
    rw [roots, op_append]
    exact step_raise k _ r ih

theorem annihilator (k : Int) (R : Nat) (es rest : List Int) (q : Coeff)
    (H : es.Perm (roots k R ++ rest)) : lowZero (op k es q) R := by
  rw [op_perm k H, op_append]
  exact op_low k rest _ R (roots_low k R q)

theorem one_high : highZero one 0 := by
  intro j hj
  cases j with
  | zero => omega
  | succ j => rfl

theorem polynomial_degree (k : Int) (es : List Int) :
    highZero (op k es one) es.length ∧
      op k es one es.length = (-2 : Int)^es.length := by
  simpa [one] using op_degree k es one 0 one_high

theorem unique_top (k h K L : Nat) (hk : k ≤ K) (hh : h ≤ L)
    (H : k < K ∨ h < L) : k+2*h < K+2*L := by omega

#print axioms step_commute
#print axioms polynomial_degree
#print axioms annihilator
#print axioms unique_top
end FiniteLayerEuler80
