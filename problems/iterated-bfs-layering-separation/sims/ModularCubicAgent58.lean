import Std

namespace ModularCubic

-- Degree and singleton-degree potentials, in one induced whole-module step.
theorem singletonPotentialLoss (d ds d' ds' : Nat)
    (h : (d' + 1 <= d /\ ds' + 1 <= ds) \/
         (d' + 2 <= d /\ ds' <= ds)) :
    d' + ds' + 2 <= d + ds := by
  rcases h with h | h <;> omega

theorem singletonHighDegree (j d ds : Nat)
    (hd : d <= j) (h : 2*j <= d+ds+2) : j <= ds+2 := by omega

theorem liftedPotential (a r d ds dr dsr : Nat)
    (h : dr+dsr+2*(a-r) <= d+ds)
    (hr : 2*r <= dr+dsr+2) (ha : r <= a) :
    2*a <= d+ds+2 := by omega

-- p steps charged a singleton predecessor; the other steps lose >=2 neighbors.
theorem lifetimeCharge (a r d p : Nat)
    (h : d+2*(a-r) <= a+p) (hr : r <= a) (hd : 1 <= d) :
    a+1 <= 2*r+p := by omega

-- Exact rational thresholds in the quantitative strict-gap proof.
def eta : Rat := 3/1000000000
def V : Rat := 1000046/1000000
def M : Rat := 500000004/1000000000
def ell : Rat := 5/1000000000
def zeta : Rat := 185/1000000
def gamma : Rat := 2/100
def W : Rat := 931/100000
def g : Rat := 979/1000
def lam : Rat := 6/10
def beta : Rat := 82/100
def alpha : Rat := 1/10
def high : Rat := 9/10
def preRank : Rat := 906/1000

theorem volumeBarrier : V + 1/(2*V*V) - 3/2 > eta := by decide +kernel

theorem lowMassMargin : 4*eta/3 < ell := by decide +kernel

theorem zDeficit : 2-2/(V*V)+3*(M-1/2)+ell < zeta := by decide +kernel

theorem exceptionalCount : V*zeta/gamma+47/1000000 < W := by decide +kernel

theorem goodDegree : g*g < 1-2*gamma := by decide +kernel

theorem overlapDichotomy : 2*g-1-4*gamma/lam > beta := by decide +kernel

theorem overlapTransitive : 2*beta-1 > lam := by decide +kernel

theorem adjacentOverlap : lam*lam/2 < 2*(1/2-gamma)-M := by decide +kernel

theorem outsideCluster : 2*gamma/beta < 1/20 := by decide +kernel

theorem nonBroadExtra : (2*M+ell-(1-2*gamma))/g < 42/1000 := by decide +kernel

theorem trimAndReserve : W/alpha < 1-preRank /\ high < preRank := by decide +kernel

theorem broadCoverage : (high-alpha)*g-(V-preRank*preRank)-W > V/2 := by decide +kernel

theorem crossCluster :
    (high-alpha-1/20)*(high-alpha-1/20)-2*gamma-
      (1-(high-alpha))*(1-(high-alpha))/2 > M := by decide +kernel

theorem gapCoefficient : (3/2+eta)/3 = (500000001/1000000000 : Rat) := by decide +kernel

#print axioms singletonPotentialLoss
#print axioms singletonHighDegree
#print axioms liftedPotential
#print axioms lifetimeCharge
#print axioms volumeBarrier
#print axioms lowMassMargin
#print axioms zDeficit
#print axioms exceptionalCount
#print axioms goodDegree
#print axioms overlapDichotomy
#print axioms overlapTransitive
#print axioms adjacentOverlap
#print axioms outsideCluster
#print axioms nonBroadExtra
#print axioms trimAndReserve
#print axioms broadCoverage
#print axioms crossCluster
#print axioms gapCoefficient

end ModularCubic
