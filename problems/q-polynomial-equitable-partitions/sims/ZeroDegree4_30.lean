import Std

-- At the mixed primitive corner, grade 3 has multiplicity 1.
-- The class {1,3} is invariant vertically, and grade 3 horizontally.
-- Both lower first-witness labels are 1,2 (so grade 3 is absent).
theorem mixed_three_rectangle (a3 b1 b3 u1 u3 : Nat)
    (ha3 : a3 = 0) (hb1 : b1 = 0) (hu1 : u1 = 0) (hu3 : u3 = 1)
    (horiz : a3 = b3) (vert : b1 + b3 = u1 + u3) : False := by omega

-- At a scalar grade-3 primitive corner, grades 1 and 4 are absent.
-- The class {1,4} and the singleton {4} transport to the first corner.
theorem scalar_three_rectangle (a1 a4 c1 c4 u4 : Nat)
    (ha : 1 ≤ a1) (hc1 : c1 = 0) (hu4 : u4 = 0)
    (horiz : c4 = u4) (vert : a1 + a4 = c1 + c4) : False := by omega

#print axioms mixed_three_rectangle
#print axioms scalar_three_rectangle
