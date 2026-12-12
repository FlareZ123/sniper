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


-- Local weighted independent-set and higher-deficit payment arithmetic.
theorem three_h3 (C T : Int) (hC : 0 ≤ C) (hT : 3+C ≤ T)
    (hclique : T ≤ 4) : C+2 < 5 ∧ 0 < T := by omega

theorem four_h4 (C T : Int) (hC : 0 ≤ C) (hT : 4+C ≤ T)
    (hclique : T ≤ 4) : C+2 < 5 ∧ 0 < T := by omega

theorem three_h2_low_cross (C T n2 N : Int)
    (hC : 1 ≤ C ∧ C ≤ 2) (hT : 6+C ≤ T)
    (hbudget : 2*n2 ≤ 6-C) (hN : N=T-n2) : 5 ≤ N := by omega

theorem three_h2_high_cross (C T npos N : Int)
    (hC : 3 ≤ C ∧ C ≤ 4) (hT : 6+C ≤ T)
    (hbudget : npos ≤ 6-C) (hN : N=T-npos) : 5 ≤ N := by omega

theorem four_h3_low_cross (C T n2 N : Int)
    (hC : 1 ≤ C ∧ C ≤ 2) (hT : 7+C ≤ T)
    (hbudget : 2*n2 ≤ 8-C) (hN : N=T-n2) : 5 ≤ N := by omega

theorem four_h3_high_cross (C T npos N : Int)
    (hC : C=3) (hT : 7+C ≤ T)
    (hbudget : npos ≤ 8-C) (hN : N=T-npos) : 5 ≤ N := by omega

theorem small_cross_pair (C a b : Int) (hC : C ≤ 2)
    (ha : a ≤ 1) (hb : b ≤ 1) : C+a+b < 5 := by omega

theorem independent_pair_no_cross (C : Int) (hC : C ≤ 4) :
    C+0+0 < 5 := by omega

theorem alpha_two_size (T E : Int) (hT : 0 ≤ T)
    (hE : E ≤ 2*T) (hMantel : T*(T-2) ≤ 4*E) : T ≤ 10 := by
  by_cases hh : T ≤ 10
  · exact hh
  · have hp : 0 < T := by omega
    have hd : 0 < T-10 := by omega
    have hm := Int.mul_pos hp hd
    have hr : T*(T-2) = T*(T-10)+8*T := by
      rw [Int.mul_sub, Int.mul_sub]
      rw [Int.mul_comm T 2, Int.mul_comm T 10]
      omega
    omega

theorem three_strict_slack (q h L : Int)
    (hcase : (q ≤ 7 ∧ h ≤ q) ∨ (q=12 ∧ h ≤ 1))
    (hL : L=32-(2*q+h)) : 7 ≤ L := by omega

theorem four_strict_slack (q h L : Int)
    (hcase : (q ≤ 11 ∧ h ≤ q) ∨ (q=16 ∧ h ≤ 2))
    (hL : L=44-(2*q+h)) : 10 ≤ L := by omega

theorem higher_ge_five (k A L : Int) (hk : 5 ≤ k)
    (hA : 30*A ≤ 273*k) (hL : L=12*k-4-A) :
    2*k+1 ≤ L := by omega

theorem one_fifth_ledger (C G N0 H K I W L Delta n : Int)
    (hK : K=C+G+N0+H) (hI : 2*(C+G) ≤ I)
    (hW : G+2*N0 ≤ W) (hL : 2*H ≤ L)
    (hDelta : Delta=I+W+L) (hD : Delta=12*K-4*n) :
    G+L-2*H ≤ Delta-2*K ∧ 4*n+G ≤ 10*K := by omega

theorem edge_one_fifth (D n m K G : Int) (hK : K=D*n-2*m)
    (hG : 0 ≤ G) (h : 4*n+G ≤ 10*K) :
    20*m+4*n+G ≤ 10*(D*n) ∧ 10*m+2*n ≤ 5*(D*n) := by omega

#print axioms three_h3
#print axioms four_h4
#print axioms three_h2_low_cross
#print axioms three_h2_high_cross
#print axioms four_h3_low_cross
#print axioms four_h3_high_cross
#print axioms small_cross_pair
#print axioms independent_pair_no_cross
#print axioms alpha_two_size
#print axioms three_strict_slack
#print axioms four_strict_slack
#print axioms higher_ge_five
#print axioms one_fifth_ledger
#print axioms edge_one_fifth

end OddStarJoint7
