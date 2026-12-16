import Std

-- Each coordinate of the four possible ear-pair sign patterns.
theorem join_table (p q : Int) :
    let r := p+q
    (r-p=q) ∧ (r-(r+q)= -q) ∧
    (r-(p+r)= -p) ∧ (r-q=p) ∧
    (r-(p+r)= -p) ∧ (r-(r+q)= -q) ∧
    (r-p=q) ∧ (r-q=p) := by omega

-- Equal signs make the difference transfer vanish and the sum transfer
-- nonzero (up to sign), unlike opposite signs.
theorem straddle_table (a b : Int) (ha : a=0 ∨ a=1) (hb : b=0 ∨ b=1) :
    (a+b-1 = 0 ∧ (a-b)^2=1) ∨ ((a+b-1)^2=1 ∧ a-b=0) := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> decide

theorem perpendicular_witness (px py rx ry : Int)
    (h : px*ry-py*rx ≠ 0) :
    rx*ry+ry*(-rx)=0 ∧ px*ry+py*(-rx) ≠ 0 := by
  constructor <;> grind

theorem rank_one_det (a b : Int) : (a*a)*(b*b)-(a*b)*(a*b)=0 := by grind

theorem square_det (a b c d : Int) :
    (a*a+c*c)*(b*b+d*d)-(a*b+c*d)*(a*b+c*d)=(a*d-b*c)^2 := by grind

#print axioms join_table
#print axioms straddle_table
#print axioms perpendicular_witness
#print axioms rank_one_det
#print axioms square_det
