import Std

namespace PaletteClassTokens36

-- A class dummy spends its capacity on tokens and slack edges to its hub.
theorem dummy_slack (k tok slack : Int) (h : tok+slack=k)
    (ht : 0<=tok) (hs : 0<=slack) : tok<=k ∧ slack=k-tok := by omega

theorem component_parity (K T H b : Int) (h : T+H=K)
    (hp : H%2=(K-b)%2) : T%2=b%2 := by omega

theorem component_merge (K T H k t s : Int)
    (h : T+H=K) (h' : t+s=k) : (T+t)+(H+s)=K+k := by omega

theorem signed_cost (x y t : Int) (hx : 0<=x ∧ x<=t)
    (hy : 0<=y ∧ y<=t) :
    -t<=y-x ∧ y-x<=t ∧ -(x+y)<=y-x ∧ y-x<=x+y ∧
    (y-x)%2=(x+y)%2 := by omega

-- Fixed parent incidences h and signed sum s cost at most h units.
theorem parent_degree (d h s D : Int) (hd : d%2=0)
    (hs : -h<=s ∧ s<=h) (hsp : s%2=h%2)
    (hD : -(d/2-h)<=D ∧ D<=d/2-h) :
    -(d-h)<=2*D-s ∧ 2*D-s<=d-h ∧ (2*D-s)%2=(d-h)%2 := by omega

theorem parent_red (d h r D q : Int) (hd : d%2=0)
    (hq : q%2=(d/2+D)%2) :
    (d/2+D-r)%2=(q-r)%2 ∧
    2*(d/2+D-r)-(d-h)=2*D-(2*r-h) := by omega

theorem budget_with_free (lam b k C : Int) (hl : 2<=lam)
    (hk : k<=(lam+1-b)/2) (hc : C<=k) :
    -3<=lam-2-(2*C+b) := by omega

theorem budget_without_free (b k C : Int)
    (hk : k<=(3-b)/2) (hc : C<=k) : -3<= -(2*C+b) := by omega

theorem deficit_round (eta : Int) (he : eta%2=0) (h : -3<=2*eta) : 0<=eta := by omega

-- Singleton root: with P positive loops, exact spin 2D requires j=(P+D)/2.
theorem singleton_root (P D : Int) (hp : 0<=P) (hD : -1<=D ∧ D<=1)
    (hpar : P%2=D%2) :
    0<=(P+D)/2 ∧ (P+D)/2<=P ∧ 4*((P+D)/2)-2*P=2*D := by omega

-- A pinned nonroot singleton has D=0 and P even. It must accommodate
-- either inherited positive bit, without changing its exact zero spin.
theorem singleton_parent_positive (P bit : Int) (hp : 2<=P) (he : P%2=0)
    (hb : 0<=bit ∧ bit<=1) :
    0<=P/2-bit ∧ P/2-bit<=P-1 ∧ 4*(P/2-bit)+4*bit-2*P=0 := by omega

theorem singleton_parent_negative (P : Int) (hp : 0<=P) (he : P%2=0) :
    0<=P/2 ∧ P/2<=P ∧ 4*(P/2)-2*P=0 := by omega

-- For an unbalanced bipartite support, the difference in baseline sums
-- is a lower bound for all total absolute deviation budgets.
theorem shore_cost (a b x y X Y : Int) (h : a+x=b+y)
    (hx : -X<=x ∧ x<=X) (hy : -Y<=y ∧ y<=Y) :
    -(X+Y)<=a-b ∧ a-b<=X+Y := by omega

theorem branching_old_budget_failure (r : Int) (hr : 4<=r) :
    1<2*r-2 ∧ 1<r-1 := by omega

#print axioms dummy_slack
#print axioms component_parity
#print axioms component_merge
#print axioms signed_cost
#print axioms parent_degree
#print axioms parent_red
#print axioms budget_with_free
#print axioms budget_without_free
#print axioms deficit_round
#print axioms singleton_root
#print axioms singleton_parent_positive
#print axioms singleton_parent_negative
#print axioms shore_cost
#print axioms branching_old_budget_failure

end PaletteClassTokens36
