import Std

namespace ThreeSectors7

def pos (a : Int) : Int := max a 0

theorem common_positive (a b : Int) (ha : 0 < a) (hb : 0 < b) :
    pos a ≤ pos (a+b) := by
  unfold pos
  omega

theorem opposite_replacement (a b : Int) (ha : 0 < a) (hb : b < 0) :
    pos (a+b) ≤ pos a := by
  unfold pos
  omega

theorem both_new_strict (a b : Int) (ha : 0 < a) (hb : b < 0)
    (hr : 0 < a+b) : 0 < pos (a+b) ∧ pos (a+b) < pos a := by
  unfold pos
  omega

def det (p q : Int × Int) : Int := p.1*q.2-p.2*q.1

theorem mediant_det (p q : Int × Int) :
    det p (p.1+q.1,p.2+q.2) = det p q ∧
    det (p.1+q.1,p.2+q.2) q = det p q := by
  simp [det]; constructor <;> grind

theorem overlap_relation (A B X Y : Int) (hx : X < A) (hy : Y < B) :
    (A+Y)+(B+X)=(A+B)+(X+Y) ∧ X+Y<A+Y ∧ X+Y<B+X := by omega

#print axioms common_positive
#print axioms opposite_replacement
#print axioms both_new_strict
#print axioms mediant_det
#print axioms overlap_relation
end ThreeSectors7
