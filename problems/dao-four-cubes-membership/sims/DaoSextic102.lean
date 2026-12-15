import Std
namespace DaoSextic102

theorem pair_sum_equality (q e : Nat) (hq : 6 ≤ q) (he : e ≤ 3)
    (h : 4*(3*q-e) ≤ 3*(3*q+e-1)) : q=6 ∧ e=3 := by omega

theorem no_external_double (c : Nat) (hc : 0<c)
    (b1 b2 b3 : Nat) (h1 : 5*c≤b1) (h2 : 5*c≤b2)
    (h3 : 5*c≤b3) : ¬ (b1+b2+b3≤12*c) := by omega

theorem curve_degree (q e g : Nat) (hq : 6≤q) (he : e≤3)
    (hg : g≤2*e) : 4*e < 3*q+e-g := by omega

theorem jacobian_line_count (q e g N tau sigma overlap : Nat)
    (hq : 6≤q) (he : e≤3) (hn : N+g=3*q+e)
    (hdeg : 16*q + 3*N ≤ 6*(N-1)+4*g+tau+sigma+2*overlap)
    (hcost : 3*(g+sigma+2*overlap)≤16*e) : 23≤tau := by omega

theorem concurrency_bound (d : Nat) (hd : d≤4) :
    8*(5-d) > (6-d)*(6-d) := by
  have h : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by omega
  rcases h with h | h | h | h | h <;> subst d <;> decide

theorem special_line_degree (h t s d B : Nat)
    (hh : h≤2) (hs : s+h=7) (ht : t+2*h≤4) (hd : 1≤d)
    (hB : B≤t*d) (hAdj : (s+3)*d≤2*B+2) :
    h=0 ∧ t=4 ∧ d=1 ∧ B=4 := by
  have hh' : h=0 ∨ h=1 ∨ h=2 := by omega
  rcases hh' with hh' | hh' | hh'
  · subst h
    have hs' : s=7 := by omega
    subst s
    have ht' : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
    rcases ht' with ht' | ht' | ht' | ht' | ht' <;> subst t <;> omega
  · subst h
    have hs' : s=6 := by omega
    subst s
    have ht' : t=0 ∨ t=1 ∨ t=2 := by omega
    rcases ht' with ht' | ht' | ht' <;> subst t <;> omega
  · subst h
    have hs' : s=5 := by omega
    have ht' : t=0 := by omega
    subst s
    subst t
    omega

theorem contracted_equal (a b R : Nat) (ha : 1≤a) (hb : 1≤b)
    (hR : a+b≤R+1) : 3*min a b≤3*R := by omega

theorem contracted_cancel (a r R : Nat) (ha : 1≤a) (hr : a<r)
    (hR : a+r≤R+1) : 2*a+r≤3*R := by omega

theorem pure_cube_total (s M : Nat) (hs : 5≤s) (hs' : s≤7)
    (hM : M=0 ∨ (s=7 ∧ M≤49)) : ¬ (9*s≤3*(s-3)+M) := by omega

#print axioms pair_sum_equality
#print axioms no_external_double
#print axioms curve_degree
#print axioms jacobian_line_count
#print axioms concurrency_bound
#print axioms special_line_degree
#print axioms contracted_equal
#print axioms contracted_cancel
#print axioms pure_cube_total
end DaoSextic102
