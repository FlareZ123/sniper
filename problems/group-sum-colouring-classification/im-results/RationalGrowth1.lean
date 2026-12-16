import Std
set_option exponentiation.threshold 2000
set_option maxRecDepth 10000
namespace RationalGrowth1

/-- Concrete Wieferich examples; trial divisor certificates plus elementary
order and valuation arguments are explained in the manuscript. -/
theorem p1093_small_divisors : ∀ d : Fin 34, 2 ≤ d.val → 1093 % d.val ≠ 0 := by decide

theorem p3511_small_divisors : ∀ d : Fin 60, 2 ≤ d.val → 3511 % d.val ≠ 0 := by decide

theorem w1093 : 2^364 % (1093^2) = 1 := by decide

theorem w3511 : 2^1755 % (3511^2) = 1 := by decide

theorem cancellation7 : (2^(2+1)-1 : Nat)*(2^(2+1)-1) = 49 := by decide

theorem admissible7 : 7^2 ∣ (49 : Nat) := by decide

end RationalGrowth1
#print axioms RationalGrowth1.p1093_small_divisors
#print axioms RationalGrowth1.p3511_small_divisors
#print axioms RationalGrowth1.w1093
#print axioms RationalGrowth1.w3511
#print axioms RationalGrowth1.cancellation7
#print axioms RationalGrowth1.admissible7
