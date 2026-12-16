import Lean

/-- The extra lost-incidence charge L is forced by both reflected tail covers. -/
theorem joint_tail_excludes_edge (t r c d m L D : Int)
    (hr : r = 2*t+c) (hc : 2 <= c)
    (hshort : 2*d <= 3*c)
    (hL : r-2*m-2*d+1 <= L)
    (hD : L <= D) (hcover : 2*(r+m)+D <= 6*t) : False := by omega

/-- The one-sign giant's outside starts must be strictly one-sided. -/
theorem outside_positive (t r c d h q x : Int)
    (hr : r=2*t+c) (hq : q=t-c)
    (hc : 2<=c) (hd : 1<=d) (hd' : d<=2*c-2)
    (hh : 2*h<=d) (hstraddle : x<=0) (hmid : 0<=2*x+d)
    (hdeg : 2*r+1-d<=3*t+q+h+1) : False := by omega

/-- Arithmetic requirements for the generalized induction, using t<=c(c-1). -/
theorem core_anchor (t c d h k : Int)
    (hc : 2<=c) (hd : 1<=d) (hd' : d<=2*c-2)
    (hh : 2*h<=d) (hk : k<=c-1) :
    k<4*c-d-h ∧ 3*t+3*c+1-d>3*t+k ∧ 3*c+1>2*k := by omega

theorem minimum_gap_bound (t c d k : Int)
    (hc : 2<=c) (hd : 1<=d) (hd' : d<=t+1) (hk : 0<=k) (hk' : k<=c-1)
    (hbudget : d+k<=t+2) :
    2*(2*t+c)+1-d>3*t+k ∧ 3*c+1>2*k ∧ 2*c>k := by omega

theorem short_anchor (t c d : Int) (hc : 2<=c) (hd : d<=2*c-2) :
    3*t+3*c+1-d>3*t := by omega

#print axioms joint_tail_excludes_edge
#print axioms outside_positive
#print axioms core_anchor
#print axioms minimum_gap_bound
#print axioms short_anchor
