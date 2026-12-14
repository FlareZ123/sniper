import Std

namespace ConeLow114
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Reduced rational numerators/denominators are independently reconstructed
-- from the exact profile formulas by cone_cubic_low_nullity114.py.
theorem exactScalarBounds :
    (831 : Int)*4648263975206431918448400088614797478155 < 100000*38639923827691211130201574476830431092 ∧
    (99 : Int)*31490618948305115511933830426989 < 1000*3124081264721149513505983505856 ∧
    (1000 : Int)*758735793033141696004441156157584233006616285577 < 628*1208831410420664852717117108149002916842794430585 := by decide

-- For n>0 and f>=19, the inherited real cut inequality implies
-- 831*n^2+9900*n <= 62800*k by the exact rational bounds above.
-- Here the graph-to-inequality implication is proved in the manuscript.
theorem nullityTwoSize (n n2 k : Nat)
    (hRank : 2*n2 ≤ n) (hCut : k ≤ n2)
    (hParity : n2 % 2 = n % 2)
    (hReal : 831*(n*n)+9900*n ≤ 62800*k) : n ≤ 24 := by
  have h : 1662*(n*n) ≤ 43000*n := by omega
  by_cases hn : 26 ≤ n
  · have hm := Nat.mul_le_mul_right n hn
    omega
  · by_cases he : n = 25
    · subst n
      omega
    · omega

theorem nullityThreeSize (n n2 k : Nat)
    (hRank : 2*n2 ≤ n+1) (hCut : k ≤ n2)
    (hParity : n2 % 2 = n % 2)
    (hReal : 831*(n*n)+9900*n ≤ 62800*k) : n ≤ 25 := by
  have h : 1662*(n*n) ≤ 43000*n+62800 := by omega
  by_cases hn : 28 ≤ n
  · have hm := Nat.mul_le_mul_right n hn
    omega
  · by_cases he : n = 26
    · subst n
      omega
    · by_cases he' : n = 27
      · subst n
        omega
      · omega

-- The stronger f=42 obstruction uses the exact same denominator.
theorem alpha42Bound :
    (18 : Int)*4648263975206431918448400088614797478155 < 1000*87665459455221449042988990352368554736 := by decide

theorem largeFullCountImpossible (n : Nat) (hn : 23≤n)
    (h : 5*(18*n+99) ≤ 3*628) : False := by omega

theorem twoBoundary (n n2 k : Nat)
    (hn : 23≤n) (hn' : n≤24) (hRank : 2*n2≤n)
    (hCut : k≤n2) (hParity : n2%2=n%2) (hCutParity : k%2=n%2)
    (hReal : 831*(n*n)+9900*n≤62800*k) : n=n2+12 ∧ k=n2 := by
  have h : n=23 ∨ n=24 := by omega
  rcases h with h | h <;> subst n <;> omega

theorem threeBoundary (n n2 k : Nat)
    (hn : 24≤n) (hn' : n≤25) (hRank : 2*n2≤n+1)
    (hCut : k≤n2) (hParity : n2%2=n%2) (hCutParity : k%2=n%2)
    (hReal : 831*(n*n)+9900*n≤62800*k) : n=n2+12 ∧ k=n2 := by
  have h : n=24 ∨ n=25 := by omega
  rcases h with h | h <;> subst n <;> omega

theorem quotientKernelOne (cD qdim : Nat)
    (h1 : 1≤qdim) (h2 : qdim≤cD) (h3 : cD+qdim≤3) : qdim=1 := by omega

theorem trivalentVariance (e : Int) (he : 5≤e) :
    808*12*62 - 2555*12*12 - 784*62*e < 0 := by omega

theorem smallCapacity (n nu : Nat)
    (h : (nu=1 ∧ n=1) ∨ (nu=2 ∧ n≤22) ∨ (nu=3 ∧ n≤23) ∨ (4≤nu ∧ n≤92)) : n≤23*nu := by
  omega

theorem smallCapacityLow (n nu : Nat)
    (h : (nu=1 ∧ n=1) ∨ (nu=2 ∧ n≤22) ∨ (nu=3 ∧ n≤23)) : n≤11*nu := by
  omega

theorem noLargeLowNullity (n nu : Nat)
    (hn : n=248) (hnu : nu≤7) (hcap : n≤23*nu) : False := by omega

theorem twoLargeLowNullity (r1 r2 nu : Nat)
    (hr1 : 4≤r1) (hr2 : 4≤r2) (h : r1+r2≤nu) (hnu : nu≤7) : False := by omega

theorem oneLargeLowNullity (nL nS rL rS tr : Nat)
    (hn : nL+nS=248) (hr : rL+rS≤7) (hL : 4≤rL)
    (ht : tr≤105) (htEven : tr%2=0)
    (hRank : nL+2≤2*tr+rL) (hSmall : nS≤12*rS) : False := by omega

theorem oneLargeNullityEightHigh (nL nS rL rS tr : Nat)
    (hn : nL+nS=248) (hr : rL+rS≤8) (hL : 5≤rL)
    (ht : tr≤105) (htEven : tr%2=0)
    (hRank : nL+2≤2*tr+rL) (hSmall : nS≤11*rS) : False := by omega

theorem oneLargeNullityEightLow (nL nS rS : Nat)
    (hn : nL+nS=248) (hLarge : nL≤201) (hr : rS≤4)
    (hSmall : nS≤11*rS) : False := by omega

#print axioms exactScalarBounds
#print axioms nullityTwoSize
#print axioms nullityThreeSize
#print axioms alpha42Bound
#print axioms largeFullCountImpossible
#print axioms twoBoundary
#print axioms threeBoundary
#print axioms quotientKernelOne
#print axioms trivalentVariance
#print axioms smallCapacity
#print axioms smallCapacityLow
#print axioms noLargeLowNullity
#print axioms twoLargeLowNullity
#print axioms oneLargeLowNullity
#print axioms oneLargeNullityEightHigh
#print axioms oneLargeNullityEightLow
end ConeLow114
