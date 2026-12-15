import Std
set_option maxHeartbeats 0
namespace TripleRank110
-- Twice the cycle rank accounting inequality is equivalent to 4e <= 7(v-1).
theorem graph_ceiling (v e b : Int)
    (hv : 1 <= v) (he : 0 <= e) (hb : 1 <= b)
    (slots : 2*e+b=3*v)
    (simple : e <= v*(v-1)/2) : 7*(e-v+1) <= 3*e := by
  by_cases h : 5 <= v
  · omega
  · have cases : v=1 ∨ v=2 ∨ v=3 ∨ v=4 := by omega
    rcases cases with h|h|h|h <;> subst v <;> omega
-- A shared column with d occurrences, n among N rows, g among good U rows.
-- The signed contribution is 4*delta_2 + g - 4*excess.
def delta2 (d : Int) : Int := if d=2 then 1 else 0
def excess (d : Int) : Int := max (d-3) 0
theorem column_bound (d n g : Int) (hd : 2 <= d) (hn : 1 <= n)
    (hg : 0 <= g) (occ : n+g<=d) :
    4*delta2 d+g-4*excess d <= 6-n := by
  unfold delta2 excess
  split <;> omega
-- Component overlap count: if nbad <= 2L+aN, and all N deficits occur in bad rows,
-- the aggregate marked-column contribution is at most 12n-2aN.
theorem marked_budget (n nbad L aN IN Ibad Q E J : Int)
    (hn : nbad <= 2*L+aN) (hi : IN=3*n-aN)
    (hib : Ibad<=3*nbad-aN)
    (sumcols : 4*E+Q-4*J <= 4*IN+Ibad-6*L) :
    4*E+Q-4*J <= 12*n-2*aN := by omega
-- The path graph has e1 components with one edge, e2 with two edges.
theorem path_budget (g e1 e2 Q eH : Int)
    (verts : 2*e1+3*e2<=g) (endpoints : 2*e2<=Q)
    (edges : eH=e1+2*e2) : 4*eH<=2*g+Q := by omega
-- Combine rank-basis incidence counts and the path/column budget.
theorem rank_ceiling (m t n u g bad deficit aN I s e J : Int)
    (hb : bad<=deficit) (haN : 0<=aN) (hdef : 0<=deficit)
    (hU : u=t-n) (hG : g=u-bad)
    (hI : I=3*t-deficit) (hS : s=m-u)
    (hcount : I-u=3*s-e+J) (hdeg : 2*s<=I-u)
    (refined : 2*(e-J)<=g+6*n+2*bad-aN) : 8*m<=15*t := by omega
-- Dimension consequence, written without floors: 15(d-1) <= 7m.
theorem dim_ceiling (d m t : Int) (rank : 8*m<=15*t)
    (kernel : d<=m-t+1) : 15*(d-1)<=7*m := by omega
#print axioms graph_ceiling
#print axioms column_bound
#print axioms marked_budget
#print axioms path_budget
#print axioms rank_ceiling
#print axioms dim_ceiling
end TripleRank110
