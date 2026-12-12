import Std
namespace CenteredComposite102

-- Clearing the two scalar denominators gives this compact factorization.
theorem scalar_factor (n p u a : Int) :
    (n-2*p)*(a*(a-1)*(n-u-(p-a))+(p-a)*(p-a-1)*(u-a))
       -2*p*(p-1)*(u-a)*(n-u-(p-a))
    = (n*a-p*u)*(p-1)*(n-2*u)-(n-2)*(n-p)*a*(p-a) := by grind

-- The two factors on the left contain the full aligned modulus.
theorem aligned_square (D M V p a : Int) :
    (D*M*a-p*(D*V))*(p-1)*(D*M-2*(D*V))
    = D^2*(M*a-p*V)*(p-1)*(M-2*V) := by grind

-- Raw unit-row lengths at k=p*l+r, in doubled integer form.
theorem raw_triangle (p l r : Int) :
    (p-1)*(p*l*(l+1)+(2*r+2-p)*l)+r*(r+1)
    = (p-1)*(p*l*l+2*(r+1)*l)+r*(r+1) := by grind

-- The second endpoint coefficient in the signed scalar convolution.
theorem scalar_end_coeff (p a : Int) :
    (p-1)*(p-2*a)+a*(a-1)=(p-a)*(p-a-1) := by grind

theorem scalar_middle_coeff (p a : Int) :
    a*(a-1)+(p-1)*(p+2*a)-2*a*(a-1)+(p-a)*(p-a-1)
    = 2*p*(p-1) := by grind

-- A finite nonempty positive interval cannot be doubling-invariant.
private theorem pow_lower (t : Nat) : t+1 <= 2^t := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [Nat.pow_succ]
    omega

theorem no_doubling_interval (a : Nat) (ha : 1 <= a)
    (h : ∀ t : Nat, 2^t <= a → 2^(t+1) <= a) : False := by
  have hh (t : Nat) : 2^t <= a := by
    induction t with
    | zero => simpa using ha
    | succ t ih => exact h t ih
  have hb := pow_lower a
  have hc := hh a
  omega

-- Before exiting [1,a] the ordinary doubled representative does not wrap.
theorem double_no_wrap (a d j : Nat) (h : 2*a < d) (hj : j <= a) :
    2*j < d := by omega

theorem complement_digits (p m l r : Int) :
    p*m-2-(p*l+r)=p*(m-l-1)+(p-2-r) := by grind

#print axioms scalar_factor
#print axioms aligned_square
#print axioms raw_triangle
#print axioms scalar_end_coeff
#print axioms scalar_middle_coeff
#print axioms no_doubling_interval
#print axioms double_no_wrap
#print axioms complement_digits
end CenteredComposite102
