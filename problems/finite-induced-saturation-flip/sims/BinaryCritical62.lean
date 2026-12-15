import Std
namespace BinaryCritical62
theorem supportLarge (t k ell z : Int) (ht : 2 <= t)
    (hk : 6*t <= k) (he : ell <= 1+k/3)
    (hz : k-2*ell <= z) : 2 <= z := by omega
theorem supportSmall (k ell z : Int) (hk : 4 <= k)
    (he : ell <= k/3) (hz : k-2*ell <= z) : 2 <= z := by omega
theorem supportTiny (k ell z : Int) (hk : 2 <= k)
    (he : ell = 0) (hz : k-2*ell <= z) : 2 <= z := by omega
theorem pivotBudget (r rho e z : Int) (_he : 0 <= e) (hz : 0 <= z)
    (hr : r <= rho) (hb : e+2*rho+z <= 2*r+2) : e <= 2 := by omega
theorem defectRetained (r rho e z : Int) (he : 0 <= e) (hz : 0 <= z)
    (hr : r+1 <= rho) (hb : e+2*rho+z <= 2*r+2) : e = 0 ∧ z = 0 := by omega
theorem defectRemoved (r e z : Int) (he : 1 <= e) (hz : 0 <= z)
    (hb : e+2*r+z <= 2*r+2) : (e=1 ∧ z<=1) ∨ (e=2 ∧ z=0) := by omega
#print axioms supportLarge
#print axioms supportSmall
#print axioms supportTiny
#print axioms pivotBudget
#print axioms defectRetained
#print axioms defectRemoved
end BinaryCritical62
