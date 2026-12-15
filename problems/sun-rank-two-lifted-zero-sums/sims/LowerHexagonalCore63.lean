import Std
/-! Arithmetic cases for the lowered hexagonal-core bound. The six-cone
vector identities and the group lifting are proved in the manuscript. -/
namespace LowerHexagonalCore63

theorem first_cover (p h T : Int) (hp : p >= 5) (hmod : p % 3 ≠ 0)
    (hh : 3*h >= p) (hT : 3*T <= 2*p) :
    T <= 2*h ∧ T <= p-1 ∧ 2*T-h <= p-1 := by omega

theorem second_cover (p h A B : Int) (hp : p >= 5)
    (hh : 3*h >= p) (ha : A>=B) (hb : B>=0) (hn : A+B >= p-h)
    (hr : 3*(A+B)<=2*p) (hpos : A+B>=1) :
    0 <= p-A-B ∧ p-A-B <= h ∧ B<=h ∧ p-A<=p-1 := by omega

theorem prefix_budget (p h D T m : Int) (hh : 3*h>=p)
    (hD : D<=p-h) (hT : T<=D+p-h-2) (hm : 2*m<=D+1) :
    T<=2*(p-h)-2 ∧ m<=h := by omega

theorem under_wrap (p h D T m A B : Int) (hp : p>=5) (hh : 3*h>=p)
    (hD : D<=p-h) (hdt : D<=T) (ht : T<=p)
    (hm : 2*m<=D+1) (hm2 : 2*m<=T) (hab : A>=B) (hb : B>=0)
    (hs : A+B=T) :
    0<=p-T ∧ p-T<=p-D ∧
    (B<=h → m+p-T+B<=p) ∧
    (B>h → p-T+B<=2*h ∧ m+p-T+B+(B-h)<=p) := by omega

theorem over_wrap (p h T m A B : Int) (hp : p>=5) (hh : 3*h>=p)
    (h7 : 7*h>=3*p-3) (ht : p<T) (hT : T<=2*(p-h)-2)
    (hm : 2*m<=p-h+1) (hab : A>=B) (hb : B>=0) (hs : A+B=T) :
    T-p<=h ∧ B<=2*h ∧
    (B<=h → m+h<=p) ∧ (B>h → m+2*B-h<=p) := by omega

#print axioms first_cover
#print axioms second_cover
#print axioms prefix_budget
#print axioms under_wrap
#print axioms over_wrap
end LowerHexagonalCore63
