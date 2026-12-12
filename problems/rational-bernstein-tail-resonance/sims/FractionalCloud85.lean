import Std

namespace FractionalCloud85

-- h is a real (here rational test-field) Riesz order, not restricted
-- to integers. Multipoles strictly below h are locally integrable.
theorem lowRiesz (alpha h d : Rat) (l j k : Nat)
    (hd : alpha + h = d) (hl : (l : Rat) < h)
    (he : j + 2*k = l) :
    alpha + (l : Rat) < d ∧ 0 < h - 2*(k : Rat) := by
  have hk : 2*k ≤ l := by omega
  have hkr : ((2*k : Nat) : Rat) ≤ (l : Rat) := by exact_mod_cast hk
  grind

-- For nonintegral h, remove through floor h, leaving a genuinely
-- integrable exterior remainder of degree -d-epsilon.
theorem fractionalRemainder (alpha h d : Rat) (k : Nat)
    (hd : alpha+h=d) (hl : (k : Rat)<h) (hr : h<(k : Rat)+1) :
    0 < (k : Rat)+1-h ∧ (k : Rat)+1-h < 1 ∧
    alpha+(k : Rat)+1 = d+((k : Rat)+1-h) := by grind

-- Exact homogeneous exponent of every truncated low multipole's L1
-- mass on radius R, measured by the local Lp norm.
theorem localSourceMass (alpha beta d : Rat) (l : Nat) :
    (alpha+(l : Rat)-beta)+(d-alpha-(l : Rat)) = d-beta := by grind

theorem oddCriticalParity (h j k : Nat) (he : j+2*k=h)
    (ho : h % 2 = 1) : j % 2 = 1 ∧ 0 < h-2*k := by omega

-- With a=r_j/R_j, the source-test error has the small power
-- a^(beta-d), regardless of whether the source order is integral.
theorem testErrorExponent (d beta h : Rat) :
    (-d-h)+(h-d)+d+beta = beta-d := by grind

theorem sourceProfileAmplitude (alpha beta d h : Rat) (hd : alpha+h=d) :
    -beta+alpha-d = -beta-h := by grind

-- q is represented by reciprocal qInv; h=d-alpha, gamma=beta-alpha.
-- q>tau means d/q<beta+s. These are precisely the coarse residual
-- and strong-count exponent margins in the signed compact-source lemma.
theorem coarseResidual (alpha beta d s z gamma qInv : Rat)
    (hg : gamma=beta-alpha) (hz : gamma+d*(1-qInv)<z)
    (hq : d*qInv<beta+s) : 0 < alpha+z-d+s := by grind

theorem strongCoarse (z gamma d qInv : Rat)
    (hz : gamma+d*(1-qInv)<z) : 0 < z-gamma-d*(1-qInv) := by grind

theorem strongFine (d gamma qInv : Rat)
    (hq : d*qInv<d+gamma) : 0 < d+gamma-d*qInv := by grind

theorem admissibleWindow (alpha beta d h gamma qInv : Rat)
    (hd : alpha+h=d) (hg : gamma=beta-alpha)
    (hq : beta<d*qInv) (hh : 0<h) :
    gamma+d*(1-qInv)<h ∧ 0<h := by grind

theorem criticalHolder (s tau d pInv : Rat)
    (h : tau*(s+d*pInv)=d) : s*tau+d*tau*pInv=d := by grind

#print axioms lowRiesz
#print axioms fractionalRemainder
#print axioms localSourceMass
#print axioms oddCriticalParity
#print axioms testErrorExponent
#print axioms sourceProfileAmplitude
#print axioms coarseResidual
#print axioms strongCoarse
#print axioms strongFine
#print axioms admissibleWindow
#print axioms criticalHolder
end FractionalCloud85
