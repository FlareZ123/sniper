import Std

/-! Independent finite formal-series core for the minimax tail review.
Positive-integer support is checked, rather than assuming that a finite
composition truncation equals the intended coefficient. The analytic
inverse, renewal limit and asymptotic transfer remain prose arguments. -/
namespace MinimaxTailReview48
abbrev Series := Nat -> Rat

def sumTo (f : Nat -> Rat) : Nat -> Rat
  | 0 => f 0
  | n+1 => sumTo f n + f (n+1)

theorem sumTo_congr {f g : Nat -> Rat} (n : Nat)
    (h : ∀ i, i ≤ n -> f i = g i) : sumTo f n = sumTo g n := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumTo, sumTo, ih (fun i hi => h i (by omega)), h (n+1) (by omega)]

theorem sumTo_zero (f : Nat -> Rat) (n : Nat)
    (h : ∀ i, i ≤ n -> f i = 0) : sumTo f n = 0 := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumTo, ih (fun i hi => h i (by omega)), h (n+1) (by omega), Rat.add_zero]

theorem sumTo_nonnegative (f : Nat -> Rat) (n : Nat)
    (h : ∀ i, i ≤ n -> 0 ≤ f i) : 0 ≤ sumTo f n := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumTo]
    exact Rat.add_nonneg (ih (fun i hi => h i (by omega))) (h (n+1) (by omega))

theorem sumTo_scale (a : Rat) (f : Nat -> Rat) (n : Nat) :
    a * sumTo f n = sumTo (fun i => a * f i) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumTo, Rat.mul_add, ih, sumTo]

def convolution (f g : Series) (n : Nat) : Rat := sumTo (fun i => f i * g (n-i)) n

def delta : Series := fun n => if n = 0 then 1 else 0

def seriesPow (f : Series) : Nat -> Series
  | 0 => delta
  | k+1 => convolution f (seriesPow f k)

/-- The probability of a sum of k positive integer steps being n<k is zero. -/
theorem below_support (f : Series) (hf : f 0 = 0) (k n : Nat) (h : n < k) :
    seriesPow f k n = 0 := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
    unfold seriesPow convolution
    apply sumTo_zero
    intro i hi
    by_cases hz : i = 0
    · subst i; rw [hf, Rat.zero_mul]
    · have hlt : n-i < k := by omega
      rw [ih (n-i) hlt, Rat.mul_zero]

theorem power_nonnegative (f : Series) (hf : ∀ n, 0 ≤ f n) (k n : Nat) :
    0 ≤ seriesPow f k n := by
  induction k generalizing n with
  | zero => simp [seriesPow,delta]; split <;> decide
  | succ k ih =>
    unfold seriesPow convolution
    apply sumTo_nonnegative
    intro i hi
    exact Rat.mul_nonneg (hf i) (ih (n-i))

def tilt (f : Series) (r s : Rat) (n : Nat) : Rat := r^n * f n / s

theorem pow_add_rat (r : Rat) (i j : Nat) : r^(i+j) = r^i * r^j := by
  induction j with
  | zero => simp
  | succ j ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

/-- Actual convolution, with the factor on the other side of the induction
from A22's proof. No recurrence about coefficients is an assumption. -/
theorem tilt_power (f : Series) (r s : Rat) (hs : s ≠ 0) (k n : Nat) :
    s^k * seriesPow (tilt f r s) k n = r^n * seriesPow f k n := by
  induction k generalizing n with
  | zero =>
    by_cases hz : n = 0
    · subst n; simp [seriesPow,delta]
    · simp [seriesPow,delta,hz]
  | succ k ih =>
    simp only [seriesPow,convolution]
    rw [sumTo_scale,sumTo_scale]
    apply sumTo_congr
    intro i hi
    have hp : r^i * r^(n-i) = r^n := by
      rw [← pow_add_rat]
      congr 1
      omega
    change s^(k+1) * ((r^i*f i/s) * seriesPow (tilt f r s) k (n-i)) = _
    rw [Rat.pow_succ]
    calc
      _ = ((r^i*f i/s)*s)*(s^k*seriesPow (tilt f r s) k (n-i)) := by grind
      _ = (r^i*f i)*(r^(n-i)*seriesPow f k (n-i)) := by
        rw [Rat.div_mul_cancel hs, ih (n-i)]
      _ = _ := by grind

/-- Coefficient n is unchanged by allowing any larger finite outer cutoff. -/
theorem truncate_outer (a f : Series) (hf : f 0 = 0) (n d : Nat) :
    sumTo (fun k => a k * seriesPow f k n) (n+d) =
      sumTo (fun k => a k * seriesPow f k n) n := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.add_succ,sumTo,ih,below_support f hf (n+d+1) n (by omega),Rat.mul_zero,Rat.add_zero]

theorem tilt_composition (a f : Series) (r s : Rat) (hs : s ≠ 0) (n : Nat) :
    r^n * sumTo (fun k => a k * seriesPow f k n) n =
      sumTo (fun k => (a k*s^k)*seriesPow (tilt f r s) k n) n := by
  rw [sumTo_scale]
  apply sumTo_congr
  intro k hk
  have h := tilt_power f r s hs k n
  grind

/-- Direct conjugation: H K D H^{-1} D is involutive after complement,
if K D is an involution. This is purely a function identity. -/
theorem direct_conjugation {X : Type} (D H J K : X -> X)
    (hd : ∀ x, D (D x) = x) (hj : ∀ x, J (H x) = x)
    (hh : ∀ x, H (J x) = x) (hk : ∀ x, K (D (K (D x))) = x) :
    ∀ x, D (H (K (D (J (D (D (H (K (D (J (D x))))))))))) = x := by
  intro x
  rw [hd, hj, hk, hh, hd]

#print axioms below_support
#print axioms power_nonnegative
#print axioms tilt_power
#print axioms truncate_outer
#print axioms tilt_composition
#print axioms direct_conjugation
end MinimaxTailReview48
