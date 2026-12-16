import Std

/-! Algebraic checks for the all-order closure/minimal-band and leading-symbol
arguments. No special-function definitions or analytic recurrence theorem are
assumed to be formally imported. Abstract scalar ring/field hypotheses are
explicit theorem parameters. -/
namespace OdakeSharp145
open Lean.Grind

section Scalar
variable {K : Type} [CommRing K]

def prod (l : List K) : K := l.foldr (· * ·) 1

theorem prod_cons (a : K) (l : List K) : prod (a :: l) = a * prod l := rfl

theorem prod_zero_of_mem (l : List K) (h : 0 ∈ l) : prod l = 0 := by
  induction l with
  | nil => simp at h
  | cons a t ih =>
    rw [prod_cons]
    simp only [List.mem_cons] at h
    rcases h with h | h
    · rw [← h]; grind
    · rw [ih h]; grind

/-- A scalar polynomial evaluation with ascending coefficient list. -/
def eval (l : List K) (x : K) : K := l.foldr (fun a z => a + x*z) 0

def ad (E : Nat → K) (M : Nat → Nat → K) : Nat → Nat → K :=
  fun m n => (E m - E n) * M m n

def iter {V : Type} (f : V → V) : Nat → V → V
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem ad_iter (E : Nat → K) (M : Nat → Nat → K) (i m n : Nat) :
    iter (ad E) i M m n = (E m - E n)^i * M m n := by
  induction i with
  | zero => simp [iter]; grind
  | succ i ih =>
    change (E m - E n) * iter (ad E) i M m n = _
    rw [ih, Semiring.pow_succ]; grind

/-- Polynomial functional calculus in the commutator on a spectral matrix,
with coefficients evaluated on the *right* (column) eigenvalue. -/
def actPolynomial (E : Nat → K) (p : List (K → K)) (M : Nat → Nat → K) : Nat → Nat → K :=
  fun m n => (p.foldr (fun c z => c (E n) + (E m-E n)*z) 0) * M m n

theorem actPolynomial_cons (E : Nat → K) (p : List (K → K)) (c : K → K)
    (M : Nat → Nat → K) (m n : Nat) :
    actPolynomial E (c::p) M m n = c (E n) * M m n +
      ad E (actPolynomial E p M) m n := by
  simp [actPolynomial, ad]; grind

/-- Product of paired gap factors. Each pair is evaluated at the same
column index, and includes the signs separately even at collisions. -/
def pairFilter (roots : List (K × K)) (x : K) : K :=
  prod (roots.map fun (a,b) => (x-a)*(x-b))

theorem pairFilter_zero (roots : List (K × K)) (a b x : K)
    (h : (a,b) ∈ roots) (hx : x = a ∨ x = b) : pairFilter roots x = 0 := by
  apply prod_zero_of_mem
  rw [List.mem_map]
  refine ⟨(a,b), h, ?_⟩
  rcases hx with h | h <;> rw [h] <;> grind

/-- Exact off-diagonal elimination from the recurrence support. The roots
may depend on the column. This does not assume distinct gaps or invert a
zero gap. -/
theorem spectral_filter_diagonal (E : Nat → K) (M : Nat → Nat → K)
    (roots : Nat → List (K × K)) (N : Nat)
    (h : ∀ m n, N ≤ n → m ≠ n → M m n ≠ 0 →
       ∃ a b, (a,b) ∈ roots n ∧ (E m-E n = a ∨ E m-E n = b)) :
    ∀ m n, N ≤ n → m ≠ n → pairFilter (roots n) (E m-E n) * M m n = 0 := by
  intro m n hn hmn
  by_cases hz : M m n = 0
  · rw [hz]; grind
  · obtain ⟨a,b,hm,hgap⟩ := h m n hn hmn hz
    rw [pairFilter_zero (roots n) a b _ hm hgap]; grind

/-- On the diagonal, the residual uses the zero-gap product, with no division. -/
theorem spectral_filter_diagonal_value (E : Nat → K) (M : Nat → Nat → K)
    (roots : Nat → List (K × K)) (n : Nat) :
    pairFilter (roots n) (E n-E n) * M n n = pairFilter (roots n) 0 * M n n := by
  have hz : E n-E n = 0 := by grind
  rw [hz]

/-- Product of factors in a common leading symbol. The proof holds for
arbitrary lists, not just finitely many tested values of L. -/
theorem filter_eigenmode (l : List K) (x c : K) :
    l.foldr (fun a v => (x-a)*v) c = prod (l.map (fun a => x-a))*c := by
  induction l with
  | nil => simp [prod]; grind
  | cons a t ih => simp only [List.foldr_cons, List.map_cons, prod_cons]; rw [ih]; grind

end Scalar

section Shift
variable {K : Type} [CommRing K]

def sigmaPower (sigma : K → K) : Nat → K → K := iter sigma

def delta (sigma : K → K) (f : K) : K := sigma f - f

def outerProduct (sigma : K → K) (a : K) : Nat → K
  | 0 => 1
  | n+1 => outerProduct sigma a n * sigmaPower sigma n a

theorem prefix_shift (sigma : K → K) (a : K)
    (hmul : ∀ x y, sigma (x*y) = sigma x*sigma y) (hone : sigma 1 = 1) (n : Nat) :
    a * sigma (outerProduct sigma a n) = outerProduct sigma a (n+1) := by
  induction n with
  | zero => simp [outerProduct, sigmaPower, iter, hone]; grind
  | succ n ih =>
    rw [outerProduct, hmul]
    change a * (sigma (outerProduct sigma a n) * sigmaPower sigma (n+1) a) = _
    rw [← Semiring.mul_assoc, ih]
    rfl

/-- Exact recursion for the upper-shift coefficient of iterated
commutators. The ordinary Ore product rule is the mathematical interface. -/
def topShift (sigma : K → K) (a x : K) : Nat → K
  | 0 => x
  | n+1 => a * sigma (topShift sigma a x n) -
      topShift sigma a x n * sigmaPower sigma n a

theorem topShift_normalized (sigma : K → K) (a x : K)
    (hmul : ∀ x y, sigma (x*y) = sigma x*sigma y) (hone : sigma 1 = 1) (n : Nat) :
    topShift sigma a x n = outerProduct sigma a n * iter (delta sigma) n x := by
  induction n with
  | zero => simp [topShift, outerProduct, iter]; grind
  | succ n ih =>
    simp only [topShift, ih, hmul]
    have hp := prefix_shift sigma a hmul hone n
    change a * (sigma (outerProduct sigma a n) * sigma (iter (delta sigma) n x)) -
      (outerProduct sigma a n * iter (delta sigma) n x) * sigmaPower sigma n a =
      outerProduct sigma a (n+1) * (sigma (iter (delta sigma) n x) - iter (delta sigma) n x)
    rw [← Semiring.mul_assoc, hp]
    rw [outerProduct]
    grind

end Shift

section Field
variable {K : Type} [Field K]

theorem mul_ne_zero_of_ne_zero (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  intro h
  have hi := Field.mul_inv_cancel ha
  have hzero : (a*b)*a⁻¹ = 0 := by rw [h]; grind
  have he : (a*b)*a⁻¹ = b := by grind
  exact hb (he.symm.trans hzero)

theorem prod_ne_zero (l : List K) (h : ∀ a ∈ l, a ≠ 0) : prod l ≠ 0 := by
  induction l with
  | nil =>
    change (1:K) ≠ 0
    exact Ne.symm Field.zero_ne_one
  | cons a t ih =>
    rw [prod_cons]
    apply mul_ne_zero_of_ne_zero
    · exact h a (by simp)
    · apply ih
      intro b hb
      exact h b (by simp [hb])

/-- A harmonic cannot disappear under a product of scalar factors unless
one factor kills it. This is the exact coefficient argument for the
Jacobi and AW harmonic-support lower bound. -/
theorem harmonic_survives (l : List K) (x c : K) (hc : c ≠ 0)
    (hn : ∀ a ∈ l, x ≠ a) : l.foldr (fun a v => (x-a)*v) c ≠ 0 := by
  rw [filter_eigenmode]
  apply mul_ne_zero_of_ne_zero _ _ _ hc
  apply prod_ne_zero
  intro a ha
  rw [List.mem_map] at ha
  obtain ⟨b,hb,rfl⟩ := ha
  intro hz
  have h : x = b := by grind
  exact hn b hb h

end Field

section Gaps
variable {K : Type} [CommRing K]

def eL (n : K) := 4*n
def eJ (n a : K) := 4*n*(n+a)
def eW (n b : K) := n*(n+b-1)

theorem pairL (n k : K) :
    (eL (n+k)-eL n) + (eL (n-k)-eL n) = 0 ∧
    (eL (n+k)-eL n)*(eL (n-k)-eL n) = -16*k^2 := by
  unfold eL; grind

theorem pairJ (n k a : K) :
    eJ (n+k) a-eJ n a + (eJ (n-k) a-eJ n a)=8*k^2 ∧
    (eJ (n+k) a-eJ n a)*(eJ (n-k) a-eJ n a)=16*k^2*(k^2-eJ n a-a^2) := by
  unfold eJ; grind

theorem pairW (n k b : K) :
    eW (n+k) b-eW n b + (eW (n-k) b-eW n b)=2*k^2 ∧
    (eW (n+k) b-eW n b)*(eW (n-k) b-eW n b)=k^2*(k^2-4*eW n b-(b-1)^2) := by
  unfold eW; grind

def up (u v r s : K) := (s-1)*u+(r-1)*v
def down (u v r s : K) := (r-1)*u+(s-1)*v

theorem pairAW (u v r s : K) (h : r*s=1) :
    up u v r s+down u v r s=(r+s-2)*(u+v) ∧
    up u v r s*down u v r s=(r+s-2)*((r+s+2)*(u*v)-(u+v)^2) := by
  unfold up down; grind

/-- The highest-total-degree AW factor splits after passing to the
upper-shift symbol. Set u=delta and z=1. -/
theorem aw_top_factor (d r s : K) (h : r*s=1) :
    d^2-(r+s-2)*d-(r+s-2) = (d-(r-1))*(d-(s-1)) := by grind

/-- Jacobi weighted leading symbol: set H=-4 D^2 in angular coordinate
and adH=-8 D times the coefficient derivative, then divide by -4 per
factor. Here d is a scalar eigenvalue of the coefficient derivative. -/
theorem jacobi_top_factor (d k : K) :
    (-8*d)^2 - 16*k^2*(-4) = 64*(d^2+k^2) := by grind

end Gaps

#print axioms prod_zero_of_mem
#print axioms ad_iter
#print axioms actPolynomial_cons
#print axioms pairFilter_zero
#print axioms spectral_filter_diagonal
#print axioms spectral_filter_diagonal_value
#print axioms filter_eigenmode
#print axioms prefix_shift
#print axioms topShift_normalized
#print axioms harmonic_survives
#print axioms pairL
#print axioms pairJ
#print axioms pairW
#print axioms pairAW
#print axioms aw_top_factor
#print axioms jacobi_top_factor
end OdakeSharp145
