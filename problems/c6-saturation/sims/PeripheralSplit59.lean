import Lean

namespace PeripheralSplit59

-- The purely arithmetic consequences of the graph-theoretic port and link bounds.
theorem clean_double_budget (t U r e : Nat)
    (hb : e + 2 = t + U + 2*r) (ht : 1 <= t)
    (hr : 1 <= r) (he : e <= 1) :
    t = 1 ∧ U = 0 ∧ r = 1 ∧ e = 1 := by omega

theorem path_budget (t U h L z : Nat)
    (hbudget : t + U = 3) (hh : h = 1) (hl : 2 <= L)
    (ht : z <= t) (hu : L <= U - h + z) (huh : h <= U) :
    L = 2 ∧ t = z ∧ U - h = 2-z := by omega

theorem far_link_cost_large (f M : Nat)
    (hc : f*f <= M + 2*f) (hf : 3 <= f) : f <= M := by
  have h := Nat.mul_le_mul_left f hf
  omega

theorem far_link_bound (f M : Nat)
    (hc : f*f <= M + 2*f) (hM : 1 <= M) : f <= M+1 := by
  by_cases hf : 3 <= f
  · have := far_link_cost_large f M hc hf
    omega
  · omega

theorem far_link_equality (f M : Nat)
    (hc : f*f <= M + 2*f) (hM : 1 <= M) (he : f = M+1) :
    f = 2 ∧ M = 1 := by
  by_cases hf : 3 <= f
  · have := far_link_cost_large f M hc hf
    omega
  · omega

theorem far_link_zero (f M : Nat)
    (hc : f*f <= M + 2*f) (hM : M = 0) : f <= 2 := by
  by_cases hf : 3 <= f
  · have := far_link_cost_large f M hc hf
    omega
  · omega

theorem marked_charge (edgesInside edgesOther charged nonEndpoints : Nat)
    (hp : charged <= nonEndpoints) (he : nonEndpoints <= edgesOther) :
    2*edgesInside + edgesOther <= 2*(edgesInside+edgesOther)-charged := by omega

theorem marked_group_one (v m p : Nat)
    (hconn : v <= m+1) (hp : p <= v) (hv : 2 <= v)
    (h : 2*m = p+1) :
    (m = 1 ∧ p = 1 ∧ v = 2) ∨ (m = 2 ∧ p = 3 ∧ v = 3) := by omega

theorem no_zero_connector_excess (rho M f : Nat)
    (hr : 3 <= rho) (hc : f*f <= M+2*f) : ¬rho+M <= f := by
  intro hneg
  by_cases hm : M = 0
  · have := far_link_zero f M hc hm
    omega
  · have := far_link_bound f M hc (by omega)
    omega

theorem one_connector_excess_equality (rho M fAct fFree : Nat)
    (hr : 3 <= rho) (hM : 1 <= M) (ha : fAct <= 3)
    (hc : fFree*fFree <= M+2*fFree)
    (hneg : rho+1+M <= fAct+fFree) :
    rho = 3 ∧ M = 1 ∧ fAct = 3 ∧ fFree = 2 := by
  have hb := far_link_bound fFree M hc hM
  have he : fFree = M+1 := by omega
  obtain ⟨hf, hm⟩ := far_link_equality fFree M hc hM he
  omega

-- Improved bound for the neutral quotient when there are no inactive marks.
theorem neutral_quotient_order (base s rho L n : Nat)
    (hL : L+1 <= rho+s) (hn : n <= base+2*L) :
    n+2 <= base+2*(rho+s) := by omega

end PeripheralSplit59

#print axioms PeripheralSplit59.clean_double_budget
#print axioms PeripheralSplit59.path_budget
#print axioms PeripheralSplit59.far_link_cost_large
#print axioms PeripheralSplit59.far_link_bound
#print axioms PeripheralSplit59.far_link_equality
#print axioms PeripheralSplit59.far_link_zero
#print axioms PeripheralSplit59.marked_charge
#print axioms PeripheralSplit59.marked_group_one
#print axioms PeripheralSplit59.no_zero_connector_excess
#print axioms PeripheralSplit59.one_connector_excess_equality
#print axioms PeripheralSplit59.neutral_quotient_order
