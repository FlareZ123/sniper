import Std.Tactic
namespace SliceOverlap8
set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem triple_budget_at_eight :
    (7:Rat)/5 * (8+1) + 8 < 4*8*7/10 := by decide +kernel
theorem triple_linear_start : (7:Rat)/5 + 8 < (7:Rat)/5*8 := by decide +kernel
theorem sparse_budget_coefficients :
    (8:Rat)*(7/10) - (32/3)*(3/10) = 12/5 ∧
    (32:Rat)/3*(3/10) = 16/5 := by decide +kernel
theorem ratio_shift_coefficients (u : Nat) :
    2*(u+2)*(2*(u+2)-1) = (u+3)^2 + (3*u^2+8*u+3) := by grind
theorem second_ratio_shift (u : Nat) :
    2*(u+2)^2*(2*(u+2)+1) = (u+3)^3 + (3*u^3+17*u^2+29*u+13) := by grind
def bound (N t C1 C2 : Nat) : Rat :=
    (14:Rat)/5*N*t*t/C1 + (12:Rat)/5*N*(N-1:Nat)*t*t/C2
def base (n : Nat) : Rat := 4*n*(n-1:Nat)/(n+2:Nat)
theorem wide_r1 : bound 1 2 2 3 < base 4 := by decide +kernel
theorem wide_r2 : bound 4 4 20 35 < base 8 := by decide +kernel
theorem wide_r3 : bound 13 6 252 462 < base 12 := by decide +kernel
theorem wide_r4_crude :
    (14:Rat)/5*(81/2)*8*8/3432 + (12:Rat)/5*(6561/4)*8*8/6435 < base 16 := by decide +kernel
theorem wide_ratio1 (u : Nat) :
    4*(4*(u+4)-1)*(4*(u+4)+1) =
      14*(2*(u+4))*(2*(u+4)+1) + (8*u^2+36*u+12) := by grind
theorem wide_ratio2 (u : Nat) :
    4*(4*(u+4)+1)*(4*(u+4)+3) =
      14*(2*(u+4)+1)*(2*(u+4)+2) + (8*u^2+44*u+32) := by grind
#print axioms triple_budget_at_eight
#print axioms triple_linear_start
#print axioms sparse_budget_coefficients
#print axioms ratio_shift_coefficients
#print axioms second_ratio_shift
#print axioms wide_r1
#print axioms wide_r2
#print axioms wide_r3
#print axioms wide_r4_crude
#print axioms wide_ratio1
#print axioms wide_ratio2
end SliceOverlap8
