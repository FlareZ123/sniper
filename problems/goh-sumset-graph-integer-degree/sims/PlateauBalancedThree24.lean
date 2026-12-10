import Std

namespace PlateauBalancedThree24

-- The rank-aligned shift consumes at least u B exits in reverse.
theorem cTerminalBound (u v r c : Int)
    (hr:r≤2*u-v+1) (hc:u+c≤r) : c≤u-v+1 := by omega

-- If the occupied residue classes are not permuted, at most one
-- distinct-coset pair can contribute to the intersection.
theorem oneCosetMatch (n p q inter : Int)
    (hn:5≤n) (hs:p+q=n) (hp:inter≤p) (hq:inter≤q) :
    2<n-inter := by omega

-- At most two a-runs, at least five elements: one run has >=3.
theorem longRun (n p q : Int) (hn:5≤n) (hs:n≤p+q) :
    3≤p ∨ 3≤q := by omega

-- The long run encounters min(length, period) residues modulo b.
-- At most two b-terminals force the period to be at most two.
theorem periodAtMostTwo (len period : Int)
    (hlen:3≤len) (h:min len period≤2) : period≤2 := by omega

-- If b is strictly larger and not a multiple of a, a two-cycle of
-- occupied residues would have reduced b/a ratio k/2, odd k>=3.
theorem swappedCosetsImpossible (k : Int)
    (hk:2<k) (hr:k≤2) : False := by omega

-- Two distinct rank-aligned differences have the same nonzero
-- residue mod 3 and absolute ratio two, hence opposite signs.
theorem oppositeAligned (w z : Int) (horder:z<w)
    (hw:w%3≠0) (hmod:w%3=z%3)
    (hr: w=2*z ∨ w= -2*z ∨ z=2*w ∨ z= -2*w) :
    0<w ∧ z<0 ∧ (w= -2*z ∨ z= -2*w) := by omega

-- In either opposite-sign ratio-two case the gap is three times
-- the smaller positive absolute value.
theorem thirdGap (w z : Int) (hw:0<w) (hz:z<0)
    (hr:w= -2*z ∨ z= -2*w) :
    ∃ t : Int, 0<t ∧ w-z=3*t ∧ (w=t ∨ w=2*t) := by
  rcases hr with h|h
  · exact ⟨-z,by omega,by omega,Or.inr (by omega)⟩
  · exact ⟨w,hw,by omega,Or.inl rfl⟩

-- If two candidate small magnitudes differ, their ratio is two;
-- the doubled larger magnitude then violates the same ratio rule.
theorem uniqueMagnitude (s t : Int) (hs:0<s) (ht:0<t)
    (hr:s=t ∨ s=2*t ∨ t=2*s)
    (hr2:s=2*t ∨ s=4*t ∨ 2*t=2*s)
    (hr3:t=2*s ∨ t=4*s ∨ 2*s=2*t) : s=t := by omega

-- The one-third/two-thirds offsets cannot mix at one nonzero
-- residue modulo three.
theorem sameThird (t x y : Int) (ht:t%3≠0)
    (hx:x=t ∨ x=2*t) (hy:y=t ∨ y=2*t) (hm:x%3=y%3) : x=y := by omega

-- In the equal-fibre case the growth after extracting the common
-- shift is exactly three minimal integer fibre growths.
theorem balancedFactor (u g r : Int) (hg:g=4*u-2) (hr:r=u+1) :
    g-r=3*(u-1) := by omega

theorem allFibreEquality (u g0 g1 g2 : Int)
    (h0:u-1≤g0) (h1:u-1≤g1) (h2:u-1≤g2)
    (hs:g0+g1+g2=3*(u-1)) : g0=u-1 ∧ g1=u-1 ∧ g2=u-1 := by omega

-- Two side runs separated by a gap >=2 cannot both occur when
-- the second-shift terminal count is <=2 and the total size >=8.
theorem twoSides (p q : Int) (hp:1≤p) (hq:1≤q) (hn:8≤p+q) :
    3≤min 2 p+min 2 q := by omega

-- For u=v+1, the sum B+B has exactly these three residue sizes;
-- the plateau leaves only n+1 positions outside it.
theorem oddFibreOutsideBudget (u n s bb : Int)
    (hs:s=n+3*(2*u-1)-2) (hb:bb=(2*u-1)+(2*u-2)+(2*u-3)) :
    s-bb=n+1 := by omega

theorem outsideContradiction (n r unionSize outside : Int)
    (hr:3≤r) (hu:unionSize=n+r) (ho:unionSize-1≤outside)
    (hb:outside≤n+1) : False := by omega

end PlateauBalancedThree24

#print axioms PlateauBalancedThree24.cTerminalBound
#print axioms PlateauBalancedThree24.oneCosetMatch
#print axioms PlateauBalancedThree24.longRun
#print axioms PlateauBalancedThree24.periodAtMostTwo
#print axioms PlateauBalancedThree24.swappedCosetsImpossible
#print axioms PlateauBalancedThree24.oppositeAligned
#print axioms PlateauBalancedThree24.thirdGap
#print axioms PlateauBalancedThree24.uniqueMagnitude
#print axioms PlateauBalancedThree24.sameThird
#print axioms PlateauBalancedThree24.balancedFactor
#print axioms PlateauBalancedThree24.allFibreEquality
#print axioms PlateauBalancedThree24.twoSides
#print axioms PlateauBalancedThree24.oddFibreOutsideBudget
#print axioms PlateauBalancedThree24.outsideContradiction
