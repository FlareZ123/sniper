import Std

namespace EarCharge30

-- Component contraction identity, expressed over integers to avoid truncation.
theorem contraction_identity (a b s r R ell d : Int)
    (hr : r = R + s) (hd : d = 3*r + 2*a - b - 3 - ell) :
    d = R + 2*(a-1+R) - b + 3*s - 1 - ell := by omega

theorem connector_cycle (j k r p : Int)
    (hkj : j <= k) (hr : 1 <= r) (hp : p <= k) :
    1 <= 2*(k-1)-j+3*r-p := by omega

theorem connector_large (j k p : Int)
    (hkj : j+2 <= k) (hp : p <= k) :
    0 <= 2*(k-1)-j-p := by omega

theorem connector_tree_equal (j k p : Int)
    (hkj : j=k) (hp : p <= k-2) :
    0 <= 2*(k-1)-j-p := by omega

theorem connector_tree_next (j k p : Int)
    (hkj : j+1=k) (hp : p <= k-1) :
    0 <= 2*(k-1)-j-p := by omega

theorem principal_special (k l p q : Int)
    (hk : k>=2) (hl : l>=1) (hp : p<=1)
    (hq : q<=l) (hq1 : l=1 -> q=0) :
    5 <= 2*k-p+2*l-q := by omega

theorem total_defect (sumPeripheral principal D : Int)
    (hp : 4<=principal) (hs : 0<=sumPeripheral)
    (hD : D=principal+sumPeripheral-2) : 2<=D := by omega

theorem residue_zero (D n : Int) (hD : D>=2) (hn : n%3=0)
    (hc : (D+n)%3=0) : D>=3 := by omega

theorem residue_one (D n : Int) (hD : D>=2) (_hn : n%3=1)
    (_hc : (D+n)%3=0) : D>=2 := by omega

theorem residue_two (D n : Int) (hD : D>=2) (hn : n%3=2)
    (hc : (D+n)%3=0) : D>=4 := by omega

#print axioms contraction_identity
#print axioms connector_cycle
#print axioms connector_large
#print axioms connector_tree_equal
#print axioms connector_tree_next
#print axioms principal_special
#print axioms total_defect
#print axioms residue_zero
#print axioms residue_one
#print axioms residue_two
end EarCharge30
