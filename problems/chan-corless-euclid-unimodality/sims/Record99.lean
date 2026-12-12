import Std

namespace Record99

-- Aggregate counts over middle words. N = count; U = sum of left records
-- (= sum of right records by reversal); V = sum of products of records;
-- M = sum(minimum-1). B and C count one- and two-letter extensions.
theorem covariance_count_identity (t N U V M B C : Int)
    (hB : B = t*N-U)
    (hC : C = t*t*N-2*t*U+V-M) :
    B*B-N*C = U*U-N*V+N*M := by
  subst B C
  grind

-- Conditional covariance of two different slots in a uniform r-subset
-- of z slots, with all denominators cleared.
theorem slot_covariance_numerator (r z : Int) :
    r*(r-1)*z*z-r*r*z*(z-1) = -r*z*(z-r) := by
  grind

-- Rational inequalities after multiplying by positive denominators.
theorem scalar_margin : (4*51*4*3 : Nat) < 50*25*2 := by decide

theorem factorial_tail_constant :
    (3*1000000 : Nat) < 428572*7 ∧
    (9*1000000 : Nat) < 391305*23 ∧
    (45*1000000 : Nat) < 149502*301 ∧
    (189*1000000 : Nat) < 38361*4927 ∧
    (243*1000000 : Nat) < 7532*32263 ∧
    (891*1000000 : Nat) < 1205*739421 ∧
    (3159*1000000 : Nat) < 164*19367327 ∧
    (4*15*3^8*1000000 : Nat) < 1413*3*2^8*362880 ∧
    (428572+391305+149502+38361+7532+1205+164+1413 : Nat) < 1020000 := by decide

#print axioms covariance_count_identity
#print axioms slot_covariance_numerator
#print axioms scalar_margin
#print axioms factorial_tail_constant
end Record99
