import Std

/-!
Finite-box translation inequalities over any linearly ordered commutative ring.
These are the nonstationary averaging bridge used by the companion manuscript.
The map from the concrete SOS certificate to the hypotheses is kept explicit:
this file does not itself formalize torus polynomials or covariance probability.
-/

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace FiniteBox19
open Lean.Grind Std

variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

attribute [local instance] Semiring.natCast Ring.intCast

def sum (n : Nat) (f : Nat → R) : R :=
  match n with
  | 0 => 0
  | n+1 => sum n f + f n

theorem sum_congr (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i = g i) : sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sum, sum, ih (by intro i hi; exact h i (by omega)), h n (by omega)]

theorem sum_add (n : Nat) (f g : Nat → R) :
    sum n (fun i => f i + g i) = sum n f + sum n g := by
  induction n with
  | zero => simp [sum, Semiring.add_zero]
  | succ n ih => simp only [sum, ih]; grind

theorem sum_sub (n : Nat) (f g : Nat → R) :
    sum n (fun i => f i - g i) = sum n f - sum n g := by
  induction n with
  | zero => simp [sum, Ring.sub_eq_add_neg, AddCommGroup.neg_zero, Semiring.add_zero]
  | succ n ih => simp only [sum, ih]; grind

theorem sum_mul (n : Nat) (c : R) (f : Nat → R) :
    sum n (fun i => c * f i) = c * sum n f := by
  induction n with
  | zero => simp [sum, Semiring.mul_zero]
  | succ n ih => simp only [sum, ih]; grind

theorem sum_const (n : Nat) (c : R) :
    sum n (fun _ => c) = (n : R) * c := by
  induction n with
  | zero => simp [sum, Semiring.natCast_zero, Semiring.zero_mul]
  | succ n ih => simp only [sum, ih, Semiring.natCast_succ]; grind

theorem sum_le (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i ≤ g i) : sum n f ≤ sum n g := by
  induction n with
  | zero => exact le_refl _
  | succ n ih =>
    have h1 := ih (by intro i hi; exact h i (by omega))
    have h2 := h n (by omega)
    simp only [sum]
    exact OrderedAdd.add_le_add h1 h2

theorem sum_nonneg (n : Nat) (f : Nat → R)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sum n f := by
  have := sum_le n (fun _ => 0) f h
  simpa [sum_const, Semiring.mul_zero] using this

theorem sum_shift_one (n : Nat) (f : Nat → R) :
    sum n (fun i => f (i+1)) + f 0 = sum n f + f n := by
  induction n with
  | zero => simp [sum, AddCommMonoid.zero_add]
  | succ n ih => simp only [sum]; grind

theorem sum_shift_bound (n a : Nat) (f : Nat → R) (lo hi : R)
    (h : ∀ i, lo ≤ f i ∧ f i ≤ hi) :
    sum n (fun i => f (i+a)) ≤ sum n f + (a : R)*(hi-lo) ∧
    sum n f ≤ sum n (fun i => f (i+a)) + (a : R)*(hi-lo) := by
  induction a with
  | zero => simp [Semiring.natCast_zero, Semiring.zero_mul, Semiring.add_zero]
  | succ a ih =>
    have hs := sum_shift_one n (fun i => f (i+a))
    have h0 := h a
    have hn := h (n+a)
    have hc : ((a+1 : Nat) : R) = (a : R)+1 := Semiring.natCast_succ a
    have he : (fun i => f (i+1+a)) = (fun i => f (i+(a+1))) := by
      funext i; congr 1; omega
    rw [he] at hs
    grind

def box (n : Nat) (f : Nat → Nat → R) : R :=
  sum n (fun i => sum n (fun j => f i j))

theorem box_le (n : Nat) (f g : Nat → Nat → R)
    (h : ∀ i j, i < n → j < n → f i j ≤ g i j) : box n f ≤ box n g := by
  apply sum_le
  intro i hi
  exact sum_le n _ _ (by intro j hj; exact h i j hi hj)

theorem box_add (n : Nat) (f g : Nat → Nat → R) :
    box n (fun i j => f i j + g i j) = box n f + box n g := by
  simp only [box, sum_add]

theorem box_mul (n : Nat) (c : R) (f : Nat → Nat → R) :
    box n (fun i j => c * f i j) = c * box n f := by
  simp only [box, sum_mul]

theorem box_const (n : Nat) (c : R) :
    box n (fun _ _ => c) = (n : R)*(n : R)*c := by
  simp only [box, sum_const]
  grind

theorem box_nonneg (n : Nat) (f : Nat → Nat → R)
    (h : ∀ i j, i < n → j < n → 0 ≤ f i j) : 0 ≤ box n f := by
  apply sum_nonneg
  intro i hi
  exact sum_nonneg n _ (by intro j hj; exact h i j hi hj)

theorem box_shift_bound (n a b : Nat) (f : Nat → Nat → R)
    (h : ∀ i j, -1 ≤ f i j ∧ f i j ≤ 1) :
    box n (fun i j => f (i+a) (j+b)) ≤ box n f + 2*(n:R)*((a:R)+(b:R)) ∧
    box n f ≤ box n (fun i j => f (i+a) (j+b)) + 2*(n:R)*((a:R)+(b:R)) := by
  have hy (i : Nat) := sum_shift_bound n b (fun j => f (i+a) j) (-1) 1 (h (i+a))
  have hyu := sum_le n
    (fun i => sum n (fun j => f (i+a) (j+b)))
    (fun i => sum n (fun j => f (i+a) j) + (b:R)*(1-(-1)))
    (by intro i hi; exact (hy i).1)
  have hyl := sum_le n
    (fun i => sum n (fun j => f (i+a) j))
    (fun i => sum n (fun j => f (i+a) (j+b)) + (b:R)*(1-(-1)))
    (by intro i hi; exact (hy i).2)
  have hg (i : Nat) : -(n:R) ≤ sum n (fun j => f i j) ∧
      sum n (fun j => f i j) ≤ (n:R) := by
    have h1 := sum_le n (fun _ => (-1:R)) (fun j => f i j)
      (by intro j hj; exact (h i j).1)
    have h2 := sum_le n (fun j => f i j) (fun _ => (1:R))
      (by intro j hj; exact (h i j).2)
    simp only [sum_const] at h1 h2
    grind
  have hx := sum_shift_bound n a (fun i => sum n (fun j => f i j)) (-(n:R)) (n:R) hg
  simp only [sum_add, sum_const] at hyu hyl
  unfold box
  grind


-- This elementary ordered-ring lemma bounds a signed coefficient times an error.
theorem product_upper (q e w E : R)
    (hq1 : -w ≤ q) (hq2 : q ≤ w) (he1 : -E ≤ e) (he2 : e ≤ E) :
    q*e ≤ w*E := by
  have h1 := OrderedRing.mul_nonneg
    (show 0 ≤ w+q by grind) (show 0 ≤ E-e by grind)
  have h2 := OrderedRing.mul_nonneg
    (show 0 ≤ w-q by grind) (show 0 ≤ E+e by grind)
  grind

theorem box_sum (n m : Nat) (f : Nat → Nat → Nat → R) :
    box n (fun u v => sum m (fun i => f i u v)) =
      sum m (fun i => box n (f i)) := by
  induction m with
  | zero => simp [sum, box_const, Semiring.mul_zero]
  | succ m ih =>
    change box n (fun u v => sum m (fun i => f i u v) + f m u v) =
      sum m (fun i => box n (f i)) + box n (f m)
    rw [box_add, ih]

/-!
Canonical covariance pairs are indexed by i. Their two-coordinate shift is
(a_i,b_i). The signed Laurent coefficient is q_i, with absolute-value majorant
w_i. Cancellation gives the constant canonical sum M at every base point;
positive semidefiniteness gives the nonnegative shifted sum at every base point.
No stationarity is assumed of f_i. The conclusion has its denominator cleared.
-/
theorem finite_box_transfer (m n D : Nat)
    (q w : Nat → R) (a b : Nat → Nat) (f : Nat → Nat → Nat → R) (M : R)
    (hcoeff : ∀ i, i < m → -w i ≤ q i ∧ q i ≤ w i)
    (hdegree : ∀ i, i < m → a i + b i ≤ D)
    (hbound : ∀ i, i < m → ∀ u v, -1 ≤ f i u v ∧ f i u v ≤ 1)
    (hcancel : ∀ u v, sum m (fun i => q i * f i u v) = M)
    (hpositive : ∀ u v, 0 ≤ sum m (fun i => q i * f i (u+a i) (v+b i))) :
    0 ≤ (n:R)*(n:R)*M + 2*(n:R)*(D:R)*sum m w := by
  have hn : (0:R) ≤ (n:R) := OrderedRing.natCast_nonneg
  have htwo : (0:R) ≤ 2*(n:R) := by grind
  have hterm (i : Nat) (hi : i < m) :
      q i * box n (fun u v => f i (u+a i) (v+b i)) ≤
        q i * box n (f i) + (2*(n:R)*(D:R))*w i := by
    have hb := box_shift_bound n (a i) (b i) (f i) (hbound i hi)
    have hd := OrderedRing.natCast_le_natCast_of_le (R := R) (a i+b i) D (hdegree i hi)
    rw [Semiring.natCast_add] at hd
    have he := OrderedRing.mul_le_mul_of_nonneg_left hd htwo
    have hu : box n (fun u v => f i (u+a i) (v+b i)) - box n (f i) ≤
        2*(n:R)*(D:R) := by grind
    have hl : -(2*(n:R)*(D:R)) ≤
        box n (fun u v => f i (u+a i) (v+b i)) - box n (f i) := by grind
    have hp := product_upper (q i)
      (box n (fun u v => f i (u+a i) (v+b i)) - box n (f i))
      (w i) (2*(n:R)*(D:R)) (hcoeff i hi).1 (hcoeff i hi).2 hl hu
    grind
  have hs := sum_le m
    (fun i => q i * box n (fun u v => f i (u+a i) (v+b i)))
    (fun i => q i * box n (f i) + (2*(n:R)*(D:R))*w i) hterm
  simp only [sum_add, sum_mul] at hs
  have hp := box_nonneg n
    (fun u v => sum m (fun i => q i * f i (u+a i) (v+b i)))
    (by intro u v hu hv; exact hpositive u v)
  rw [box_sum] at hp
  simp only [box_mul] at hp
  have hc : box n (fun u v => sum m (fun i => q i * f i u v)) =
      (n:R)*(n:R)*M := by
    have he : (fun u v => sum m (fun i => q i * f i u v)) = (fun _ _ => M) := by
      funext u v; exact hcancel u v
    rw [he, box_const]
  rw [box_sum] at hc
  simp only [box_mul] at hc
  grind

-- The exact numerical certificate from the degree-four example. The concrete
-- coefficient construction must supply these abstract inputs; they are not
-- asserted here as unproved facts about covariance kernels.
theorem degree_four_certificate_impossible (m : Nat)
    (q w : Nat → R) (a b : Nat → Nat) (f : Nat → Nat → Nat → R) (M : R)
    (hcoeff : ∀ i, i < m → -w i ≤ q i ∧ q i ≤ w i)
    (hdegree : ∀ i, i < m → a i + b i ≤ 60)
    (hbound : ∀ i, i < m → ∀ u v, -1 ≤ f i u v ∧ f i u v ≤ 1)
    (hcancel : ∀ u v, sum m (fun i => q i * f i u v) = M)
    (hpositive : ∀ u v, 0 ≤ sum m (fun i => q i * f i (u+a i) (v+b i)))
    (hmoment : 49*M = -8) (hmass : sum m w ≤ 16777216) : False := by
  have h := finite_box_transfer m 17179869184 60 q w a b f M
    hcoeff hdegree hbound hcancel hpositive
  grind

#print axioms sum_shift_bound
#print axioms box_shift_bound
#print axioms finite_box_transfer
#print axioms degree_four_certificate_impossible
end FiniteBox19
