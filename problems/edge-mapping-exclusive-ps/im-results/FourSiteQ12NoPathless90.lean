import Std
namespace FourSiteQ12NoPathless90

theorem slack_equality (S Du H Zs Zt : Nat)
    (du : Du<=3) (parity : 7<=S+Du) (zero : Zs+Zt<=9)
    (site : 5+Du<=H+Zt) (sat : 9+2*S+H+8<=24+Zs) :
    S=4 ∧ Du=3 ∧ Zs+Zt=9 ∧ H+Zt=8 := by omega

theorem unit_zero_cap (p z : Nat) (positive : 1<=p) (tight : p+z=2) : z<=1 := by omega
theorem sat_zero_cap (p z odd : Nat) (positive : 1<=p) (bit : odd<=1)
    (tight : p+z=1+2*odd) : z<=2 := by omega
end FourSiteQ12NoPathless90
#print axioms FourSiteQ12NoPathless90.slack_equality
#print axioms FourSiteQ12NoPathless90.unit_zero_cap
#print axioms FourSiteQ12NoPathless90.sat_zero_cap
