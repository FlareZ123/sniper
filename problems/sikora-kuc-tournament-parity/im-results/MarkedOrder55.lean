import Std

namespace MarkedOrder55

-- Equal degree parities on a four-vertex graph force the rectangle parity.
theorem row_pair_rectangle (ab ac ad bc bd : Nat)
    (h : (ab+ac+ad)%2 = (ab+bc+bd)%2) :
    (ac+ad+bc+bd)%2 = 0 := by omega

-- The rectangle relation is exactly agreement of triangle parities across
-- a shared edge (so triangle connectivity yields one switching constant).
theorem rectangle_triangle (ab ac ad bc bd : Nat)
    (h : (ac+ad+bc+bd)%2 = 0) :
    (ab+ac+bc)%2 = (ab+ad+bd)%2 := by omega

-- Recovering the switching representation from a reference triangle.
theorem switching_reference (vx vy xy c : Nat)
    (hxy : xy < 2) (hc : c < 2)
    (htri : (vx+vy+xy)%2 = c) :
    xy = ((vx+c)%2 + (vy+c)%2 + c)%2 := by omega

-- Every triangle in a switching-constant graph has parity c.
theorem switching_triangle (u v w c : Nat) :
    (((u+v+c)%2)+((u+w+c)%2)+((v+w+c)%2))%2 = c%2 := by omega

-- Every four-vertex switching-constant graph has uniform degree parity.
theorem switching_four_degrees (u v w z c : Nat) :
    (((u+v+c)%2)+((u+w+c)%2)+((u+z+c)%2))%2 =
    (((v+u+c)%2)+((v+w+c)%2)+((v+z+c)%2))%2 := by omega

-- Duplicated profile bits cancel, even if they are incoming bits at the
-- opposite ends of cross-group tournament arcs.
theorem duplicate_profiles_cancel (old a b : Nat) :
    (old+a+a+b+b)%2 = old%2 := by omega

theorem duplicate_complement_profiles_cancel (old a b : Nat)
    (ha : a < 2) (hb : b < 2) :
    (old+(1-a)+(1-a)+(1-b)+(1-b))%2 = old%2 := by omega

-- Four equal external-profile vertices form a feasible new word iff their
-- internal graph has two odd degrees; a common shift cannot change this.
theorem common_shift_balanced_four (a b c d t : Nat)
    (ha : a < 2) (hb : b < 2) (hc : c < 2) (hd : d < 2) :
    ((a+t)%2 + (b+t)%2 + (c+t)%2 + (d+t)%2 = 2) ↔
    a+b+c+d=2 := by
  have ht : t%2=0 ∨ t%2=1 := by omega
  rcases ht with ht|ht <;> omega

-- A monochromatic cross-pair rectangle leaves two new opposite pair bits.
theorem opposite_pair_extension (ba ca bb cb cross : Nat)
    (h : (ba+ca)%2 ≠ (bb+cb)%2) :
    2*((ba+ca+cross+cross)%2) + 2*((bb+cb+cross+cross)%2)=2 := by omega

theorem balanced_stride_four (n : Nat) : (n+4)/2 = n/2+2 := by omega

-- The bad-old-vertex argument: a large cell of the h-neighbors has
-- triangle constant 1+h, so cannot contain a homogeneous h triangle.
theorem bad_cell_triangle_forbidden (bg common h c : Nat)
    (hbg : bg < 2) (hcommon : common < 2) (hh : h < 2)
    (hb : bg ≠ common) (hc : c = (common+bg+h)%2) :
    (h+h+h)%2 ≠ c := by omega

-- Fair replacement with four extra labels: a duplicated target profile
-- contributes even parity, and four/five-vertex tournaments both require
-- even total incoming parity.
theorem fair_replacement_target_even (a b : Nat) : (a+a+b+b)%2=0 := by omega

theorem fair_sizes_even : ((4*3/2)%2 : Nat)=0 ∧ ((5*4/2)%2 : Nat)=0 := by decide

#print axioms row_pair_rectangle
#print axioms rectangle_triangle
#print axioms switching_reference
#print axioms switching_triangle
#print axioms switching_four_degrees
#print axioms duplicate_profiles_cancel
#print axioms duplicate_complement_profiles_cancel
#print axioms common_shift_balanced_four
#print axioms opposite_pair_extension
#print axioms balanced_stride_four
#print axioms bad_cell_triangle_forbidden
#print axioms fair_replacement_target_even
#print axioms fair_sizes_even

end MarkedOrder55
