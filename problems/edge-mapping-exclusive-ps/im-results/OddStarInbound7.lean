import Std
set_option autoImplicit false

-- Arithmetic consequences; the graph lemmas are in the manuscript.
theorem a7_weighted_zero_indegree (q k h C0 T W : Int)
    (ht : q - 3*h + C0 ≤ T) (hi : 12*T ≤ 10*W)
    (hb : 5*h - C0 + W ≤ q+k) : q+7*h+C0 ≤ 5*k := by omega

theorem a7_improved_budget (q k h C0 A : Int)
    (hq : q ≤ 4*k) (hc : 0 ≤ C0) (hh : q+7*h+C0 ≤ 5*k)
    (ha : A = 2*q+h) : 7*A ≤ 57*k := by omega

theorem a7_high_pay (k A L : Int)
    (hk : 3 ≤ k) (ha : 7*A ≤ 57*k) (hl : L=12*k-4-A) :
    8*k ≤ 3*L := by
  by_cases h3 : k=3 <;> omega

theorem a7_k2_pay (q h L : Int)
    (hq : q ≤ 8) (hh : q+7*h ≤ 10) (hn : 0 ≤ h)
    (hl : L=20-2*q-h) : 4 ≤ L := by omega

theorem a7_inbound_small (D c u r x p : Int)
    (hd : D ≤ 1) (hc : c ≤ D) (hu : 0 ≤ u) (hp : u=2*p)
    (hcu : u ≤ c) (hr : 0 ≤ r) (hx : 0 ≤ x)
    (hrx : r+x ≤ c) : u=0 ∧ r≤1 := by omega

theorem a7_inbound_two_marks (D c u r x p : Int)
    (hd : D=2) (hc : c≤D) (hu : 2≤u)
    (hp : u=2*p) (hcu : u≤c) (hr : 1≤r)
    (hx : 0≤x) (hmark : 2+x≤u)
    (hex : r-1≤c-u) : u=2 ∧ r=1 ∧ x=0 ∧ p=1 := by omega

theorem a7_one_full_group (a b c : Int)
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c)
    (hsep : a≤b+c+1) (hb1 : b≤1) (hc2 : c≤2) :
    a≤4 := by omega

theorem a7_one_full_four (a b c : Int)
    (ha : a=4) (hsep : a≤b+c+1)
    (hb : b≤1) (hc : c≤2) : b=1 ∧ c=2 := by omega

theorem a7_A_target_k1 (A D : Int)
    (ha : 0≤A) (hd : 2≤D) (hpay : 2*A≤D)
    (he : A=0 ∨ 3≤D) : A≤D-2 := by omega

theorem a7_A_target_k2 (A D : Int)
    (hd : 2≤D) (hpay : 2*A≤D) : A≤1+(D-2) := by omega

theorem a7_A_target_high (A D : Int)
    (ha : 0≤A) (hpay : 2*A≤D) : A≤D := by omega

theorem a7_outbound_exception (C G T A R N2 ED EW W Rhi Rlo : Int)
    (hw : W=2*(C+G+T+A+R+N2)+ED+EW)
    (hlo : G+2*(T+A+R)+Rhi≤W)
    (hr : R=Rhi+Rlo) (hm : Rlo≤EW) :
    R≤2*C+G+2*N2+ED+2*EW := by omega

theorem a7_total_deficit (C G T A R N2 H ED EW K : Int)
    (ha : A≤N2+ED)
    (hr : R≤2*C+G+2*N2+ED+2*EW)
    (hk : K=C+G+T+A+R+2*N2+H) :
    K≤3*C+2*G+T+5*N2+H+2*ED+2*EW := by omega

theorem a7_inbound_slack (C G T A R N2 H ED EW I W L Delta K E : Int)
    (hk : K=C+G+T+A+R+2*N2+H)
    (hi : 2*(C+G+T)≤I)
    (hw : W=2*(C+G+T+A+R+N2)+ED+EW)
    (hl : 12*N2+8*H≤3*L)
    (hdelta : Delta=I+W+L) (he : E=Delta-2*K) :
    6*(C+G+T)+6*N2+3*ED+3*EW+2*H≤3*E := by omega

theorem a7_five_twentyfour_slack (C G T N2 H ED EW K E : Int)
    (hc : 0≤C) (hg : 0≤G) (ht : 0≤T) (hh : 0≤H)
    (hd : 0≤ED) (hw : 0≤EW)
    (hk : K≤3*C+2*G+T+5*N2+H+2*ED+2*EW)
    (he : 6*(C+G+T)+6*N2+3*ED+3*EW+2*H≤3*E) :
    2*K≤5*E := by omega

theorem a7_edge_gap (K Delta E DN m n : Int)
    (hk : K=DN-2*m) (hd : Delta=12*K-4*n)
    (he : E=Delta-2*K) (h : 2*K≤5*E) :
    24*m+5*n≤12*DN := by omega


#print axioms a7_weighted_zero_indegree
#print axioms a7_improved_budget
#print axioms a7_high_pay
#print axioms a7_k2_pay
#print axioms a7_inbound_small
#print axioms a7_inbound_two_marks
#print axioms a7_one_full_group
#print axioms a7_one_full_four
#print axioms a7_A_target_k1
#print axioms a7_A_target_k2
#print axioms a7_A_target_high
#print axioms a7_outbound_exception
#print axioms a7_total_deficit
#print axioms a7_inbound_slack
#print axioms a7_five_twentyfour_slack
#print axioms a7_edge_gap
