import Std

namespace Hyperforest52

-- A forest's excess incidence count bounds the number of even-degree
-- vertices, hence its boundary has strictly more vertices than its surplus.
theorem even_vertices_le_excess (ds : List Nat)
    (h : ∀ a ∈ ds, 0 < a) :
    (ds.filter (fun a => a % 2 == 0)).length ≤
      (ds.map (fun a => a-1)).sum := by
  induction ds with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hs : ∀ b ∈ as, 0 < b := by intro b hb; exact h b (by simp [hb])
    have r := ih hs
    by_cases he : a % 2 = 0
    · simp [he]; omega
    · simp [he]; omega

theorem forest_boundary_gap (m v h c even odd surplus : Nat)
    (hinc : m+c=v+h) (he : even+c≤h)
    (hp : odd+even=v) (hs : surplus+2*h=m) :
    surplus+2*c≤odd := by omega

theorem nontransversal_inequality (s r k : Nat) (h : s=r+2*k) (hk : 1≤k) : r≤s-2 := by omega

theorem unique_full_cost (cfull cchosen crem remodd ncomp : Nat)
    (hcost : cfull=cchosen+crem)
    (hgap : crem+2*ncomp≤remodd) (hcomp : 0<ncomp) :
    cfull<cchosen+remodd := by omega

theorem incidence_cost (sizes : List Nat) (h : ∀ s ∈ sizes, 3≤s) :
    sizes.sum ≤ 3*(sizes.map (fun s => s-2)).sum := by
  induction sizes with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hs : ∀ s ∈ as, 3≤s := by intro s hs; exact h s (by simp [hs])
    have r := ih hs
    simp; omega

theorem local_max_neighbor (D a : Nat) (hmax : a≤D) (hnear : D≤a+1)
    (hpar : a%2 ≠ D%2) : a+1=D := by omega

theorem witness_budget (b d ell c M C W L deg D : Nat)
    (hell : ell≤3*d+1) (hcap : deg+c≤M+3*ell)
    (hdelta : D≤c) (hM : M≤3*C) (hW : W≤3*d)
    (hL : C+L≤d) (hb : 2*b+2≤deg+D+2*W+2*L) :
    b≤9*d := by omega

theorem pairfree_budget (b d ell c M C L deg D : Nat)
    (hell : ell≤3*d+1) (hcap : deg+c≤M+3*ell)
    (hdelta : D≤c) (hM : M≤3*C)
    (hL : C+L≤d) (hb : 2*b+2≤deg+D+2*L) :
    b≤6*d := by omega

end Hyperforest52
#print axioms Hyperforest52.even_vertices_le_excess
#print axioms Hyperforest52.forest_boundary_gap
#print axioms Hyperforest52.incidence_cost
#print axioms Hyperforest52.witness_budget
#print axioms Hyperforest52.pairfree_budget
