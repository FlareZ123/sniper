import Std

namespace PrincipalZero49

-- All numbers are integral counts. The graph-to-count inequalities are
-- proved in the accompanying manuscript, not assumed as graph axioms here.
theorem many_links_excluded (f s q rho : Int)
    (hf : 4 ≤ f) (hs : 3*f ≤ 2*s)
    (hq : 2*s - 5 ≤ q) (hr : 0 ≤ rho)
    (hbad : q + 1 ≤ f + 3 - rho) : False := by omega

theorem triple_mixed_excluded (f s q rho : Int)
    (h : (f = 4 ∧ s = 5) ∨ (f = 5 ∧ s = 8) ∨ (f = 6 ∧ s = 12))
    (hq : 2*s - 5 ≤ q) (hr : s - 2 ≤ rho)
    (hbad : q + 1 ≤ f + 3 - rho) : False := by
  rcases h with h | h | h <;> omega

theorem two_five_excluded (q rho : Int)
    (hq : 8 ≤ q) (hr : 0 ≤ rho)
    (hbad : q + 1 ≤ 4 + 3 - rho) : False := by omega

theorem small_link_budget (f rho q : Int)
    (h : (f = 0 ∧ 0 ≤ rho) ∨ (f = 1 ∧ 0 ≤ rho) ∨
      (f = 2 ∧ 0 ≤ rho) ∨ (f = 3 ∧ 1 ≤ rho))
    (hbad : q + 1 ≤ f + 3 - rho) : q ≤ 4 := by
  rcases h with h | h | h | h <;> omega

theorem mark_budget (s l px py q : Int)
    (hs : 2 ≤ s) (hl : 1 ≤ l) (hx : px ≤ 1) (hy : py ≤ l)
    (h : q = 2*(s+l) - px - py) (hq : q ≤ 9) : s ≤ 4 ∧ l ≤ 6 := by omega

theorem ordinary_budget (v m p q : Int)
    (hv : 2 ≤ v) (hm : v-1 ≤ m) (hp : p ≤ v-1)
    (h : q = 2*m-p) (hq : q ≤ 4) : 1 ≤ q ∧ v ≤ 5 := by omega

theorem link_delta (d k : Int) (_h : d = 3 ∨ d = 4 ∨ d = 5) :
    3*(k+d)-4*(k+d-1) - (3*k-4*k) = 4-d := by omega

theorem defect_prune (D p l n3 n4 n5 : Int)
    (hn3 : 0 ≤ n3) (_hn4 : 0 ≤ n4) (hn5 : n5 ≤ 1)
    (h : 2 ≤ D-p-l-1) : 2 ≤ D-p-l+n3-n5 := by omega

#print axioms many_links_excluded
#print axioms triple_mixed_excluded
#print axioms two_five_excluded
#print axioms small_link_budget
#print axioms mark_budget
#print axioms ordinary_budget
#print axioms link_delta
#print axioms defect_prune

end PrincipalZero49
