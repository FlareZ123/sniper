import Std.Tactic

theorem quad13_Q1_counts (t b c d e f : Nat)
    (ha : t+2*d+3*e+6*f=13) (hb : b+2*c+e+f=13)
    (hc : 2*b+e=13) (hd : t+c+2*d=13) :
    b=6 /\ c=3 /\ e=1 /\ f=0 /\ t<=10 := by omega

theorem quad13_Q2_counts (t b c d e f : Nat)
    (ha : 2*t+d+4*e+4*f=13) (hb : t+b+3*c+2*f=13)
    (hc : b+e=13) (hd : b+c+2*d=13)
    (ht : 2<=t) (even : t%2=0) :
    t=2 /\ b=11 /\ c=0 /\ d=1 /\ e=2 /\ f=0 := by omega

theorem quad13_Q3_counts (t b d e f g : Nat)
    (ha : t+d+2*e+2*f+5*g=13) (hb : b+3*f+g=13)
    (hc : t+b+2*e=13) (hd : b+2*d=13) :
    f+g=2 /\ d=f+1 /\ b+2*f=11 /\ t<=6 /\ 12<=b+d+f+g := by omega

theorem quad13_Q3_saturation (t b d e f g : Nat)
    (ha : t+d+2*e+2*f+5*g=13) (hb : b+3*f+g=13)
    (hc : t+b+2*e=13) (hd : b+2*d=13)
    (endpoints : b+d+f+g<=2*t) :
    t=6 /\ b=7 /\ d=3 /\ e=0 /\ f=2 /\ g=0 := by omega

theorem quad13_Q4_counts (t b c d e : Nat)
    (ha : t+2*c+3*d+4*e=13) (hb : b+2*d=13)
    (hc : t+b+2*c=13) (_hd : b+e=13)
    (ht : 2<=t) (even : t%2=0) :
    t=2 /\ b=11 /\ c=0 /\ d=1 /\ e=2 := by omega

theorem cross_endpoints_le_passes (j k : Nat)
    (hj : 1<=j) (hk : k<=2) (par : k%2=j%2) : k<=j := by omega

#print axioms quad13_Q1_counts
#print axioms quad13_Q2_counts
#print axioms quad13_Q3_counts
#print axioms quad13_Q3_saturation
#print axioms quad13_Q4_counts
#print axioms cross_endpoints_le_passes
