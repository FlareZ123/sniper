import Std
namespace PrincipalFixed49

-- Scalar consequences of the graph inequalities in the manuscript.
theorem far_count (b c2 cH l dB dC lam lamB : Int)
    (hc2 : c2 ≤ 2*(b-l)+dB-lamB) (hcH : cH ≤ dC)
    (hl : lam ≤ l+lamB) : c2+cH+l ≤ 2*b+dB+dC-lam := by omega

theorem connector_net (e b r s f : Int)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (hb : b+2*r ≤ e+2+s)
    (hf : f ≤ 2*b+2*r-2) : f-r-max (s-1) 0 ≤ 2*e+s+3 := by
  omega

theorem aggregate_budget (E Q S f rho z : Int)
    (hS : 2*S ≤ Q) (hbad : E+Q-4 ≤ f-rho)
    (hlink : z ≤ 2) (hnet : f-rho ≤ z+3+8*E+S) :
    Q ≤ 18+14*E := by omega

theorem one_budget (Q S f rho z : Int)
    (hS : 2*S ≤ Q) (hbad : Q-3 ≤ f-rho)
    (hlink : z ≤ 2) (hnet : f-rho ≤ z+3+5+S) : Q ≤ 26 := by omega

theorem mark_count (E Q A g l u : Int)
    (hg : g ≤ 3*Q+2*E) (hl : l ≤ 10*E+1) (hu : u ≤ 3*E)
    (ha : A = g+l+u) : A ≤ 3*Q+15*E+1 := by omega

theorem active_size (E Q S n : Int)
    (hS : 2*S ≤ Q) (hq : 0 ≤ Q)
    (hn : n ≤ 11*E+3*S+2) : n ≤ 11*E+2*Q+2 := by omega

theorem rank_bound (E Q f rho : Int)
    (hf : f ≤ 6*E+3*Q+2) (hbad : E+Q-4 ≤ f-rho) :
    rho ≤ 5*E+2*Q+6 := by omega

theorem seed_core_bound (E Q A active farlinks triangles neutral rho core : Int)
    (ha : A ≤ 3*Q+15*E+1) (hn : active ≤ 11*E+2*Q+2)
    (hf : farlinks ≤ 6*Q) (ht : triangles ≤ 2*A)
    (hneutral : neutral ≤ 2*(rho+A-1)) (hr : rho ≤ 5*E+2*Q+6)
    (hcore : core = A+active+farlinks+triangles+neutral) :
    core ≤ 27*Q+96*E+17 := by omega

theorem seed_order_bound (E Q core n : Int)
    (hq : Q ≤ 18+14*E) (hc : core ≤ 27*Q+96*E+17)
    (hn : n ≤ 2*core+8) : n ≤ 1014+948*E := by omega

theorem one_core_bound (Q A active farlinks triangles neutral rho core : Int)
    (ha : A ≤ 3*Q+9) (hn : active ≤ 9+2*Q)
    (hf : farlinks ≤ 6*Q) (ht : triangles ≤ 2*A)
    (hneutral : neutral ≤ 2*(rho+A-1)) (hr : rho ≤ 2*Q+9)
    (hcore : core = A+active+farlinks+triangles+neutral) :
    core ≤ 27*Q+70 := by omega

theorem one_seed_order (Q core n : Int)
    (hq : Q ≤ 26) (hc : core ≤ 27*Q+70) (hn : n ≤ 2*core+8) :
    n ≤ 1552 := by omega

#print axioms far_count
#print axioms connector_net
#print axioms aggregate_budget
#print axioms one_budget
#print axioms mark_count
#print axioms active_size
#print axioms rank_bound
#print axioms seed_core_bound
#print axioms seed_order_bound
#print axioms one_core_bound
#print axioms one_seed_order
end PrincipalFixed49
