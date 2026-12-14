import Std

/-!
Finite-box translation inequalities over any linearly ordered commutative ring.
These are the nonstationary averaging bridge used by the companion manuscript.
The map from the concrete SOS certificate to the hypotheses is kept explicit:
this file does not itself formalize torus polynomials or covariance probability.
-/

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace FiniteBox19
open Lean.Grind Std

variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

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

#print axioms sum_shift_bound
#print axioms box_shift_bound
end FiniteBox19
