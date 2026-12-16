import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace SphereRigidity118

-- The rational identities below are the algebraic core of a real-analytic
-- argument. No claim is made that the spherical harmonic / Riccati analysis
-- is formalized in Std.

theorem comonotone_cross (q r g h : Rat) :
    (q*g-r*h)*(q*h-r*g) = (q*q+r*r)*g*h-q*r*(g*g+h*h) := by
  grind

theorem comonotone_diagonal (q r g h : Rat)
    (H : 0 <= (q*g-r*h)*(q*h-r*g)) :
    q*r*(g*g+h*h) <= (q*q+r*r)*g*h := by
  rw [comonotone_cross] at H
  grind

theorem spectral_gap (j k t : Int) :
    (j+k)*(j+k+t) = j*(j+t)+k*(2*j+k+t) := by grind

theorem square_gap (a k t : Int) :
    (2*a+k)*(2*a+k+t) = 2*a*(a+t)+2*a*a+k*(4*a+k+t) := by grind

theorem spectral_monotone (j k t : Int) (hj : 0 <= j) (hk : 0 <= k)
    (ht : 0 <= t) : j*(j+t) <= (j+k)*(j+k+t) := by
  rw [spectral_gap]
  have H : 0 <= k*(2*j+k+t) := Int.mul_nonneg hk (by omega)
  omega

theorem square_multiplier_nonneg (a k t : Int) (ha : 0 <= a)
    (hk : 0 <= k) (ht : 0 <= t) :
    2*a*(a+t) <= (2*a+k)*(2*a+k+t) := by
  rw [square_gap]
  have H : 0 <= k*(4*a+k+t) := Int.mul_nonneg hk (by omega)
  have H' : 0 <= 2*a*a := Int.mul_nonneg (by omega) ha
  omega

-- Clearing denominators in the comparison of the spherical beta factors.
theorem beta_cross (s j : Int) :
    2*(s+j)*(1+j) - (2+j)*(s+2*j) = j*(s-2) := by grind

theorem beta_factor_monotone (s j : Int) (hs : 2 <= s) (hj : 0 <= j) :
    (2+j)*(s+2*j) <= 2*(s+j)*(1+j) := by
  have H := beta_cross s j
  have H' : 0 <= j*(s-2) := Int.mul_nonneg hj (by omega)
  omega

-- Cleared derivative identity for the monomial positive cone: with y=1+t,
-- (1-t^2)*j*(j-1)*y^(j-2) - s*t*j*y^(j-1)
-- equals j*(2*j+s-2)*y^(j-1) - j*(j+s-1)*y^j.
-- The polynomial factor is valid even at y=0 and is division-free.
theorem zonal_monomial_factor (j s t : Int) :
    (1-t*t)*j*(j-1) - s*t*j*(1+t) =
      (1+t)*(j*(2*j+s-2)-j*(j+s-1)*(1+t)) := by grind

-- Abstract row-pair accounting over any finite list. Repeated indices are
-- allowed in the algebra (the analytic applications index distinct sources).
def sumOn (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum

def pairSum (xs : List α) (R : α → α → Rat) : Rat :=
  match xs with
  | [] => 0
  | x :: ys => sumOn ys (fun y => R x y + R y x) + pairSum ys R

@[simp] theorem sumOn_nil (f : α → Rat) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons (x : α) (xs : List α) (f : α → Rat) :
    sumOn (x :: xs) f = f x + sumOn xs f := rfl

theorem sumOn_add (xs : List α) (f g : α → Rat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih => simp only [sumOn_cons, ih]; grind

theorem sumOn_mul (xs : List α) (c : Rat) (f : α → Rat) :
    sumOn xs (fun x => c * f x) = c * sumOn xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumOn_cons, ih]; grind

theorem sumOn_nonneg (xs : List α) (f : α → Rat)
    (hf : ∀ x ∈ xs, 0 <= f x) : 0 <= sumOn xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sumOn_cons]
    exact Rat.add_nonneg (hf x (by simp)) (ih (fun y hy => hf y (by simp [hy])))

theorem rows_pairs (xs : List α) (R : α → α → Rat) :
    sumOn xs (fun x => sumOn xs (R x)) =
      sumOn xs (fun x => R x x) + pairSum xs R := by
  induction xs with
  | nil => simp [pairSum]; grind
  | cons x xs ih =>
    simp only [sumOn_cons, pairSum]
    rw [sumOn_add, ih, sumOn_add]
    grind

theorem pairSum_nonneg (xs : List α) (R : α → α → Rat)
    (h : xs.Pairwise (fun x y => 0 <= R x y + R y x)) :
    0 <= pairSum xs R := by
  induction xs with
  | nil => simp [pairSum]
  | cons x xs ih =>
    rw [List.pairwise_cons] at h
    simp only [pairSum]
    exact Rat.add_nonneg (sumOn_nonneg _ _ h.1) (ih h.2)

theorem sumOn_congr (xs : List α) (f g : α → Rat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOn_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem row_pair_bound (xs : List α) (R : α → α → Rat) (w : α → Rat)
    (N M : Rat) (hrow : ∀ x ∈ xs, sumOn xs (R x) = N*w x)
    (hdiag : ∀ x ∈ xs, R x x = M*w x)
    (hp : xs.Pairwise (fun x y => 0 <= R x y + R y x))
    (hw : 0 < sumOn xs w) : M <= N := by
  have H := rows_pairs xs R
  rw [sumOn_congr _ _ _ hrow, sumOn_congr _ _ _ hdiag, sumOn_mul, sumOn_mul] at H
  have P := pairSum_nonneg xs R hp
  rcases (Rat.le_total : M <= N ∨ N <= M) with h | h
  · exact h
  · rcases Rat.le_iff_lt_or_eq.mp h with hl | he
    · have hm := Rat.mul_lt_mul_of_pos_right hl hw
      grind
    · grind

#print axioms comonotone_cross
#print axioms comonotone_diagonal
#print axioms spectral_gap
#print axioms square_gap
#print axioms spectral_monotone
#print axioms square_multiplier_nonneg
#print axioms beta_cross
#print axioms beta_factor_monotone
#print axioms zonal_monomial_factor
#print axioms rows_pairs
#print axioms pairSum_nonneg
#print axioms row_pair_bound

end SphereRigidity118
