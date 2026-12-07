import Std

namespace CarouselTerminal34

/-- One lifted difference can tune the sum of an old starter. -/
theorem one_shift (m a : Nat) (hm : m % 3 ≠ 0) :
    a % 3 ≠ 0 ∨ (a + m) % 3 ≠ 0 := by omega

/-- Two old differences suffice to tune both complementary sums at once.
    `a` and `b` are the unshifted bases of the old copy and the large starter.
    Exactly one of each complementary pair receives the increment `m`. -/
theorem two_shifts (m a b : Nat) (hm : m % 3 ≠ 0) :
    (a % 3 ≠ 0 ∧ (b + 2*m) % 3 ≠ 0) ∨
    ((a + m) % 3 ≠ 0 ∧ (b + m) % 3 ≠ 0) ∨
    ((a + 2*m) % 3 ≠ 0 ∧ b % 3 ≠ 0) := by omega

/-- Shifting an old difference by `m` does not change its residue mod a
    divisor `k` of `m`. -/
theorem shift_residue {k m d : Nat} (h : k ∣ m) :
    (d+m) % k = d % k := by
  rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd h, Nat.add_zero, Nat.mod_mod]

/-- Adding any number of copies of the old order leaves the old gcd. -/
theorem shift_gcd (m a t : Nat) : (a+t*m).gcd m = a.gcd m := by
  rw [Nat.mul_comm t m, Nat.gcd_add_mul_left_left]

/-- The extra factor 3 is excluded by a nonzero residue of the total,
    not by requiring each difference to be a 3-unit. -/
theorem lift_gcd {m a k : Nat} (h : a.gcd m = k) (h3 : a % 3 ≠ 0) :
    a.gcd (3*m) = k := by
  have hOne : a.gcd 3 = 1 := by
    rw [Nat.gcd_comm a 3, Nat.gcd_rec]
    have hr : a % 3 = 1 ∨ a % 3 = 2 := by omega
    rcases hr with hr | hr <;> rw [hr] <;> decide
  have hd : a.gcd (3*m) ∣ k := by
    have H := Nat.gcd_mul_right_dvd_mul_gcd a 3 m
    rwa [hOne, h, Nat.one_mul] at H
  have hk : k ∣ a.gcd (3*m) := by
    rw [← h]
    exact Nat.gcd_dvd_gcd_of_dvd_right a (Nat.dvd_mul_left m 3)
  exact Nat.dvd_antisymm hd hk

/-- A row has exactly the two positive lifts in the half-interval for 3m. -/
theorem positive_lifts_bounds (m d : Nat) (hd : 0 < d) (hh : 2*d < m) :
    0 < d ∧ 2*d < 3*m ∧ 0 < d+m ∧ 2*(d+m) < 3*m := by omega

/-- Three-step starter when 4z < m. All entries have the same nonzero
    residue mod 3 and lie in the prescribed half-interval. -/
theorem small_z (m z : Nat) (hz : 0 < z) (hh : 4*z < m)
    (hm : m % 3 ≠ 0) (h3 : z % 3 = 0) :
    0 < m ∧ 2*m < 3*m ∧ 0 < m+z ∧ 2*(m+z) < 3*m ∧
    0 < m+2*z ∧ 2*(m+2*z) < 3*m ∧
    (m+z)%3 = m%3 ∧ (m+2*z)%3 = m%3 ∧
    (m+(m+z))%3 ≠ 0 ∧ (m+(m+z)+(m+2*z))%3 = 0 := by omega

/-- Three-step starter when 4z > m. -/
theorem large_z (m z : Nat) (hz : 0 < z) (hh : 2*z < m) (hh' : m < 4*z)
    (hm : m % 3 ≠ 0) (h3 : z % 3 = 0) :
    0 < m ∧ 2*m < 3*m ∧ 0 < m+z ∧ 2*(m+z) < 3*m ∧
    0 < m-2*z ∧ 2*(m-2*z) < 3*m ∧
    (m+z)%3 = m%3 ∧ (m-2*z)%3 = m%3 ∧
    (m+(m+z))%3 ≠ 0 ∧ (m+(m+z)+(m-2*z))%3 = 0 := by omega

/-- The omitted negative row is safe to leave unused. -/
theorem omitted_nonzero (m a : Nat) (ha : a < m) (h : a%3 ≠ m%3) :
    (m-a)%3 ≠ 0 := by omega

/-- At least one of the two lifts covers the 3-multiple whenever present;
    at most one is a multiple of 3. -/
theorem no_double_nonunit (m d : Nat) (hm : m%3 ≠ 0) :
    ¬ (d%3 = 0 ∧ (d+m)%3 = 0) := by omega

#print axioms one_shift
#print axioms two_shifts
#print axioms shift_residue
#print axioms shift_gcd
#print axioms lift_gcd
#print axioms positive_lifts_bounds
#print axioms small_z
#print axioms large_z
#print axioms omitted_nonzero
#print axioms no_double_nonunit

end CarouselTerminal34
