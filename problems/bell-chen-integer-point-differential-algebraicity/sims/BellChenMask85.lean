import Std
namespace BellChenMask85

-- Exact reindexing after a periodic mask shift by M*k.
theorem quasiperiod_q_exponent (M k n : Int) :
    n*n+2*M*k*n = (n+M*k)*(n+M*k)-(M*k)*(M*k) := by grind

theorem quasiperiod_z_exponent (M k n : Int) : n=(n+M*k)-M*k := by omega

theorem quasiperiod_mask (M k n : Int) :
    (n+M*k)%M=n%M := by
  rw [Int.add_emod]
  simp

-- If the pullback of a nonzero meromorphic differential has order 0,
-- the integer local order equation forces unramifiedness and regularity.
theorem pullback_regular (e a : Int) (he : 0<e)
    (h : e*a+e-1=0) : e=1 ∧ a=0 := by
  by_cases ha : 0≤a
  · have hh := Int.mul_nonneg (by omega : 0≤e) ha
    have he1 : e=1 := by omega
    subst e
    omega
  · have hn := Int.mul_nonneg (by omega : 0≤e) (by omega : 0≤ -a-1)
    exfalso
    grind

-- Ramanujan's equations imply the logarithmic discriminant derivative.
theorem discriminant_derivative (P Q R dQ dR : Rat)
    (hQ : 3*dQ=P*Q-R) (hR : 2*dR=P*R-Q*Q) :
    3*Q*Q*dQ-2*R*dR = P*(Q*Q*Q-R*R) := by grind

-- The exact derivative identity Q*dj = -R*j, using the product rule.
theorem j_log_derivative (P Q R dQ j dj delta ddelta : Rat)
    (hQ : 3*dQ=P*Q-R)
    (hd : delta=Q*Q*Q-R*R) (hn : delta≠0)
    (hdd : ddelta=P*delta)
    (hj : j*delta=1728*Q*Q*Q)
    (hdj : dj*delta+j*ddelta=1728*3*Q*Q*dQ) :
    Q*dj = -R*j := by
  have hp : (Q*dj+R*j)*delta=0 := by grind
  rcases Rat.mul_eq_zero.mp hp with he|he
  · grind
  · exact False.elim (hn he)

-- Recover E4 from j and the logarithmic derivative ratio r=E6/E4.
theorem E4_recovery (Q R r j : Rat) (hQ : Q≠0)
    (hR : R=r*Q) (hj : j*(Q*Q*Q-R*R)=1728*Q*Q*Q) :
    (j-1728)*Q=j*r*r := by
  have hp : ((j-1728)*Q-j*r*r)*Q*Q=0 := by grind
  rcases Rat.mul_eq_zero.mp hp with h|h
  · rcases Rat.mul_eq_zero.mp h with h'|h'
    · grind
    · exact False.elim (hQ h')
  · exact False.elim (hQ h)

theorem E2_recovery (P Q R r dQ : Rat)
    (hR : R=r*Q) (hd : 3*dQ=P*Q-R) :
    (P-r)*Q=3*dQ := by grind

#print axioms quasiperiod_q_exponent
#print axioms quasiperiod_z_exponent
#print axioms quasiperiod_mask
#print axioms pullback_regular
#print axioms discriminant_derivative
#print axioms j_log_derivative
#print axioms E4_recovery
#print axioms E2_recovery
end BellChenMask85
