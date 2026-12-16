import Std

namespace PalindromicShortOscillation124

/-- For two multiples of the same denominator, the base difference is d*l. -/
theorem base_difference (d j l : Nat) :
    d*(j+l)=d*j+d*l := by
  exact Nat.mul_add d j l

/-- Exact numerator of the common-center phase difference, after cancelling d. -/
theorem diff_numerator (d j l : Nat) :
    (d*(j+l))^2 = (d*j)^2+d*l*(d*j+d*(j+l)) := by
  grind

/-- Compact Fourier support implies the uniform product cap a*l <= 4 M^3/H.
    The hypothesis is the cross-multiplied form of 2H*a*Delta <= 1,
    where Delta = l*(m+n)/(m^2*n^2). -/
theorem support_product_cap {M H a l m n : Nat}
    (hM : 0 < M) (hm : M <= m) (hm' : m <= 2*M)
    (hn : M <= n) (hn' : n <= 2*M)
    (hs : 2*H*a*l*(m+n) <= m*m*n*n) :
    H*a*l <= 4*M*M*M := by
  have hsum : 2*M <= m+n := by omega
  have hleft := Nat.mul_le_mul_left (2*H*a*l) hsum
  have hr1 := Nat.mul_le_mul hm' hm'
  have hr2 := Nat.mul_le_mul hn' hn'
  have hright := Nat.mul_le_mul hr1 hr2
  have hall : 2*H*a*l*(2*M) <= (2*M)*(2*M)*((2*M)*(2*M)) := by
    exact Nat.le_trans hleft (Nat.le_trans hs (by simpa [Nat.mul_assoc] using hright))
  have hfac : (4*M)*(H*a*l) <= (4*M)*(4*M*M*M) := by
    grind
  exact Nat.le_of_mul_le_mul_left hfac (by omega)

/-- Difference of fourth powers used in the j-curvature estimate. -/
theorem fourth_power_difference (j l : Nat) :
    (j+l)^4 = j^4+l*((j+l)^3+(j+l)^2*j+(j+l)*j^2+j^3) := by
  grind

/-- Cubic denominator separation is preserved after writing m=d*j. -/
theorem denominator_power (d j : Nat) : (d*j)^3=d^3*j^3 := by
  grind

#print axioms base_difference
#print axioms diff_numerator
#print axioms support_product_cap
#print axioms fourth_power_difference
#print axioms denominator_power

end PalindromicShortOscillation124
