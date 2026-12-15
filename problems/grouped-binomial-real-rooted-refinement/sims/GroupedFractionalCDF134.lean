import Std
namespace GroupedFractionalCDF134
theorem sinBound : (3/4:Rat)<(7/8)^2 := by decide
theorem nodeBudget : (16/7:Rat)*(45/49)>2 := by decide
theorem expBudgetSmall1 : (3/2:Rat)<1+19/30 := by decide
theorem expBudgetSmall2 : (3:Rat)<1+32/25+(32/25)^2/2 := by decide
theorem expBudgetLarge1 : (3:Rat)<1+19/12+(19/12)^2/2 := by decide
theorem expBudgetLarge2 : (2:Rat)<1+5/4 := by decide
theorem ratioThreshold (b m:Rat) (hm:2≤m) (hl:2*m≤b) (hu:b<2*m+2) :
    2*m≤b ∧ b<3*m := by grind
theorem inversionExponent (M N b:Rat) (h:M=N+1) :
    1-b-N+M+b-2=0 := by grind
theorem phaseEndpoint (D M b:Rat) (h:M=b*(D+1)) :
    M+b=b*(D+2) := by grind
theorem cutExponentSmall (N:Rat) (h:20≤N) : 19*N≤20*(N-1) := by grind
theorem evenRootCount (h:Nat) : (h+1)+h=2*h+1 := by omega
theorem oddRootCount (h:Nat) : (h+1)+(h+1)=2*h+2 := by omega
#print axioms sinBound
#print axioms nodeBudget
#print axioms expBudgetSmall1
#print axioms expBudgetSmall2
#print axioms expBudgetLarge1
#print axioms expBudgetLarge2
#print axioms ratioThreshold
#print axioms inversionExponent
#print axioms phaseEndpoint
#print axioms cutExponentSmall
#print axioms evenRootCount
#print axioms oddRootCount
end GroupedFractionalCDF134
