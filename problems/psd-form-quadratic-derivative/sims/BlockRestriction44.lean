import Std

namespace BlockRestriction44

-- The binary quartic lower bound is a sum of a square and a
-- quadratic whose discriminant is strictly negative.
theorem pairBinaryDiscriminant :
    (0 : Int) < 20 * 12942028 - 126940704 ∧
    (0 : Int) < 2273334300 - 100 * 12942028 ∧
    (0 : Int) < 4 * (20 * 12942028 - 126940704) *
      (2273334300 - 100 * 12942028) - 698586624 ^ 2 := by decide

theorem pairSmallZ :
    (0 : Int) < 9 * 1827171720 - 16 * 126940704 - 12 * 698586624 ∧
    6 * 446162580 ≤ 4 * 698586624 := by decide

-- For 1 <= r <= 4, every coefficient of the pair-energy remainder
-- is positive, after clearing denominators by 2*r^2.
def pairRemainder (r : Int) : Prop :=
    0 < 2 * r * 50754770 - 50170230 ∧
    0 < 2 * r^2 * 50754770 - 2*r*50170230 + 2*134640935 + r*24786810 ∧
    0 < 556834558 - r*21156784

theorem pairRemainder1 : pairRemainder 1 := by unfold pairRemainder; decide

theorem pairRemainder2 : pairRemainder 2 := by unfold pairRemainder; decide

theorem pairRemainder3 : pairRemainder 3 := by unfold pairRemainder; decide

theorem pairRemainder4 : pairRemainder 4 := by unfold pairRemainder; decide

-- For Q = A z^4+B z^2 t+C z p3+D t^2+E p4,
-- p3^2 <= t*p4/3 yields B' = B-C^2/(12E).
-- All the displayed cases satisfy A,D,E>0 and (B')^2<4AD.
def tripleCheck (A B C D E : Int) : Prop :=
    0 < A ∧ 0 < D ∧ 0 < E ∧ (12*E*B-C^2)^2 < 4*A*D*(12*E)^2

theorem triple1 : tripleCheck 13605906 (-7573386) (-102392638) 9754947 69962397 := by unfold tripleCheck; decide

theorem triple2 : tripleCheck 55875408 (-29181264) (-456227830) 54739320 285742806 := by unfold tripleCheck; decide

theorem triple3 : tripleCheck 28663596 (-14034492) (-251442554) 35229426 145818012 := by unfold tripleCheck; decide

#print axioms pairBinaryDiscriminant
#print axioms pairSmallZ
#print axioms pairRemainder1
#print axioms pairRemainder2
#print axioms pairRemainder3
#print axioms pairRemainder4
#print axioms triple1
#print axioms triple2
#print axioms triple3
end BlockRestriction44
