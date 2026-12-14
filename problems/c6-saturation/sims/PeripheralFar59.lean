import Lean

namespace PeripheralFar59

-- The exact C-degree accounting identity and the two leaf assignments.
theorem far_budget (b c r mBB mBC S lBB lC : Nat)
    (hdeg : mBC+2*mBB+S+2 = 2*b+2*r)
    (hlbb : lBB<=2*mBB)
    (hlc : lC+c<=S+mBC) : c+lBB+lC+2<=2*b+2*r := by omega

theorem active_far_budget (E N R W S B f : Nat)
    (hB : B+2*R+W=E+2*N)
    (hf : f+2*N<=2*B+2*R+S) (hS : S<=W) :
    f+2*R+W<=2*E+2*N := by omega

theorem global_far_budget (E N h R W fAct fFree : Nat)
    (hN : 2*N<=2*E+h) (hh : h<=E)
    (hf : fAct+2*R+W<=2*E+2*N) (h0 : fFree<=5) :
    fAct+fFree+2*R+W<=4*E+h+5 ∧ fAct+fFree<=5*E+5 := by omega

theorem residual_rank (E M rho h R W f : Nat)
    (hf : f+2*R+W<=4*E+h+5) (hh : h<=E)
    (hneg : rho+E+M<=f) :
    rho+M+2*R+W<=3*E+h+5 ∧ rho+M<=4*E+5 := by omega

theorem marked_excess_bound (E M rho : Nat) (hr : 3<=rho)
    (h : rho+M<=4*E+5) : M<=4*E+2 := by omega

theorem active_port_budget (E B N p K : Nat)
    (he : 3<=E) (hb : B<=4*E) (hn : 2*N<=3*E)
    (hp : p<=E+3) (hk : 2*K<=E+B+p+2*N) : K<=5*E := by omega

theorem active_order (E B f K p n : Nat)
    (hb : B<=4*E) (hf : f<=5*E) (hk : K<=5*E)
    (hp : p<=E+3) (hn : n<=B+f+K+p) : n<=15*E+3 := by omega

theorem neutral_quotient_order (E M rho base s L n : Nat)
    (hbase : base<=17*E+6*M+18) (hs : s<=2*E+M)
    (hL : L+1<=rho+s) (hn : n<=base+2*L) :
    n<=21*E+8*M+16+2*rho := by omega

theorem final_order (E M rho n : Nat)
    (hr : rho+M<=4*E+5) (hn : n<=21*E+8*M+16+2*rho) :
    n<=29*E+6*M+26 ∧ n<=29*(E+M)+26 := by omega

end PeripheralFar59

#print axioms PeripheralFar59.far_budget
#print axioms PeripheralFar59.active_far_budget
#print axioms PeripheralFar59.global_far_budget
#print axioms PeripheralFar59.residual_rank
#print axioms PeripheralFar59.marked_excess_bound
#print axioms PeripheralFar59.active_port_budget
#print axioms PeripheralFar59.active_order
#print axioms PeripheralFar59.neutral_quotient_order
#print axioms PeripheralFar59.final_order
