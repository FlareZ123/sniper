import Lean

namespace PrimeBandPhases67

/-- Count bound for all clusters: at most three repeated clusters,
    at most one rich cluster. The geometric facts are proved analytically. -/
theorem rich_count (m r extra n g : Nat)
    (hr : r≤3) (he : extra≤g) (hn : n≤2*m+r+extra) :
    n≤2*m+3+g := by omega

theorem no_rich (m r n : Nat)
    (hr : r≤3) (hn : n≤2*m+r) : n≤2*m+3 := by omega

/-- No wide segment: each segment has at most one B edge group. -/
theorem no_wide_rich (k m g B : Nat)
    (hg : 1≤g) (hm : m+g≤k+1) (hB : B≤2*m+3+g) :
    B≤2*k+4 := by omega

/-- At least one wide segment, with two shared phase classes.
    Rich class is among these two. t counts additional nonwide groups. -/
theorem wide_inside (k w t m g B : Nat)
    (hw : 1≤w) (hm : m+w+t≤k+2)
    (hg : g≤w+t) (hB : B≤2*m+3+g) :
    B≤2*k+6 := by omega

theorem wide_outside (k w m g B : Nat)
    (hw : 1≤w) (hg : 1≤g) (hm : m+w+g≤k+3)
    (hB : B≤2*m+3+g) : B≤2*k+6 := by omega

theorem wide_no_rich (k w m B : Nat)
    (hw : 1≤w) (hm : m+w≤k+2)
    (hB : B≤2*m+3) : B≤2*k+5 := by omega

/-- At most one multi-A-label segment. If there is none, A≤k;
    all B counts are bounded by 2k+6. -/
theorem single_label_global (k A B n : Nat)
    (hk : k≤6) (hA : A≤k) (hB : B≤2*k+6)
    (hn : n≤A+B+2*k) : n≤36 := by omega

/-- When a multi-label A segment exists, all s A-bearing segments
    have B phase classes in one common grid, at most two classes.
    Rich class is one of those classes. -/
theorem multi_inside (k s u t m g A B n : Nat)
    (hk : k≤6) (hs : 1≤s) (hu : k=s+u)
    (hA : A≤s+2) (hm : m+t≤u+2) (hg : g≤s+t)
    (hB : B≤2*m+3+g) (hn : n≤A+B+2*k) :
    n≤4*k+9 ∧ n≤33 := by omega

theorem multi_outside (k s u m g A B n : Nat)
    (hk : k≤6) (hs : 1≤s) (hu : k=s+u)
    (hA : A≤s+2) (hg : 1≤g) (hm : m+g≤u+3)
    (hB : B≤2*m+3+g) (hn : n≤A+B+2*k) :
    n≤4*k+9 ∧ n≤33 := by omega

theorem multi_no_rich (k s u m A B n : Nat)
    (hk : k≤6) (hs : 1≤s) (hu : k=s+u)
    (hA : A≤s+2) (hm : m≤u+2)
    (hB : B≤2*m+3) (hn : n≤A+B+2*k) :
    n≤4*k+8 ∧ n≤32 := by omega

/-- A closed mixed band walk has at most one A pair. Four separated
    B pair clusters cannot exist, so at most one B edge has count four. -/
theorem closed_8 (A x y n : Nat)
    (hA : A≤2) (hx : x≤2) (hy : y≤2)
    (hr : x≤1 ∨ y≤1) (hn : n=A+2*x+2*y) : n≤8 := by omega

#print axioms rich_count
#print axioms no_rich
#print axioms no_wide_rich
#print axioms wide_inside
#print axioms wide_outside
#print axioms wide_no_rich
#print axioms single_label_global
#print axioms multi_inside
#print axioms multi_outside
#print axioms multi_no_rich
#print axioms closed_8
end PrimeBandPhases67
