import Std

namespace MatchingWindow58

-- The two other matching blocks have relative coordinates summing to zero.
-- Four orientations through a fixed pair of tags cannot all be literal
-- unless both other blocks coincide with the fixed block.
theorem fourOrientations (a b c d e f : Int)
    (h1 : a+b+c=0) (h2 : d+e+f=0)
    (h3 : b+f=0) (h4 : e+c=0) (h5 : a+f=0) (h6 : d+c=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by omega

-- Three orientations force one equal-offset block and determine the
-- third-coordinate value of its partner, even if other data are omitted.
theorem sharedThird (a b f : Int) (h1 : b+f=0) (h2 : a+f=0) :
    a=b ∧ f = -a := by omega

theorem equalOffsetPartnerUnique (a f f' : Int)
    (h1 : f = -a) (h2 : f' = -a) : f=f' := by omega

theorem oppositeNeighborhood (r n x y total triple edges : Int)
    (hn : n=2*r+1) (ht : total=2*n-x-y-2)
    (hm : triple≤n-x-y-1) (hc : total≤2*edges+triple) :
    edges≥r := by omega

theorem sameSideNeighborhood (r n x y total edges : Int)
    (hn : n=2*r+1) (hs : x+y≤r)
    (ht : total=2*n-x-y-2) (hc : total≤3*edges) :
    edges≥r := by omega

theorem oppositeRectangle (a a' b b' : Int)
    (h1 : a+b=a'+b') (h2 : a'+b=a+b') : a=a' ∧ b=b' := by omega

-- One missing literal coordinate determines a block label uniquely.
theorem thirdUnique (a b c c' : Int) (h : a+b+c=0) (h' : a+b+c'=0) : c=c' := by omega

#print axioms fourOrientations
#print axioms sharedThird
#print axioms equalOffsetPartnerUnique
#print axioms oppositeNeighborhood
#print axioms sameSideNeighborhood
#print axioms oppositeRectangle
#print axioms thirdUnique

end MatchingWindow58
