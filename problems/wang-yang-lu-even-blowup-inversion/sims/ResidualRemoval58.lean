import Std
namespace ResidualRemoval58

theorem saving_non_decrease (rho rho0 e e0 g q : Nat)
    (hr : rho=e+q) (he : e=e0+g) (h : rho<=rho0+g) :
    e0+q<=rho0 := by omega

theorem sharp_small_excess (rho0 e0 q : Nat)
    (hl : e0+q<=rho0) (hh : 3*rho0<=4*e0) (he : e0<3*(q+1)) :
    rho0=e0+q := by omega

theorem residual_core_removal (rho rho0 g q : Nat)
    (hr : rho=g+4*q) (hl : rho<=rho0+g) (hh : rho0<=4*q) :
    rho0=4*q := by omega

theorem order16_zero_residual (e0 q rho0 : Nat)
    (hq : q=2) (hl : e0+q<=rho0) (hh : 3*rho0<=4*e0)
    (he : e0<=6) : e0=6 /\ rho0=8 := by omega

#print axioms saving_non_decrease
#print axioms sharp_small_excess
#print axioms residual_core_removal
#print axioms order16_zero_residual
end ResidualRemoval58
