import Std
namespace DesaiExponentialTailAgent71
set_option maxRecDepth 8192
set_option exponentiation.threshold 2048
set_option maxHeartbeats 2000000

theorem integralCenterRays (k n m : Nat) (hk : 1 <= k) (hk' : k < 18)
    (h : 4*k*n = (18-k)*(2*m+1)) : k = 2 ∨ k = 10 := by
  have hc : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 ∨ k = 12 ∨ k = 13 ∨ k = 14 ∨ k = 15 ∨ k = 16 ∨ k = 17 := by omega
  rcases hc with h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 <;> subst k <;> omega

theorem scalarConstants :
    10*24*3^20 < (5^20 : Nat) ∧
    25*24 > 9*26 ∧
    36*48*(2^20)^2 < 2^51 ∧
    36*24*1152*(2^20)^4 < 2^100 ∧
    256*55296*(2^20)^6 < 2^144 ∧
    36*2^144 < 2^150 ∧
    2^1024 > 1033^7 ∧ 4*1033^7 > 1035^7 ∧
    1024 > 7*106 ∧ 5*1024 > 7*53 ∧
    2^1024 > 2^150*(4*1024)^8 ∧ 4*1024^8 > 1026^8 := by decide
#print axioms integralCenterRays
#print axioms scalarConstants
end DesaiExponentialTailAgent71
