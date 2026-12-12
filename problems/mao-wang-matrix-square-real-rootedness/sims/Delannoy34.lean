import Std

set_option maxHeartbeats 0
namespace Delannoy34

-- The exact endpoint-count recurrence for E, N and NE paths.
def paths : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | a+1, b+1 => paths a (b+1) + paths (a+1) b + paths a b
termination_by a b => a+b

-- Zero-extended triangular coefficients in the source convention.
def coeff (n k : Nat) : Nat := if k ≤ n then paths (n-k) k else 0

theorem coeff_zero (n : Nat) : coeff n 0 = 1 := by
  cases n <;> simp [coeff, paths]

theorem coeff_out (n k : Nat) (h : n < k) : coeff n k = 0 := by
  simp [coeff, Nat.not_le.mpr h]

theorem coeff_one (n : Nat) : coeff n n = 1 := by
  simp [coeff, paths]

theorem coeff_step (n k : Nat) :
  coeff (n+2) (k+1) = coeff (n+1) (k+1) + coeff (n+1) k + coeff n k := by
  by_cases h : k ≤ n
  · have e1 : n + 2 - (k+1) = n-k+1 := by omega
    have e2 : n + 1 - (k+1) = n-k := by omega
    have e3 : n + 1 - k = n-k+1 := by omega
    simp only [coeff, ite_eq_left (show k+1 ≤ n+2 by omega), ite_eq_left (show k+1 ≤ n+1 by omega), ite_eq_left (show k ≤ n+1 by omega), ite_eq_left h, e1,e2,e3]
    rw [paths.eq_3]
  · by_cases he : k = n+1
    · subst k
      rw [coeff_one, coeff_one, coeff_out (n+1) (n+1+1) (by omega), coeff_out n (n+1) (by omega)]
    · rw [coeff_out (n+2) (k+1) (by omega), coeff_out (n+1) (k+1) (by omega), coeff_out (n+1) k (by omega), coeff_out n k (by omega)]

-- A finite sum over 0 <= k < n, with general rational values.
def sumN (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_congr (f g : Nat → Rat) (n : Nat) (h : ∀ k, k < n → f k = g k) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, sumN, ih (fun k hk => h k (by omega)), h n (by omega)]

theorem sumN_add (f g : Nat → Rat) (n : Nat) : sumN (fun k => f k + g k) n = sumN f n + sumN g n := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_sub (f g : Nat → Rat) (n : Nat) : sumN (fun k => f k - g k) n = sumN f n - sumN g n := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_mul (a : Rat) (f : Nat → Rat) (n : Nat) : sumN (fun k => a * f k) n = a * sumN f n := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_shift (f : Nat → Rat) (n : Nat) : sumN f (n+1) = f 0 + sumN (fun k => f (k+1)) n := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN] at *; grind

-- Source row generating polynomial, evaluated at an arbitrary rational x.
def row (n : Nat) (x : Rat) : Rat := sumN (fun k => (coeff n k : Rat) * x^k) (n+1)

theorem row_zero (x : Rat) : row 0 x = 1 := by
  simp [row, sumN, coeff, paths] <;> grind

theorem row_one (x : Rat) : row 1 x = 1+x := by
  simp [row, sumN, coeff, paths]; grind

theorem row_recurrence (n : Nat) (x : Rat) : row (n+2) x = (1+x)*row (n+1) x + x*row n x := by
  unfold row
  rw [sumN_shift]
  have he : (fun k => (coeff (n+2) (k+1) : Rat) * x^(k+1)) =
      (fun k => (coeff (n+1) (k+1) : Rat)*x^(k+1) + x*((coeff (n+1) k : Rat)*x^k) + x*((coeff n k : Rat)*x^k)) := by
    funext k
    rw [coeff_step, Rat.natCast_add, Rat.natCast_add, Rat.pow_succ]
    grind
  rw [he, sumN_add, sumN_add, sumN_mul, sumN_mul]
  have ha : sumN (fun k => (coeff (n+1) (k+1) : Rat)*x^(k+1)) (n+2) = sumN (fun k => (coeff (n+1) (k+1) : Rat)*x^(k+1)) (n+1) := by
    rw [sumN, coeff_out (n+1) (n+1+1) (by omega)]
    simp [Rat.add_zero]
  rw [ha]
  have hb : sumN (fun k => (coeff n k : Rat)*x^k) (n+2) = sumN (fun k => (coeff n k : Rat)*x^k) (n+1) := by
    rw [sumN, coeff_out n (n+1) (by omega)]
    simp [Rat.add_zero]
  rw [hb]
  have hc := sumN_shift (fun k => (coeff (n+1) k : Rat)*x^k) (n+1)
  simp only [coeff_zero, Rat.natCast_ofNat, Rat.pow_zero, Rat.mul_one] at *
  grind

-- Exact divided difference for all degrees, not a sampled identity.
theorem divided_row (n : Nat) (x u v : Rat) (hs : u+v = 1+x) (hp : u*v = -x) :
    (u-v)*row n x = u^(n+1)-v^(n+1) := by
  have base0 : (u-v)*row 0 x = u^(0+1)-v^(0+1) := by
    rw [row_zero]; simp
  have base1 : (u-v)*row 1 x = u^(1+1)-v^(1+1) := by
    rw [row_one]; simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]; grind
  have step (n : Nat) (h0 : (u-v)*row n x = u^(n+1)-v^(n+1))
      (h1 : (u-v)*row (n+1) x = u^(n+1+1)-v^(n+1+1)) :
      (u-v)*row (n+2) x = u^(n+2+1)-v^(n+2+1) := by
    rw [row_recurrence]
    calc
      (u-v)*((1+x)*row (n+1) x+x*row n x) = (1+x)*((u-v)*row (n+1) x)+x*((u-v)*row n x) := by grind
      _ = (1+x)*(u^(n+1+1)-v^(n+1+1))+x*(u^(n+1)-v^(n+1)) := by rw [h0,h1]
      _ = u^(n+2+1)-v^(n+2+1) := by
        have hu : (1+x)*u+x = u*u := by grind
        have hv : (1+x)*v+x = v*v := by grind
        simp only [Rat.pow_succ]
        calc
          _ = (u^n*u)*((1+x)*u+x) - (v^n*v)*((1+x)*v+x) := by grind
          _ = _ := by rw [hu,hv]; grind
  have all (m : Nat) : ((u-v)*row m x = u^(m+1)-v^(m+1)) ∧ ((u-v)*row (m+1) x = u^(m+1+1)-v^(m+1+1)) := by
    induction m with
    | zero => exact ⟨base0, base1⟩
    | succ m ih => exact ⟨ih.2, step m ih.1 ih.2⟩
  exact (all n).1

-- The genuine ordinary matrix square row, not a coefficientwise square.
def squareRow (n : Nat) (x : Rat) : Rat := sumN (fun k => (coeff n k : Rat) * row k x) (n+1)

theorem divided_square (n : Nat) (x u v : Rat) (hs : u+v=1+x) (hp : u*v= -x) :
    (u-v)*squareRow n x = u*row n u - v*row n v := by
  unfold squareRow row
  rw [← sumN_mul, ← sumN_mul, ← sumN_mul, ← sumN_sub]
  apply sumN_congr
  intro k hk
  have h := divided_row k x u v hs hp
  change (u-v)*((coeff n k : Rat)*row k x) = u*((coeff n k : Rat)*u^k) - v*((coeff n k : Rat)*v^k)
  calc
    _ = (coeff n k : Rat)*((u-v)*row k x) := by grind
    _ = (coeff n k : Rat)*(u^(k+1)-v^(k+1)) := by rw [h]
    _ = _ := by simp only [Rat.pow_succ]; grind

#print axioms coeff_step
#print axioms row_recurrence
#print axioms divided_row
#print axioms divided_square
end Delannoy34
