import Std

/-! Arithmetic interface for the principal two-far-vertex exclusion.
The graph-theoretic hypotheses (port eligibility, leaf accounting, etc.)
are proved in the accompanying manuscript, not assumed to be formalized here. -/
namespace PrincipalCharge110

/-- The nonnegative residual budget in the cyclic principal equality. -/
theorem principal_equality (rho f d R qJ qM : Int)
    (hrho : 1 ≤ rho) (hf : f = 2) (hd : d < 4)
    (hR : 0 ≤ R) (hj : rho - R ≤ qJ) (hm : 5 ≤ qM)
    (h : d = R + qJ + qM - f - 1) :
    rho = 1 ∧ d = 3 ∧ qM = 5 ∧ qJ = 1-R := by omega

/-- For a zero-cost tree connector, count ineligible ports at leaf B vertices.
The number z of leaves receiving extra attachments is at most the excess e. -/
theorem zero_tree_path (b k p e leaves z : Int)
    (he : e = k-b) (he0 : 0 ≤ e) (hp : p ≤ k)
    (hq : 2*(k-1)-b-p = 0)
    (hl : 2 ≤ leaves) (hz : z ≤ e)
    (hi : leaves-z ≤ k-p) :
    leaves = 2 ∧ z = e ∧ 0 ≤ e ∧ e ≤ 2 ∧ k-p = 2-e := by omega

/-- Each extra attachment is used at a distinct endpoint; the ineligible
ports exhaust the uncharged budget. -/
theorem zero_tree_charge (b k p e leaves z : Int)
    (he : e = k-b) (hp : p ≤ k) (hq : 2*(k-1)-b-p = 0)
    (hl : leaves = 2) (hz : z = e) : k-p = leaves-z := by omega

theorem zero_singleton (k p : Int) (hk : 2 ≤ k) (hp : p ≤ k)
    (h2 : k = 2 → p = 0) (hq : 2*(k-1)-1-p = 0) :
    k = 3 ∧ p = 3 := by
  by_cases h : k = 2
  · have := h2 h; omega
  · omega

/-- Equality in the cyclic connector budget forces precisely one charged
attachment at every B vertex. -/
theorem cyclic_ports (b k p r q : Int) (hr : 1 ≤ r)
    (hb : b ≤ k) (hp : p ≤ k)
    (hq : q = 2*(k-1)-b+3*r-p) (h : q ≤ 1) :
    r = 1 ∧ q = 1 ∧ k = b ∧ p = k := by omega

/-- Special marked group: at least two cross spokes and one center-side edge;
residuals 2*s-1 and max(l,2) force the two-spoke equality. -/
theorem special_spokes (s l u v w : Int)
    (hs : 2 ≤ s) (hl : 1 ≤ l) (hu : 2*s-1 ≤ u)
    (hv : l ≤ v) (hv2 : 2 ≤ v) (hw : 0 ≤ w)
    (h : u+v+w = 5) : s = 2 ∧ u = 3 ∧ v = 2 ∧ w = 0 ∧ l ≤ 2 := by omega

/-- A new neutral traversal through a new center using two links costs six,
so cannot occur inside a five-edge witness between old vertices. -/
theorem old_path_budget (links hubEdges extra : Nat)
    (h : 3*links + hubEdges + extra = 5) (hl : 1 ≤ links) :
    links = 1 ∧ hubEdges + extra = 2 := by omega

/-- Connectivity/rank accounting of the neutral completion. -/
theorem neutral_rank (m r L U : Int) (h : 1 = r + L-U-m+1) :
    L-U = m-r := by omega

#print axioms principal_equality
#print axioms zero_tree_path
#print axioms zero_tree_charge
#print axioms zero_singleton
#print axioms cyclic_ports
#print axioms special_spokes
#print axioms old_path_budget
#print axioms neutral_rank
end PrincipalCharge110
