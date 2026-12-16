import Std
namespace Q12A21Cutoff
set_option maxRecDepth 10000
set_option exponentiation.threshold 10000

-- |a_1|<1/6, |a_2|<1/12, |a_3|<1/24 using 3<pi<4.
theorem sawtoothSquares : 9^2+13^2 < 16^2 ∧
    6^2+4^2 < 8^2 ∧ 3^2+1^2 < 4^2 := by decide
-- The coefficient sum over six nonzero frequencies is <7/12.
theorem coefficientBudget : 2*(4+2+1)=14 ∧ 14*12=7*24 := by decide
-- x/y^2 <=147/25; (147/25)^(1/12)<6/5.
theorem exponentialFactor : 147*5^12 < 25*6^12 := by decide
-- y>2^840, log(16*2^840)<591; raise the required inequality to power 24.
theorem exponentialBudget : 20^24*591^66*40^24 < 2^840 := by decide
-- y'/y=693/500; weighted prime interval S/y > 3/8.
theorem primeBudget : (193*400000-1193)*8 > 3*500*400000 := by decide
-- (7/4)*(1/40)+2/1024 < (3/8)/8 = 3/64.
theorem contradictionBudget : 7*512+160 < 3*8*160 := by decide
-- Exact interval/monotonicity prerequisites at m>=2^1682.
theorem intervalConstants : 5*2>7 ∧ 99^2<100^2 ∧ 25*2>49 ∧
    199*2^841>10000 ∧ 5^10*3^6 < 2^1682 ∧ 7*(840+4)<10*591 := by decide
-- exp(7/10)>2 follows from the first four terms of its series.
theorem logTwoUpper : 6000+4200+1470+343 > 2*6000 := by decide
#print axioms sawtoothSquares
#print axioms exponentialBudget
#print axioms primeBudget
#print axioms contradictionBudget
#print axioms intervalConstants
end Q12A21Cutoff
