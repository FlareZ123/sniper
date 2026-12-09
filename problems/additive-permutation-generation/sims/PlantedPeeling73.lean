import Std

theorem bin_sum (i j k : Int) (h : i <= j+k+2) :
    i-2 <= j+k := by omega

theorem bin_index (N j k : Int)
    (_hN : N >= 1) (hj : 0 <= j) (_hj' : j < N)
    (hk : j <= k) (hk' : k < 2*N) :
    0 <= 2*N-1+j-k ∧ 2*N-1+j-k < 2*N := by omega

theorem threshold_value : 4 * (629933524 : Nat) < 10000000000 := by decide

theorem activity_bound : (199 : Nat)^2 < 4*100^2 := by decide

-- After scaling a probability m=q/D, this proves 16*m^4 <= m/4.
theorem contraction_num (q D : Nat) (h : 4*q <= D) :
    (4*q)*(4*q)*(4*q)*q <= D*D*D*q := by
  have h2 := Nat.mul_le_mul h h
  have h3 := Nat.mul_le_mul h2 h
  exact Nat.mul_le_mul_right q h3

-- Atanh lower bound, clearing the denominators of the four positive terms.
theorem log_lower_num :
    (5145557208235763616 : Nat) * 105 * 299^7 =
      7477671160508923465 * 2 *
        (105*99*299^6 + 35*99^3*299^4 + 21*99^5*299^2 + 15*99^7) := by decide

-- Explicit rational upper bound on the entropy coefficient.
theorem coefficient_bound :
    200 * (517596156320785370574902633829441023 : Nat) <
      493 * 210026576895601870866260568738150000 := by decide

-- (11/5)/(1-9/10^13) < 221/100.
theorem product_bound :
    11 * 10^13 * 100 < (221 : Nat)*5*(10^13-9) := by decide

-- Verify the rational coefficient numerator/denominator by summing
-- the four exact rational terms over a common denominator.
def pL : Int := 5145557208235763616
def qL : Int := 7477671160508923465
def p1 : Int := 199*(1179*qL-1000*pL)
def q1 : Int := 50000*qL
def p2 : Int := 188*100
def q2 : Int := 125*2*199
def p3 : Int := 5*221*188*100^2
def q3 : Int := 18*125*199^3
def p4 : Int := 221^2*188*100^3
def q4 : Int := 15*125*199^5
theorem coefficient_identity :
    (517596156320785370574902633829441023 : Int)*q1*q2*q3*q4 =
      210026576895601870866260568738150000 *
       (p1*q2*q3*q4 + p2*q1*q3*q4 + p3*q1*q2*q4 + p4*q1*q2*q3) := by decide

#print axioms bin_sum
#print axioms bin_index
#print axioms threshold_value
#print axioms activity_bound
#print axioms contraction_num
#print axioms log_lower_num
#print axioms coefficient_bound
#print axioms product_bound
#print axioms coefficient_identity
