import Std

namespace ScherbakRootFrequency33

-- The integer identities behind the reduced rational-root parametrization.
theorem root_numerator (p q a e : Int) :
    (p-q)*a*a+p*e*a = (p-q)*a*(a+e)+q*e*a := by
  grind

theorem root_denominator (P Q a e : Int) :
    Q*a + (P*(a+e)-Q*a) = P*(a+e) := by
  omega

theorem reduced_delta_identity (P Q a e : Int) :
    P*P*(a+e)*(a+e) + Q*Q*a*a - 2*P*Q*a*(a+e) =
      (P*(a+e)-Q*a)^2 := by
  grind

theorem residue_spacing (a b e : Int) :
    b*(b+e) - a*(a+e) = (b-a)*(b+a+e) := by
  grind

-- Exact constants used in the primorial and small-height estimates.
theorem prime_product_thresholds :
    36 * 4^9 <= (2*3*5*7*11*13*17*19 : Nat) ∧
    9 * 4^9 <= (3*5*7*11*13*17*19 : Nat) ∧
    4^8 <= (100000 : Nat) := by decide

theorem large_height_even (p h : Nat) (hp : 16 <= p) (hh : 1 <= h) :
    16*144 <= 25*6*p*h := by
  have h1 : 16 <= p*h := by
    calc
      16 <= p := hp
      _ = p*1 := by simp
      _ <= p*h := Nat.mul_le_mul_left p hh
  rw [Nat.mul_assoc (25*6) p h]
  omega

theorem large_height_odd (p h : Nat) (hp : 16 <= p) (hh : 2 <= h) :
    16*144 <= 25*3*p*h := by
  have h1 : 32 <= p*h := by
    calc
      32 = 16*2 := by decide
      _ <= p*2 := Nat.mul_le_mul_right 2 hp
      _ <= p*h := Nat.mul_le_mul_left p hh
  rw [Nat.mul_assoc (25*3) p h]
  omega

theorem small_height_even (p h : Nat) (hp : 4 <= p) (hh : 1 <= h) :
    16*36 <= 25*6*p*h := by
  have h1 : 4 <= p*h := by
    calc
      4 <= p := hp
      _ = p*1 := by simp
      _ <= p*h := Nat.mul_le_mul_left p hh
  rw [Nat.mul_assoc (25*6) p h]
  omega

theorem small_height_odd (p h : Nat) (hp : 5 <= p) (hh : 2 <= h) :
    16*36 <= 25*3*p*h := by
  have h1 : 10 <= p*h := by
    calc
      10 = 5*2 := by decide
      _ <= p*2 := Nat.mul_le_mul_right 2 hp
      _ <= p*h := Nat.mul_le_mul_left p hh
  rw [Nat.mul_assoc (25*3) p h]
  omega

theorem thirds_coefficient : 225*9 <= (8*256 : Nat) ∧ 16*324 <= (18*289 : Nat) := by decide

#print axioms root_numerator
#print axioms root_denominator
#print axioms reduced_delta_identity
#print axioms residue_spacing
#print axioms prime_product_thresholds
#print axioms large_height_even
#print axioms large_height_odd
#print axioms small_height_even
#print axioms small_height_odd
#print axioms thirds_coefficient

end ScherbakRootFrequency33
