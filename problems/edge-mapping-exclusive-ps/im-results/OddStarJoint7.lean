import Std.Tactic

namespace OddStarJoint7

theorem odd_new_full (t p r f : Int) (ht : t % 2 = 1)
    (h : t = 2*p + 2*r + f) (hf0 : 0 ≤ f) (hf2 : f ≤ 2) :
    f = 1 := by omega

theorem slots (c u M H F e x : Int)
    (hM : 0 ≤ M) (hH : 0 ≤ H) (hF : H ≤ F)
    (hu : u % 2 = 0) (hmark : 2*M + H + F ≤ u)
    (hc : u ≤ c) (hp : c - 2*M ≤ 3)
    (he : 0 ≤ e) (hx : 0 ≤ x)
    (hbudget : 2*M + H + e + x ≤ c) :
    (u = 2*M ∨ u = 2*M+2) ∧ H+F ≤ 2 ∧ e+x+H ≤ 3 := by omega

theorem spare_source (d e v q : Int)
    (he : 0 ≤ e) (hq : 3 ≤ q) (hcap : v+q ≤ 5-d-e) :
    v ≤ 2-d := by omega

theorem spare_target (d e v q : Int)
    (he : 0 ≤ e) (hq : 2 ≤ q) (hcap : v+q ≤ 4-d-e) :
    v ≤ 2-d := by omega

theorem spare_nonfull (d e v r : Int)
    (he : 0 ≤ e) (hr : 3 ≤ r) (hcap : v+r = 5-d-e) :
    v ≤ 2-d := by omega

theorem complete_balance (a b qA qB zA zB eA eB dA dB : Int)
    (hpath : qA-qB = a-b)
    (hA : qA+zA+b+dA+eA = 5)
    (hB : qB+zB+a+dB+eB = 5) :
    zA+eA+dA = zB+eB+dB := by omega

theorem one_failure_target_full (o a b eB e x : Int)
    (ho : 0 ≤ o ∧ o ≤ 1) (hvis : 1 ≤ b ∧ b ≤ a-o)
    (hspare : a ≤ 2) (hcap : b = 4-eB)
    (he : eB ≤ e) (hx : 1-o ≤ x) (hbudget : e+x ≤ 3) :
    a = 2 ∧ b = 2-o ∧ eB = 2+o ∧ e = eB ∧ x = 1-o := by omega

theorem one_failure_source_full (o a b eA e x : Int)
    (ho : 0 ≤ o ∧ o ≤ 1) (hvis : 1 ≤ b ∧ a ≤ b+1+o)
    (hspare : b ≤ 1) (hcap : a = 5-eA)
    (he : eA ≤ e) (hx : 1-o ≤ x) (hbudget : e+x ≤ 3) :
    o=1 ∧ b=1 ∧ 2 ≤ eA ∧ e-eA+x ≤ 1 := by omega

theorem two_same_failure (o a b eB e x : Int)
    (ho : 0 ≤ o ∧ o ≤ 2) (hvis : 2+o ≤ a ∧ 1 ≤ b ∧ b ≤ a-o-1)
    (hspare : a ≤ 2) (hcap : b = 3-eB)
    (he : eB ≤ e) (hx : 2-o ≤ x) (hbudget : e+x ≤ 3) : False := by omega

theorem two_opposite_failure (oA oB l a b eA e x : Int)
    (hoA : 0 ≤ oA ∧ oA ≤ 1) (hoB : 0 ≤ oB ∧ oB ≤ 1)
    (hl : 1 ≤ l) (ha : a=l+oA) (hb : b=l+oB)
    (hspare : b ≤ 1) (hcap : a = 4-eA)
    (he : eA ≤ e) (hx : 2-oA-oB ≤ x) (hbudget : e+x ≤ 3) :
    oA=1 ∧ oB=0 ∧ l=1 ∧ a=2 ∧ b=1 ∧ eA=2 ∧ e=eA ∧ x=1 := by omega

theorem one_success_partial (a b eB e x : Int)
    (hvis : 2 ≤ b ∧ b ≤ a) (hspare : a ≤ 2)
    (hcap : b = 4-eB) (he : eB ≤ e)
    (hbudget : e+x ≤ 3) :
    a=2 ∧ b=2 ∧ eB=2 ∧ e-eB+x ≤ 1 := by omega

theorem unmarked_path (a b eA e x : Int)
    (hvis : 2 ≤ a ∧ a-1 ≤ b) (hspare : b ≤ 2)
    (hcap : a = 5-eA) (hbudget : e+x ≤ 3) :
    a ≤ 3 ∧ e-eA+x < b := by omega

theorem higher_slack (k A L : Int) (hk : 3 ≤ k)
    (hA : 30*A ≤ 273*k) (hL : L=12*k-4-A) :
    5*k ≤ 3*L := by omega

theorem higher_slack_other (k A L : Int) (hk : 4 ≤ k)
    (hA : 30*A ≤ 273*k) (hL : L=12*k-4-A) :
    2*k ≤ L := by omega

theorem higher_slack_two (A L : Int) (hA : A ≤ 16) (hL : L=20-A) :
    4 ≤ L := by omega

theorem joint_ledger (C G N0 H K I W L Delta n : Int)
    (hC : 0 ≤ C) (hG : 0 ≤ G) (hN : 0 ≤ N0)
    (hK : K=C+G+N0+H) (hI : 2*(C+G) ≤ I)
    (hW : G+2*N0 ≤ W) (hL : 5*H ≤ 3*L)
    (hDelta : Delta=I+W+L) (hD : Delta=12*K-4*n) :
    C+4*G+N0+(3*L-5*H) ≤ 3*Delta-5*K ∧ 12*n ≤ 31*K := by omega

theorem edge_bound (D n m K : Int) (hK : K=D*n-2*m)
    (h : 12*n ≤ 31*K) : 62*m+12*n ≤ 31*(D*n) := by
    omega

#print axioms odd_new_full
#print axioms slots
#print axioms spare_source
#print axioms spare_target
#print axioms spare_nonfull
#print axioms complete_balance
#print axioms one_failure_target_full
#print axioms one_failure_source_full
#print axioms two_same_failure
#print axioms two_opposite_failure
#print axioms one_success_partial
#print axioms unmarked_path
#print axioms higher_slack
#print axioms higher_slack_other
#print axioms higher_slack_two
#print axioms joint_ledger
#print axioms edge_bound

end OddStarJoint7
