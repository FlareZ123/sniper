import Std
namespace LooplessKernel101

-- Counting with maximum induced matching, private columns, and zero rows.
-- n: number of nonisolated vertices; ell: size of the induced matching;
-- q: rank of its coupling matrix; p: private columns; z: zero rows;
-- D: signature defect.
theorem weightedSupport (n ell q p z D : Nat)
    (hp : p ≤ q) (hm : n ≤ 6*ell)
    (hc : n + 2*p ≤ 2*ell + 2*z + 8*q)
    (hd : 4*ell + 2*z + 4*q ≤ 4*D) : n ≤ 4*D := by
  omega

-- A non-special balanced singular component: rank t-1; its internal
-- singular spanning tree uses at least 2(t-1) stubs.
theorem balancedLarge (t k h : Nat) (ht : 3 ≤ t)
    (hh : h ≤ t+2) : t+h ≤ 4*(t-1)+4*k := by omega

theorem unbalanced (t k h : Nat) (hh : h ≤ 3*t) :
    t+h ≤ 4*t+4*k := by omega

theorem markedSingleton (h : Nat) (hh : h ≤ 3) : 1+h ≤ 4 := by omega
theorem balancedPairMarked (k h : Nat) (hk : 1 ≤ k) (hh : h ≤ 4) :
    2+h ≤ 4+4*k := by omega
theorem balancedPairExtraInternal (h : Nat) (hh : h ≤ 2) : 2+h ≤ 4 := by omega

-- Fractions are counted in thirds: a one-crossing isolate uses 3 units,
-- a three-crossing isolate 1 unit per crossing.
theorem specialPairDeleted (l h : Nat) (hl : l ≤ 1) (hh : h ≤ 4) :
    3*l + (h-l) ≤ 6 := by omega

-- Retained pairs with two, three, or four incident one-crossing isolates.
-- If l=2 and a three-crossing isolate cancels, two stubs can cost at most
-- two thirds, paid by the zero contracted diagonal.
theorem retainedTwo (q : Nat) (hq : q ≤ 2) :
    3*(2+2)+q ≤ 3*4+12 := by omega
theorem retainedThree : 2+3 ≤ 4+1 := by decide
theorem retainedFour : 2+4 ≤ 4+8 := by decide
theorem retainedDiag (l : Int) (hl : 2 ≤ l) : 2-l ≤ 0 := by omega

-- Summing all vertex charges: the paid capacity covers deleted groups,
-- isolates and eliminated leaves, while remaining nonisolates and isolated
-- nonpositive coordinates are covered by the residual matrix defect.
theorem globalAccounting (b r k D Dsub a c : Nat)
    (hd : r+k+Dsub ≤ D) (hb : b ≤ a+c)
    (ha : a ≤ 4*(r+k)) (hc : c ≤ 4*Dsub) : b ≤ 4*D := by omega

#print axioms weightedSupport
#print axioms balancedLarge
#print axioms unbalanced
#print axioms markedSingleton
#print axioms balancedPairMarked
#print axioms balancedPairExtraInternal
#print axioms specialPairDeleted
#print axioms retainedTwo
#print axioms retainedThree
#print axioms retainedFour
#print axioms retainedDiag
#print axioms globalAccounting
end LooplessKernel101
