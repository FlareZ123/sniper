import Std

namespace PlateauThree24

-- Baseline in the full order-three quotient.
theorem threeFibreLower (u v t0 t1 t2 e0 e1 e2 : Int)
    (hE:e0+e1+e2=2*v-u+1)
    (he0:0≤e0) (he1:0≤e1) (he2:0≤e2)
    (hN:2*(u+v)+1≤t0+t1+t2)
    (h0:t2≤t0+u-v+e0) (h1:t0≤t1+u-v+e1)
    (h2:t1≤t2+u-v+e2) :
    u+v-1≤3*t0 ∧ u+v-1≤3*t1 ∧ u+v-1≤3*t2 := by
  omega

-- The imbalanced range has small enough excess for inverse addition.
theorem imbalanceBudget (u v E : Int)
    (huv:2≤u-v) (hm:7≤u+v) (hv:1≤v)
    (hE:E=2*v-u+1) (hEn:0≤E) :
    E≤u-3 ∧ E≤v-1 ∧ 2≤v ∧ 2*E+3<u+v := by
  omega

-- If the B1-bearing fibre falls outside the conservative inverse
-- range, another pair has equality and B0 is an exact progression.
theorem smallerInverseOrExact (v E e0 e1 e2 : Int)
    (hE:e0+e1+e2=E) (hEv:E≤v-1)
    (he0:0≤e0) (he1:0≤e1) (he2:0≤e2) :
    e1≤v-3 ∨ e0=0 ∨ e2=0 := by
  omega

-- Positive pair counts in a dense hull: there are length-shift
-- possible starts, and at most twice the hole count are destroyed.
theorem densePairBudget (u E ei ej h ell : Int)
    (hE:E≤u-3) (hs:ei+ej≤E) (hh:h≤ej) (hell:ell≤ei+1) :
    0<u+h-ell-2*h := by
  omega

-- Each gap hole immediately after the boundary B-point has its
-- shifted predecessor at distance strictly below the minimum gap.
theorem unhitGap (b ell j : Int) (hj:1≤j) (hj':j<ell) :
    0<b-(b+j-ell) ∧ b-(b+j-ell)<ell := by omega

-- If h holes include ell-1 unhit holes, then interior terminal
-- mass plus the at most ell exterior terminal sites is <= h+1.
theorem mixedTerminals (h ell interior exterior : Int)
    (hi:interior≤h-(ell-1)) (he:exterior≤ell) :
    interior+exterior≤h+1 := by omega

-- The rank gap of a pair of distance ell is at most ell; the
-- outside extrema force a bound on the missing fibre's terminals.
theorem missingTerminals (u t s e r ell rank : Int)
    (hs:s=t+u-1+e) (hr:rank≤ell)
    (hb:t+r+u-1-rank≤s) : r≤e+ell := by omega

-- The sum of both mixed terminal counts and the pure-C bound
-- contradicts the minimum degree throughout u-v>=2.
theorem mixedDegree (u v E e0 e1 e2 ell d : Int)
    (huv:2≤u-v) (hE:E=2*v-u+1) (hs:e0+e1+e2=E)
    (hell:ell≤E+1) (hd:d≤e0+1+e1+1+e2+ell) : d<u+v := by
  omega

-- The cross-fibre rank-alignment bound is useful in the residual.
theorem crossRank (u v i j : Int)
    (hj:0≤j) (hj':j<v) (hi:j≤i) (hi':i≤j+u-v) :
    min i j + min (u-1-i) (v-1-j) = v-1 := by
  omega

theorem crossSafe (u v g r : Int)
    (hu:u≤2*v-2) (hg:g=2*(u+v)-2) (hr:r≤g-3*(v-1)) :
    r<u+v := by omega

-- If C is supported only in the missing B residue, all slack
-- goes into one fibre and n=m+1, so a min-degree m graph is complete.
theorem pureMissingBudget (u v n E e0 e1 e2 : Int)
    (hn:u+v+1≤n) (hE:E=2*v-u+1) (hs:e0+e1+e2=E)
    (he0:0≤e0) (he1:0≤e1) (he2:0≤e2) (h0:n≤2*u-v+e0) :
    n=u+v+1 ∧ e0=E ∧ e1=0 ∧ e2=0 := by omega

-- Endpoint inclusions imply the two restricted C+C and B0+B1
-- intervals overlap. Their residue is checked separately.
theorem pureMissingEndpoints (u v n b c : Int)
    (hm:7≤u+v) (hn:n=u+v+1)
    (hlo0:3*(u-2*v-1)≤c+b) (hhi0:c+b≤0)
    (hlo2:3*(v-2*u-1)≤c-2*b) (hhi2:c-2*b≤0) :
    2*c+3≤b+3*(u+v-2) ∧ b≤2*c+3*(2*n-3) := by
  omega

theorem restrictedIndices (n k : Int) (hn:2≤n)
    (hk:1≤k) (hk':k≤2*n-3) :
    ∃ i j : Int, 0≤i ∧ i<j ∧ j<n ∧ i+j=k := by
  by_cases h : k<n
  · exact ⟨0,k,by omega,by omega,h,by omega⟩
  · exact ⟨k-(n-1),n-1,by omega,by omega,by omega,by omega⟩

theorem threeResidue (b c : Int) (h:(c-2*b)%3=0) : (2*c-b)%3=0 := by
  omega

end PlateauThree24

#print axioms PlateauThree24.threeFibreLower
#print axioms PlateauThree24.imbalanceBudget
#print axioms PlateauThree24.smallerInverseOrExact
#print axioms PlateauThree24.densePairBudget
#print axioms PlateauThree24.unhitGap
#print axioms PlateauThree24.mixedTerminals
#print axioms PlateauThree24.missingTerminals
#print axioms PlateauThree24.mixedDegree
#print axioms PlateauThree24.crossRank
#print axioms PlateauThree24.crossSafe
#print axioms PlateauThree24.pureMissingBudget
#print axioms PlateauThree24.pureMissingEndpoints
#print axioms PlateauThree24.restrictedIndices
#print axioms PlateauThree24.threeResidue
