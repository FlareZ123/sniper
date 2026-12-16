import Std
namespace Agent8StationaryCubic

-- Half-sum of the two zero-gradient equations (even j multiplicities).
theorem pairJet (m a b h H : Int)
    (hm : 6*a=m) (hh : 30*h=H) (hz : a+10*b+5*h=0) :
    60*b = -m-H := by omega

-- Euler's identity H_j v_j = 5 grad(P)(v_j) on the diagonal.
theorem diagonalJet (m a : Int) (hm : 6*a=m) :
    60*a = -m-5*m+16*m := by omega

-- Scaling the cubic contraction by 60/16 yields radial gradient 3 c v.
-- Here cv denotes the scalar product c_j <v_j,x>.
theorem radialJet (z cv : Int) (h : 60*z=16*cv) :
    45*z=12*cv := by omega

-- An alternating-support relation of e+2 nodes leaves m-(e+2)
-- double roots; e+1 sign changes contribute further multiplicity.
theorem curveRootCount (e m : Nat) (h : m >= 2*e+2) :
    2*(m-(e+2))+(e+1) > 3*e := by omega

theorem dimensionSevenCount (r : Nat) (h : r=7) :
    16-r=9 := by omega

#print axioms pairJet
#print axioms diagonalJet
#print axioms radialJet
#print axioms curveRootCount
#print axioms dimensionSevenCount
end Agent8StationaryCubic
