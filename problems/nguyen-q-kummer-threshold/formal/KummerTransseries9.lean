import Std

namespace KummerTransseries9

-- Taylor coefficients of F(a,b). Denominators must not vanish.
def coeff (a b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => coeff a b n / (a^(n+1)+b)

-- Negative Laurent coefficients of the exact theta remainder.
def negCoeff (q b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => (b+q^n) * negCoeff q b n

theorem forward_coeff (a b : Rat) (n : Nat) (h : a^(n+1)+b ≠ 0) :
    a^(n+1)*coeff a b (n+1) + b*coeff a b (n+1) = coeff a b n := by
  rw [← Rat.add_mul, Rat.mul_comm, coeff]
  exact Rat.div_mul_cancel h

theorem negative_coeff (q b : Rat) (n : Nat) :
    q^n * negCoeff q b n + b*negCoeff q b n = negCoeff q b (n+1) := by
  rw [← Rat.add_mul, Rat.add_comm (q^n), negCoeff]

theorem negative_constant (q b : Rat) : negCoeff q b 1 = 1+b := by
  simp [negCoeff, Rat.pow_zero, Rat.mul_one, Rat.add_comm]

theorem terminating (q : Rat) (n : Nat) : negCoeff q (-1) (n+1) = 0 := by
  induction n with
  | zero => rw [negCoeff, Rat.pow_zero, Rat.neg_add_cancel, Rat.zero_mul]
  | succ n ih => rw [negCoeff, ih, Rat.mul_zero]

-- Every b=-q^j terminates the Laurent remainder after its j-th term.
theorem terminating_at (q : Rat) (j n : Nat) :
    negCoeff q (-(q^j)) (j+1+n) = 0 := by
  induction n with
  | zero => simp only [negCoeff];
            rw [Rat.neg_add_cancel, Rat.zero_mul]
  | succ n ih => rw [show j+1+(n+1) = (j+1+n)+1 by omega, negCoeff, ih, Rat.mul_zero]

-- Use twice the integer triangular exponent to avoid any division side conditions.
def tri2 (n : Int) : Int := n*(n+1)

theorem bilateral_shift (n m : Int) :
    tri2 n + tri2 m + 2*n*m = tri2 (n+m) := by
  unfold tri2
  simp only [Int.mul_add, Int.add_mul]
  grind

theorem theta_symmetry (n : Int) : tri2 (-n-1) = tri2 n := by
  unfold tri2
  grind

theorem theta_index_recurrence (n : Int) : tri2 n - tri2 (n-1) = 2*n := by
  unfold tri2
  grind

theorem normalized_exponent (k j : Int) :
    tri2 (k+j) - 2*k*(k+j) + k*(k-1) = tri2 j := by
  unfold tri2
  grind

theorem physical_exponent (k : Int) : tri2 k - 2*k = k*(k-1) := by
  unfold tri2
  grind

theorem transseries_error_exponent (k : Int) :
    2*tri2 k - 2*k - k*(k-1) = tri2 k := by
  unfold tri2
  grind

-- Algebraic check of the first inverse-series correction after the theta
-- symmetry cancels one factor of (k+1). The analytic identity is in prose.
theorem second_sector (k w v : Int) :
    w*((k+1)*w+v-w) = w*(k*w+v) := by
  grind

-- For the third sector the Lagrange coefficient [t^2] phi(t)^3 / 3
-- is phi0*phi1^2 + phi0^2*phi2, where phi_i are Taylor coefficients.
theorem third_sector (u v w : Int) :
    u*u*w+u*w*u+w*u*u+u*v*v+v*u*v+v*v*u =
      3*(u*u*w+u*v*v) := by
  grind

#print axioms forward_coeff
#print axioms negative_coeff
#print axioms negative_constant
#print axioms terminating
#print axioms terminating_at
#print axioms bilateral_shift
#print axioms theta_symmetry
#print axioms theta_index_recurrence
#print axioms normalized_exponent
#print axioms physical_exponent
#print axioms transseries_error_exponent
#print axioms second_sector
#print axioms third_sector
end KummerTransseries9
