import Std
namespace Agent8CurveSignVariation

-- Deleting an alternating-labelled node loses at most two cyclic
-- sign changes; roots at zero-jet nodes already count twice.
theorem cyclicRootBound (m L k d s : Nat)
    (hk : k <= L) (hL : L <= m) (hs : s + 2*(L-k) >= d) :
    2*(m-k)+s >= 2*(m-L)+d := by omega

theorem arcRootBound (m e k s : Nat)
    (hk : k <= e+2) (hm : e+2 <= m)
    (hs : s+2*(e+2-k) >= e+1) :
    2*(m-k)+s >= 2*m-e-3 := by omega

theorem degreeSixArc : 2*(16-8)+7 > 3*6 := by decide
theorem degreeSevenArc : 2*(16-9)+8 > 3*7 := by decide
theorem degreeSevenOval : 2*(16-8)+8 > 3*7 := by decide

#print axioms cyclicRootBound
#print axioms arcRootBound
#print axioms degreeSixArc
#print axioms degreeSevenArc
#print axioms degreeSevenOval
end Agent8CurveSignVariation
