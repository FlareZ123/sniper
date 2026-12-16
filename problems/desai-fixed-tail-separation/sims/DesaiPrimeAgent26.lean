import Std

/- Arithmetic obligations in the prime-denominator companion.
   The polynomial, prime-adic and formal residue arguments are in the manuscript. -/
namespace DesaiPrimeAgent26

-- All numbers are signed integers so that the degree comparisons do not truncate.
theorem window3 (M0 r0 D s b M r p n j : Int)
    (hM0 : 0 ≤ M0) (hr0 : 0 ≤ r0) (hD : D = M0-r0)
    (hs : 0 ≤ s) (hds : 2*s ≤ D) (hb : b ≥ M0) (hbp : b ≥ 2)
    (hM : M = M0+3*b) (hr : 2*r ≤ M)
    (hn : n = D+2*b+2) (hp : M-r+2 < p) (hpn : p ≤ n)
    (hj : 2*j = n-p) :
    p > b+s ∧ 2*p > n ∧ p > 3 ∧ 0 ≤ j ∧ j ≤ b := by omega

theorem window4 (M0 r0 D s b M r p n j : Int)
    (hM0 : 0 ≤ M0) (hr0 : 0 ≤ r0) (hD : D = M0-r0)
    (hs : 0 ≤ s) (hds : 2*s ≤ D) (hb : b ≥ M0) (hbp : b ≥ 2)
    (hM : M = M0+4*b) (hr : 2*r ≤ M)
    (hn : n = D+3*b+2) (hp : M-r+2 < p) (hpn : p ≤ n)
    (hj : 2*j = n-p) :
    p > b+s ∧ 2*p > n ∧ p > 3 ∧ 0 ≤ j ∧ j ≤ b := by omega

-- The rational-function comparison at t=∞ and t=0 would force one
-- more root at z=-1 than there are even tail cycles.
theorem endpointContradiction (D s e m d : Int)
    (hD : D = 2*s+e) (hm : m ≤ e)
    (hinf : d = 3*s-D-2) (hzero : 3*m+1-D = -2*d) : False := by omega

-- The d=3 branch has nonzero constant denominator factors at every
-- coefficient index of the fixed tail.
theorem cubicFactor (D s k : Int) (hD : 2*s ≤ D) (hk : k ≤ s) :
    2*k-D-2 < 0 := by omega

-- At the highest possible odd integration denominator, every cycle
-- length is strictly smaller than that denominator.
theorem topLength (M r l n : Int)
    (hr : r ≥ 1) (hl : l ≥ 2) (hrest : l+2*(r-1) ≤ M)
    (hn : n = M-r+2) : l < n := by omega

#print axioms window3
#print axioms window4
#print axioms endpointContradiction
#print axioms cubicFactor
#print axioms topLength
end DesaiPrimeAgent26
