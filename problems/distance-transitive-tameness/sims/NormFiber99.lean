import Std

-- Polynomial identities, with conjugate symbols independent.
theorem norm_difference (a A e E : Int) :
    (1 + a*E)*(1 + A*e) - (a+A)*(e+E) =
      (1-a*e)*(1-A*E) := by grind

theorem norm_polynomial (a A e E : Int) :
    (1 + a*E)*(1 + A*e) + (a+A)*(e+E) =
      (1+a*e)*(1+A*E) + 2*(a*E+A*e) := by grind

theorem discriminant (g h R : Int) :
    (g-(h+R)-R)^2 - 4*(h+R)*R = (g-h)^2 - 4*g*R := by grind

-- A set of >= q/2 elements in a group of q-1=m*r elements projects
-- onto strictly more than half the quotient's r classes.
theorem projected_majority (q r m gamma : Nat)
    (hq : q = m*r+1) (hcap : q <= m*(2*gamma)) : r < 2*gamma := by
  by_cases h : r < 2*gamma
  · exact h
  · have h' : 2*gamma <= r := by omega
    have h'' := Nat.mul_le_mul_left m h'
    omega

theorem reduced_half_degree (r gamma : Nat)
    (hr : r % 2 = 1) (hg : 2*gamma > r) :
    2*(gamma-1) >= r-1 := by omega

theorem large_cut (n cut deg : Nat) (hbound : cut <= n)
    (hc : 2*cut > n) (hd : 2*deg >= n) : n-cut < deg := by omega

-- In a cyclic subgroup of odd order 2k+1, the square of a generator
-- is again a generator: its (k+1)-st power has exponent 1 modulo order.
theorem odd_generator (k : Nat) : 2*(k+1) = (2*k+1)+1 := by omega

#print axioms norm_difference
#print axioms norm_polynomial
#print axioms discriminant
#print axioms projected_majority
#print axioms reduced_half_degree
#print axioms large_cut
#print axioms odd_generator
