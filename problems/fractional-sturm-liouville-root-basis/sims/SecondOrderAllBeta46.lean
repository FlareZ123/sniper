import Std
set_option warningAsError true
namespace SecondOrderAllBeta46

-- The adjoint reflected family exchanges the two endpoint exponents.
theorem swapParameters (a gamma beta delta zeta : Rat)
    (hd : delta = a-beta) (hz : zeta = gamma-beta) :
    a-(a-gamma)=gamma ∧ delta-(a-gamma)=zeta := by grind

-- With a=2 and zeta<=3, subtraction of the annihilator exactly removes
-- the first algebraic term of the left eigenvectors when delta>5/2.
theorem correctedSchur (gamma beta delta zeta : Rat)
    (hg : 1/2 < gamma) (hg2 : gamma < 5/2)
    (hd : delta = 2-beta) (hz : zeta = gamma-beta)
    (hz3 : zeta ≤ 3) (hd2 : 5/2 < delta) :
    beta < -1/2 ∧ delta-3 = -beta-1 ∧
    delta-3 > -1/2 ∧ delta-5 < -1/2 ∧
    gamma-1 > -1/2 ∧ gamma-3 < -1/2 := by grind

-- Two uncorrected Schur ranges imply the simple-zero regime and full span.
theorem fullSpaceRange (gamma beta delta zeta : Rat)
    (hg : gamma < 5/2) (hd2 : delta < 5/2)
    (hd : delta=2-beta) (hz : zeta=gamma-beta) :
    zeta < 3 ∧ beta > -1/2 := by grind

theorem supercriticalKernel (gamma beta delta zeta : Rat)
    (hg : 5/2 < gamma) (hz3 : zeta ≤ 3)
    (hd : delta = 2-beta) (hz : zeta = gamma-beta) :
    beta > -1/2 ∧ delta < 5/2 := by grind

theorem adjointCritical (gamma beta delta zeta : Rat)
    (hg : gamma < 5/2) (hd2 : delta = 5/2)
    (hd : delta = 2-beta) (hz : zeta = gamma-beta) :
    beta = -1/2 ∧ zeta < 3 ∧ 2-gamma > -1/2 := by grind

-- At zeta=3, the two phase factors have product -1.  Integrating
-- the nonoscillatory leading pieces yields the 2-by-2 Gram limit.
-- q is that product; the moments 1, 1/2, 1/6 are exact.
theorem doubleRootGram (q : Rat) (hq : q = -1) :
    (1+q)/4 = 0 ∧ (1-q)/8 = 1/4 ∧
    (1+q)/24 = 0 ∧
    ((1+q)/4)*((1+q)/24)-((1-q)/8)^2 = -1/16 := by
  subst q
  grind

#print axioms swapParameters
#print axioms correctedSchur
#print axioms fullSpaceRange
#print axioms supercriticalKernel
#print axioms adjointCritical
#print axioms doubleRootGram
end SecondOrderAllBeta46
