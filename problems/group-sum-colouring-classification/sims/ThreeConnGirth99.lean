import Std
namespace ThreeConnGirth99

theorem tailExponent (N : Int) (_hN : N ≥ 2) : 136*N - (200*N+1) ≤ -64*N := by omega
theorem edgeCountExponent (N m : Int) (hm : 2*m=3*N) (hN : N ≥ 0) : 12*N+3*m ≤ 17*N := by omega
theorem separatorCut (k : Int) (hk : k ≥ 2) : 3+3-2*k ≤ 2 := by omega
theorem relativeErrorMargin : (9: Int)-30+5 < 0 := by decide

#print axioms tailExponent
#print axioms edgeCountExponent
#print axioms separatorCut
#print axioms relativeErrorMargin
end ThreeConnGirth99
