import Std.Tactic

namespace PrincipalOneCensus107

-- All statements concern scalar invariants; graph-to-invariant arguments
-- and exact finite path search are in the companion proof and Python replay.

theorem group_size (v m p q : Int)
    (hc : v - 1 ≤ m) (hp : p ≤ v) (hq : q = 2*m-p)
    (hcap : q ≤ 6) : v ≤ 8 := by omega

theorem size_eight_tree (v m p q : Int)
    (hv : v = 8) (hc : v - 1 ≤ m) (hp : p ≤ v)
    (hq : q = 2*m-p) (hcap : q ≤ 6) : m = 7 ∧ p = 8 ∧ q = 6 := by omega

theorem group_nonnegative (m v p q r : Int)
    (hq : q = 2*m-p) (hr : r = m-v+1) (hq1 : 1 ≤ q)
    (hr0 : 0 ≤ r) : 0 ≤ 3*m-v-p := by omega

theorem represented_cost (m v p q r u j : Int)
    (hq : q = 2*m-p) (hr : r = m-v+1) (hu : 1 ≤ u)
    (hj : 0 ≤ j) (hr0 : 0 ≤ r) : q ≤ 3*m-(v-u)-(p-j) := by omega

theorem free_mark_cost (m v p q u : Int)
    (hv : 2 ≤ v) (hc : v-1 ≤ m) (_hp : 0 ≤ p)
    (hvp : v = p+u) (_hu : 0 ≤ u) (hq : q = 2*m-p) : u ≤ q := by omega

theorem rank_net_cap (Q f rho fA rhoA f0 R : Int)
    (hbad : Q-3 ≤ f-rho) (hf : f ≤ fA+f0)
    (hr : rhoA+R ≤ rho) (hnet : f0-R ≤ 2) : Q ≤ fA-rhoA+5 := by omega

theorem defect_prune (D Dbase L omitted tri three five : Int)
    (hD : D = Dbase-L+omitted+tri+three-five)
    (hO : 0 ≤ omitted) (hT : 0 ≤ tri) (h3 : 0 ≤ three) (h5 : five ≤ 1)
    (bad : D ≤ 1) : Dbase-L ≤ 2 := by omega

theorem terminal_defect (D omitted tri three five : Int)
    (hD : D = 2+omitted+tri+three-five)
    (hO : 0 ≤ omitted) (hT : 0 ≤ tri) (h3 : 0 ≤ three) (h5 : five ≤ 1)
    (bad : D ≤ 1) : omitted=0 ∧ tri=0 ∧ three=0 ∧ five=1 ∧ D=1 := by omega

theorem omitted_q_one (Q Qbase q r v m p : Int)
    (hQ : Q=Qbase+q) (hb : Qbase=5) (h6 : 6 ≤ Q) (hc : Q≤6)
    (hq : q=2*m-p) (hr : r=m-v+1) (_h0 : 0≤r)
    (hD : 3*m-v-p=0) (hv : 2≤v) (hp : p≤v-1) : q=1 ∧ r=0 ∧ v=2 ∧ m=1 ∧ p=1 := by omega

#print axioms group_size
#print axioms size_eight_tree
#print axioms group_nonnegative
#print axioms represented_cost
#print axioms free_mark_cost
#print axioms rank_net_cap
#print axioms defect_prune
#print axioms terminal_defect
#print axioms omitted_q_one

end PrincipalOneCensus107
