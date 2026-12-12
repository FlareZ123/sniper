import Std
open Lean.Grind

namespace MedialCubicInverse115

-- The exact zero rectangle defect of a row-plus-column function.
theorem rectangle_identity (a b c d : Rat) :
    (a+c)+(b+d)=(a+d)+(b+c) := by grind

-- Four errors of size at most 1/8 cannot hide an integer defect >=1.
theorem rectangle_obstruction (a b c d x y z w : Rat)
    (h1 : x >= 1) (h2 : y >= 0) (h3 : z <= 0) (h4 : w <= 0)
    (e1 : -(1/8:Rat) <= x-(a+c)) (e2 : x-(a+c) <= 1/8)
    (e3 : -(1/8:Rat) <= y-(b+d)) (e4 : y-(b+d) <= 1/8)
    (e5 : -(1/8:Rat) <= z-(a+d)) (e6 : z-(a+d) <= 1/8)
    (e7 : -(1/8:Rat) <= w-(b+c)) (e8 : w-(b+c) <= 1/8) : False := by
  grind

-- The same argument applies when the high and low values come from real
-- averages; the rational margins here are independent of all field sizes.
theorem averaged_rectangle_obstruction (a b c d x y z w : Rat)
    (h1 : x >= 49/50) (h2 : y >= -(1/100:Rat))
    (h3 : z <= 1/100) (h4 : w <= 1/100)
    (e1 : -(1/8:Rat) <= x-(a+c)) (e2 : x-(a+c) <= 1/8)
    (e3 : -(1/8:Rat) <= y-(b+d)) (e4 : y-(b+d) <= 1/8)
    (e5 : -(1/8:Rat) <= z-(a+d)) (e6 : z-(a+d) <= 1/8)
    (e7 : -(1/8:Rat) <= w-(b+c)) (e8 : w-(b+c) <= 1/8) : False := by
  grind

-- >90% occupied and <=70% good implies >=20% bad.
theorem dense_row_charge (q occupied good bad : Nat)
    (h : occupied=good+bad) (ho : 10*occupied>=9*q)
    (hg : 10*good<=7*q) : q<=5*bad := by omega

theorem dense_averaged_charge (q actual good bad : Nat)
    (h : actual=good+bad) (ha : 10*actual>=8*q)
    (hg : 10*good<=7*q) : q<=10*bad := by omega

theorem minimal_reference_deletions (m n common a d : Nat)
    (hm : m=common+a) (hn : n=common+d) (h : n<=m) : d<=a := by omega

theorem overlap_loss (a b t d e : Nat) (ha : t<=a+d) (hb : t<=b+e) :
    t<=min a b+d+e := by omega

theorem dense_intersection (q a b i : Nat)
    (ha : a<=q) (hb : b<=q) (h : a+b<=q+i)
    (hd : 2*a>q) (he : 2*b>q) : i>0 := by omega

-- A nearly full second-coordinate fibre gives small first-coordinate fibres
-- on its own distinct points.
theorem giant_fibre_charge (n r s : Nat)
    (h : r+s<=n+1) (hr : 10*r>9*n) : 10*s<n+10 := by omega

#print axioms rectangle_identity
#print axioms rectangle_obstruction
#print axioms averaged_rectangle_obstruction
#print axioms dense_row_charge
#print axioms dense_averaged_charge
#print axioms minimal_reference_deletions
#print axioms overlap_loss
#print axioms dense_intersection
#print axioms giant_fibre_charge
end MedialCubicInverse115
