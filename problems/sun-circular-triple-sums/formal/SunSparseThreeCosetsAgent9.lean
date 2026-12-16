import Std
namespace SunSparseThreeCosetsAgent9
/-- Quotient coefficients for support {0,1,-2}: the only repeated
    degree-three multiset residue is 0, shared by 3*0 and 2*1+(-2). -/
def patternA_other : List Int := [3,-6,1,2,-3,-4,-2]
theorem patternA_other_nodup : patternA_other.Nodup := by decide
/-- For the reflected support {0,1,3}, the only repeated residue is 3,
    shared by 3*1 and 3+2*0. -/
def patternB_other : List Int := [0,9,1,2,5,7,6]
theorem patternB_other_nodup : patternB_other.Nodup := by decide
#print axioms patternA_other_nodup
#print axioms patternB_other_nodup
end SunSparseThreeCosetsAgent9
