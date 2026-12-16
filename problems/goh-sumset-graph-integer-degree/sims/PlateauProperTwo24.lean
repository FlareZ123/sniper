import Std

namespace PlateauProperTwo24

-- All occupied A-fibres contribute at least u-1 growth.
theorem supportAtMostFour (u v r : Int)
    (huv:v≤u) (hv:1≤v) (hm:7≤u+v) (hr:5≤r)
    (hg:r*(u-1)≤2*(u+v)-2) : False := by
  have hu : 4≤u := by omega
  have h1 : 0≤(r-5)*(u-1) := Int.mul_nonneg (by omega) (by omega)
  have he : (r-5)*(u-1)=r*(u-1)-5*(u-1) := by
    rw [Int.sub_mul]
  omega

-- Proper support has an exit, costing at least v, in addition
-- to the r(u-1) baseline. Four occupied fibres are impossible.
theorem fourExit (u v : Int) (huv:v≤u) (hv:1≤v) (hm:7≤u+v)
    (h:4*(u-1)+v≤2*(u+v)-2) : False := by omega

-- Two occupied fibres contain the two adjacent B residues, so
-- form one quotient run with t0>=u and t1>=v.
theorem twoExit (u v t0 t1 e1 : Int)
    (hm:7≤u+v) (hN:2*(u+v)+1≤t0+t1)
    (hE:t1+e1≤v+1) (he:0≤e1)
    (h01:t0≤t1+u-v+e1) : False := by omega

-- Three occupied fibres cannot have two or more exits.
theorem threeTwoExits (u v : Int) (huv:v≤u) (hm:7≤u+v)
    (h:3*(u-1)+2*v≤2*(u+v)-2) : False := by omega

-- For a single three-fibre run the full N is at most six.
theorem threeOneExit (u v t1 t2 t3 e2 e3 : Int)
    (hm:7≤u+v) (hN:2*(u+v)+1≤t1+t2+t3)
    (he2:0≤e2) (he3:0≤e3)
    (hE:t3+e2+e3≤2-(u-v))
    (h12:t1≤t2+u-v+e2) (h23:t2≤t3+u-v+e3) : False := by omega

end PlateauProperTwo24

#print axioms PlateauProperTwo24.supportAtMostFour
#print axioms PlateauProperTwo24.fourExit
#print axioms PlateauProperTwo24.twoExit
#print axioms PlateauProperTwo24.threeTwoExits
#print axioms PlateauProperTwo24.threeOneExit
