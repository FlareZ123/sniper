import Std
set_option autoImplicit false

theorem a7_single_center_inbound (c D u j : Int)
    (hc : 2≤c) (hb : c≤D) (hd : D=2) (hm : c=max 1 j)
    (hu : u=j) : j=2 ∧ u=2 := by omega

theorem a7_three_high_slot_bound (a b c d : Int)
    (ha : a=1) (hb : b=1) (hc : c=1) (hd : d=1) :
    a+b+c+d<6 := by omega

theorem a7_heavy_recipient_k1 (N D : Int)
    (hN : 0≤N) (hD : 2≤D) (hb : 2*N≤D)
    (he : N=0 ∨ 3≤D) : N≤D-2 := by omega

theorem a7_heavy_recipient_k2 (N D : Int)
    (hD : 2≤D) (hb : 2*N≤D) : N≤1+(D-2) := by omega

theorem a7_heavy_recipient_high (N D : Int)
    (hN : 0≤N) (hb : 2*N≤D) : N≤D := by omega

theorem a7_heavy_center_count (X A Rg Rb N1 N2 ED EW : Int)
    (hn : N1=X+A+Rg+Rb) (hg : A+Rg≤N2+ED) (hb : Rb≤EW) :
    N1≤X+N2+ED+EW := by omega

theorem a7_deficit_count (X N1 N2 H ED EW K : Int)
    (hn : N1≤X+N2+ED+EW) (hk : K=N1+2*N2+H) :
    K≤X+3*N2+H+ED+EW := by omega

theorem a7_new_slack (X N1 N2 H ED EW I W L Delta K E : Int)
    (hk : K=N1+2*N2+H) (hi : 2*X≤I)
    (hw : W=2*(N1+N2)+ED+EW) (hl : 12*N2+8*H≤3*L)
    (hd : Delta=I+W+L) (he : E=Delta-2*K) :
    6*X+6*N2+3*ED+3*EW+2*H≤3*E := by omega

theorem a7_three_fourteen_slack (X N2 H ED EW K E : Int)
    (hx : 0≤X) (hd : 0≤ED) (hw : 0≤EW)
    (hk : K≤X+3*N2+H+ED+EW)
    (he : 6*X+6*N2+3*ED+3*EW+2*H≤3*E) :
    4*X+ED+EW≤3*E-2*K ∧ 2*K≤3*E := by omega

theorem a7_three_fourteen_edges (K Delta E DN m n : Int)
    (hk : K=DN-2*m) (hd : Delta=12*K-4*n)
    (he : E=Delta-2*K) (hb : 2*K≤3*E) :
    14*m+3*n≤7*DN := by omega

#print axioms a7_single_center_inbound
#print axioms a7_three_high_slot_bound
#print axioms a7_heavy_recipient_k1
#print axioms a7_heavy_recipient_k2
#print axioms a7_heavy_recipient_high
#print axioms a7_heavy_center_count
#print axioms a7_deficit_count
#print axioms a7_new_slack
#print axioms a7_three_fourteen_slack
#print axioms a7_three_fourteen_edges
