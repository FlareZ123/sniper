import Std

namespace Discriminant60

/-- The gap used in the pair sieve, without a modular or range hypothesis. -/
theorem quadratic_gap (m n : Int) :
    m*(m+1)-n*(n+1) = (m-n)*(m+n+1) := by
  grind

/-- For the negative-discriminant sign the exceptional residue is a square. -/
theorem negative_sign_square (n : Int) :
    4*n*(n+1)+1 = (2*n+1)*(2*n+1) := by
  grind

/-- For the positive-discriminant sign the exceptional residue is a shifted square. -/
theorem positive_sign_square (n : Int) :
    4*n*(n+1)-1 = (2*n+1)*(2*n+1)-2 := by
  grind

/-- If two potential large factors each exceed the square-root cutoff, their
    product exceeds the whole counting range. -/
theorem two_large_factors (X y p q : Nat)
    (hy : X < y*y) (hp : y < p) (hq : y < q) : X < p*q := by
  exact Nat.lt_of_lt_of_le hy (Nat.mul_le_mul (Nat.le_of_lt hp) (Nat.le_of_lt hq))

/-- A square divisor on either sign convention is exactly a linear
    congruence in the prime variable, after substituting k=p-n(n+1). -/
theorem square_shift_equiv (p n e q : Int) :
    q*q ∣ 4*(p-n*(n+1))+e ↔ q*q ∣ 4*p-(4*n*(n+1)-e) := by
  have h : 4*(p-n*(n+1))+e = 4*p-(4*n*(n+1)-e) := by grind
  rw [h]

/-- Every quadratic shift is even. -/
theorem shift_even (n : Nat) : 2 ∣ n*(n+1) := by
  rcases Nat.mod_two_eq_zero_or_one n with h|h
  · have hd : 2 ∣ n := Nat.dvd_of_mod_eq_zero h
    exact Nat.dvd_mul_right_of_dvd hd (n+1)
  · have hd : 2 ∣ n+1 := Nat.dvd_of_mod_eq_zero (by omega)
    exact Nat.dvd_mul_left_of_dvd hd n

def squares : List Int → Int
  | [] => 0
  | x :: xs => x*x + squares xs

def crossSquares (x : Int) : List Int → Int
  | [] => 0
  | y :: ys => (x-y)*(x-y) + crossSquares x ys

def pairSquares : List Int → Int
  | [] => 0
  | x :: xs => crossSquares x xs + pairSquares xs

theorem cross_identity (x : Int) (xs : List Int) :
    crossSquares x xs = (xs.length : Int)*x*x - 2*x*xs.sum + squares xs := by
  induction xs with
  | nil => simp [crossSquares, squares]
  | cons y ys ih =>
    simp only [crossSquares, squares, List.length_cons, List.sum_cons, ih]
    grind

theorem pair_identity (xs : List Int) :
    (xs.length : Int)*squares xs - xs.sum*xs.sum = pairSquares xs := by
  induction xs with
  | nil => simp [squares, pairSquares]
  | cons x xs ih =>
    simp only [squares, pairSquares, List.length_cons, List.sum_cons, cross_identity, ← ih]
    grind

theorem cross_nonnegative (x : Int) (xs : List Int) : 0 ≤ crossSquares x xs := by
  induction xs with
  | nil => simp [crossSquares]
  | cons y ys ih =>
    have h : 0 ≤ (x-y)*(x-y) := by simpa [Int.pow_succ] using Int.sq_nonneg (x-y)
    simp only [crossSquares]
    omega

theorem pair_nonnegative (xs : List Int) : 0 ≤ pairSquares xs := by
  induction xs with
  | nil => simp [pairSquares]
  | cons x xs ih =>
    have h := cross_nonnegative x xs
    simp only [pairSquares]
    omega

def nonzero : List Int → List Int
  | [] => []
  | x :: xs => if x = 0 then nonzero xs else x :: nonzero xs

theorem nonzero_sum (xs : List Int) : (nonzero xs).sum = xs.sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x = 0
    · simp [nonzero, h, ih]
    · simp [nonzero, h, ih]

theorem nonzero_squares (xs : List Int) : squares (nonzero xs) = squares xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x = 0
    · simp [nonzero, h, squares, ih]
    · simp [nonzero, h, squares, ih]

/-- The counting inequality actually used in the second-moment proof:
    the number of nonzero entries, not the length of the ambient interval. -/
theorem second_moment_support (xs : List Int) :
    xs.sum*xs.sum ≤ ((nonzero xs).length : Int)*squares xs := by
  have h := pair_identity (nonzero xs)
  have h0 := pair_nonnegative (nonzero xs)
  rw [nonzero_sum, nonzero_squares] at h
  omega

#print axioms quadratic_gap
#print axioms negative_sign_square
#print axioms positive_sign_square
#print axioms two_large_factors
#print axioms square_shift_equiv
#print axioms shift_even
#print axioms cross_identity
#print axioms pair_identity
#print axioms second_moment_support
end Discriminant60
