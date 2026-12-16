import Std.Tactic
set_option warningAsError true
set_option maxHeartbeats 200000
namespace CapThirteenMixedWeight65

theorem directional_inventory (k b a d G u V n20 n22 c t : Int)
    (rows : k = a+2*(d+G+u+V+n20+n22+c)+3*t)
    (oo : b = a+G+u+V+2*n20+2*n22+2*c) :
    k = 2*b + 2*d-a-2*n20-2*n22-2*c+3*t := by omega

theorem two_triple_balance (d t dx tx k gx cx : Int)
    (hd : 0≤d ∧ d≤2) (ht : t=2)
    (hx : 0≤dx ∧ dx≤d) (hxt : 0≤tx ∧ tx≤t)
    (balance : 2*(2*dx-d)+3*(2*tx-t)=0)
    (rows : k=2*(dx+gx+cx)+3*tx) :
    d%2=0 ∧ dx*2=d ∧ tx=1 ∧ k%2=1 := by omega

theorem mixed_weight (k a d G u V n20 n22 c t delta r v F : Int)
    (hR : a+26*d+24*V+22*n20-2*n22+24*c+27*t+8*(G-2*n22-F)≤4*k+44)
    (rows : 2*k=a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (deficit : r=2*d+a-2*u-4*n22-delta)
    (ht : t=a+v) :
    8*F ≥ 4*k-44+3*a+9*r+10*u+16*V+14*n20+10*n22+8*c+15*v+9*delta := by omega

theorem separated (k a u V n20 n22 c t d delta r v F N : Int)
    (hF : 8*F ≥ 4*k-44+3*a+9*r+10*u+16*V+14*n20+10*n22+8*c+15*v+9*delta)
    (hi : F≤2*r+N-2*a) (hi2 : F≤N+3*t-2*d+3*u+2*n22)
    (deficit : r=2*d+a-2*u-4*n22-delta) (ht : t=a+v) :
    24*N ≥ 12*k-132+15*a+23*u+48*V+42*n20+44*n22+24*c+24*v+34*delta := by omega

theorem degree_weight (P : Nat) (h : 8≤P) : 24*(P-1)≥21*P ∧ 15*P≥14*P := by omega

-- At N<=24 the previous separated bound forces v<=4 and m>=45.
theorem incidence_range (N k a u V n20 n22 delta c v m : Int)
    (hN : N≤24) (hk : k≥47) (ha : 0≤a) (hu : 0≤u) (hV : 0≤V)
    (hn20 : 0≤n20) (hn22 : 0≤n22) (hd : 0≤delta) (hc : 0≤c)
    (_hv : 0≤v) (he : v%2=0) (hm : 2*m=2*k-v)
    (sep : 33*N≥15*k-198+48*v+36*a+43*u+75*V+66*n20+76*n22+50*delta+42*c) :
    v≤4 ∧ m≥45 := by omega

#print axioms directional_inventory
#print axioms two_triple_balance
#print axioms mixed_weight
#print axioms separated
#print axioms degree_weight
#print axioms incidence_range
end CapThirteenMixedWeight65
