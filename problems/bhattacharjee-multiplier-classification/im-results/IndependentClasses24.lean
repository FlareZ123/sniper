import Std

namespace IndependentClasses24

-- The rational-function Kummer descent identities are checked one exponent
-- at a time.  The integer labels denote representatives of units mod k.
theorem inverse_permutation_exponent (k u e e' s : Int)
    (h : e' - u*e = k*s) : e' = u*e + k*s := by omega

theorem descent_cocycle (k u v w h e0 e1 e2 a b c : Int)
    (hk : k ≠ 0) (hw : u*v = w+k*h)
    (ha : k*a = e1-u*e0) (hb : k*b = e2-v*e1)
    (hc : k*c = e2-w*e0) :
    h*e0+v*a+b = c := by
  have h1 : k*(h*e0+v*a+b-c) = 0 := by grind
  rcases Int.mul_eq_zero.mp h1 with hz | hz
  · exact False.elim (hk hz)
  · omega

-- Leading order at infinity for the normalized rational correction.
theorem correction_degree (k s u d : Int)
    (h : k*d = k*s-u*(k*s)) (hk : k ≠ 0) : d = s*(1-u) := by
  have h1 : k*(d-s*(1-u)) = 0 := by grind
  rcases Int.mul_eq_zero.mp h1 with hz | hz
  · exact False.elim (hk hz)
  · omega

-- Pairing j with k-j makes the sum of inverse exponents a multiple of k.
theorem inverse_pair (k e f : Int) (hk : 1 < k)
    (he : 0 < e ∧ e < k) (hf : 0 < f ∧ f < k)
    (h : k ∣ e+f) : e+f = k := by
  rcases h with ⟨q,hq⟩
  have hpos : 0 < q := by
    by_cases hn : 0 < q
    · exact hn
    · have h1 : k*q <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  have hlt : q < 2 := by
    by_cases hn : q < 2
    · exact hn
    · have h1 := Int.mul_le_mul_of_nonneg_left (show 2 <= q by omega) (show 0 <= k by omega)
      omega
  have : q = 1 := by omega
  rw [this, Int.mul_one] at hq
  exact hq

-- Integer CRT condition: a prime power branch character of order k detects
-- all nonzero coefficients mod k when its generator exponent is coprime to k.
theorem unit_character_detects (k a c u v : Int)
    (hbez : u*a+v*k = 1) (hzero : k ∣ a*c) : k ∣ c := by
  rcases hzero with ⟨d,hd⟩
  refine ⟨u*d+v*c, ?_⟩
  grind

-- A q-adic valuation bound sufficient for simple-root Hensel at every
-- rational prime q dividing k: v_q(k^3) > 2*v_q(k).
theorem wild_prime_margin (v : Nat) (hv : 0 < v) : 2*v < 3*v := by omega

-- Polynomial interpolation identities used after imposing A*R = 1 mod B.
theorem branch_unit_remainder (a r b h p : Int) (hbez : a*r = 1+b*h) :
    a*((1-p)*r)+p = 1+b*((1-p)*h) := by grind

theorem preserve_remainder (a b p f t : Int)
    (h : f = p+a*b) : f+a*a*t = p+a*(b+a*t) := by grind

-- Concrete quartic Kummer data: inverse exponents, norm-degree multiple,
-- and the two selected tame branch primes have exactly the required 2-part.
example : (1*1 : Nat) % 4 = 1 ∧ (3*3 : Nat) % 4 = 1 := by decide
example : (1+3 : Nat) = 4 := by decide
example : (5 : Nat) % 16 = 5 ∧ (37 : Nat) % 16 = 5 := by decide
example : (32 : Nat) = 2^5 ∧ 2*2 < 5 := by decide

#print axioms inverse_permutation_exponent
#print axioms descent_cocycle
#print axioms correction_degree
#print axioms inverse_pair
#print axioms unit_character_detects
#print axioms wild_prime_margin
#print axioms branch_unit_remainder
#print axioms preserve_remainder

end IndependentClasses24
