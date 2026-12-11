import Std

namespace CycleBudget52

theorem odd_boundary_cycle_rank (M v h kappa beta odd even surplus : Int)
    (hi : M=v+h-kappa+beta) (hs : surplus=M-2*h)
    (hp : odd+even=v) (he : even≤M-v) :
    surplus+2*kappa-2*beta≤odd := by omega

theorem forced_class (C_S C_Q C_inter C_out C_R odd kappa beta : Int)
    (hq : C_Q=C_inter+C_out) (hr : C_R=C_S-C_inter+C_out)
    (hb : C_R+2*kappa-2*beta≤odd) (hk : 0<kappa)
    (hcharge : beta≤C_out) : C_S<C_Q+odd := by omega

theorem cycle_incidence_charge (size count : Nat)
    (hs : 3≤size) (hc : 2*count≤size) : count≤size-2 := by omega

theorem uniform_class (cost old new odd : Nat) (hc : 0<cost)
    (hcount : old≤new) (htie : old=new → 0<odd) :
    cost*old<cost*new+odd := by
  by_cases h : old=new
  · have := htie h
    subst new
    omega
  · have hh : old+1≤new := by omega
    have H := Nat.mul_le_mul_left cost hh
    rw [Nat.mul_add, Nat.mul_one] at H
    omega

theorem witness_root_capacity (M ell c degree : Nat) (hc : c≤ell)
    (h : degree≤M+2*(ell-c)+2*c) : degree≤M+2*ell := by omega

theorem cactus_budget (b d ell c M C W L deg D : Nat)
    (hell : ell≤3*d+1) (hc : c≤ell) (hcap : deg≤M+2*ell)
    (hdelta : D≤c) (hM : M≤3*C) (hW : W≤3*d)
    (hL : C+L≤2*d) (hb : 2*b+2≤deg+D+2*W+2*L) :
    2*b≤21*d+1 := by omega

theorem cactus_pairfree_budget (b d ell c M C L deg D : Nat)
    (hell : ell≤3*d+1) (hc : c≤ell) (hcap : deg≤M+2*ell)
    (hdelta : D≤c) (hM : M≤3*C)
    (hL : C+L≤2*d) (hb : 2*b+2≤deg+D+2*L) :
    2*b≤15*d+1 := by omega

end CycleBudget52
#print axioms CycleBudget52.odd_boundary_cycle_rank
#print axioms CycleBudget52.forced_class
#print axioms CycleBudget52.cycle_incidence_charge
#print axioms CycleBudget52.uniform_class
#print axioms CycleBudget52.witness_root_capacity
#print axioms CycleBudget52.cactus_budget
#print axioms CycleBudget52.cactus_pairfree_budget
