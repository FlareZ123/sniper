import Std

/-! Arithmetic reductions used by the nested parity h=1,2 census.
    The residue classification and bounded graph enumeration are not
    formalized here; see the mathematical proof and Python certificate. -/
namespace NestedSmallHAgent43

-- The smaller parity fiber of Z has at least four points.
theorem zSizes (t h m s : Int)
    (ht : 11<=t ∧ t<=12) (hh : 1<=h ∧ h<=2)
    (hs : s<=m) (htot : t=m+s)
    (hcap : 2*m-3<=t-1+h) :
    4<=s ∧ 6<=m ∧ (s=4 → 7<=m) := by
  omega

-- In the four-point exception, the larger Z fiber has already consumed
-- enough odd colors that the smaller fiber has at most one extra color.
theorem fourPointRemaining (t h m e : Int)
    (ht : 11<=t ∧ t<=12) (hh : 1<=h ∧ h<=2)
    (hm : t=m+4) (he : 0<=e)
    (hbudget : e+2*m-3<=t-1+h) : e<=1 := by
  omega

-- The 2+2 residue exception of the four-point Z fiber exhausts the even
-- cap in its two cross residues when h=2.
theorem twoByTwoCap (t k h : Int)
    (ht : 11<=t ∧ t<=12) (hk : k=t-4) (hh : h=2) :
    2*(k+1)=2*t-4-h := by
  omega

-- Every exceptional smaller parity fiber of X or Y has bounded diameter
-- from the overlap of its two extreme translates of the large fiber.
theorem translateBound (t h m s k delta : Int)
    (htot : t=m+s) (hinter : 2*m-(t-1+h)<=m+k-delta) :
    delta<=s-1+k+h := by
  omega

-- Large self palette must overlap the Z cross palette W0.
theorem mustMeetCross (t h m r w : Int)
    (hh : 1<=h) (hm : t<=2*m)
    (hr : 2*m-3<=r) (hw : t-1<=w) :
    2*t-4-h<r+w := by
  omega

-- Triangle vertex bounds; sum coordinates are integers in [a,b].
theorem triangleBounds (x y z a b : Int)
    (hxy : a<=x+y ∧ x+y<=b)
    (hxz : a<=x+z ∧ x+z<=b)
    (hyz : a<=y+z ∧ y+z<=b) :
    2*a-b<=2*x ∧ 2*x<=2*b-a := by
  omega
theorem adjacentTriangleBounds (x y a b : Int)
    (hy : 2*a-b<=2*y ∧ 2*y<=2*b-a)
    (hs : a<=x+y ∧ x+y<=b) :
    3*a-2*b<=2*x ∧ 2*x<=3*b-2*a := by
  omega

#print axioms zSizes
#print axioms fourPointRemaining
#print axioms twoByTwoCap
#print axioms translateBound
#print axioms mustMeetCross
#print axioms triangleBounds
#print axioms adjacentTriangleBounds
end NestedSmallHAgent43
