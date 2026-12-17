import Std
namespace AdditiveCutoff116
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Exact scalar part of the continuous derivative expansion.
def corr (y : Rat) : Rat := 3*y/2+3*y^2/4+y^3/3

theorem transposition_correction : corr 1 = 31/12 := by decide +kernel
theorem transposition_budget (m : Rat) : m/2+m*(m-1)/4=m*(m+1)/4 := by grind
theorem upper_margin : (3:Rat)/2*(-2+1/2)+corr 1=1/3 ∧ 0 < (3:Rat)/2*(-2+1/2)+corr 1 := by decide +kernel
theorem lower_margin : (3:Rat)/2*(-3+1/2)+corr 1= -7/6 ∧ (3:Rat)/2*(-3+1/2)+corr 1 < 0 := by decide +kernel
theorem six_cycle_shift : (2:Rat)/3/(9/2)=4/27 := by decide +kernel

-- The coefficient of the first denominator correction follows from
-- the leading finite sums of 1, i and i^2 after m=y*u/2.
theorem denominator_correction (y : Rat) : y+y/2+3*y^2/4+y^3/3=corr y := by unfold corr; grind

def H (m q : Nat) : Rat := (q : Rat)*(List.range m).foldl (fun x i => x*(1+1/(q:Rat)+(2*i:Nat)/(q:Rat)^2)) 1

def check (m : Nat) : Bool := decide (H m (2*m-2) < H m (2*m-3) ∧ H m (2*m-2) < H m (2*m-1))

theorem finite_boundary : (List.range 10).all (fun i => check (i+3)) = true := by decide +kernel

#print axioms transposition_correction
#print axioms transposition_budget
#print axioms upper_margin
#print axioms lower_margin
#print axioms six_cycle_shift
#print axioms denominator_correction
#print axioms finite_boundary
end AdditiveCutoff116
