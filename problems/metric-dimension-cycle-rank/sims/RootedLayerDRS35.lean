import Std

/-! Independent metric witness audit for rooted DRS. All distances are natural
numbers. Actual graph shortest paths instantiate `MetricLaws`; the graph
connectivity, type quotient, and component enumeration are proved in prose. -/
namespace RootedLayerDRS35

variable {V : Type}

structure MetricLaws (d : V → V → Nat) : Prop where
  zero : ∀ u, d u u = 0
  positive : ∀ u v, u ≠ v → 0 < d u v
  symm : ∀ u v, d u v = d v u
  triangle : ∀ u v w, d u w ≤ d u v + d v w

def Sep (d : V → V → Nat) (r u v m : V) : Prop :=
  d u r + d v m ≠ d v r + d u m

def RootDRS (d : V → V → Nat) (r : V) (M : V → Prop) : Prop :=
  M r ∧ ∀ u v, u ≠ v → ∃ m, M m ∧ Sep d r u v m

theorem sep_swap {d : V → V → Nat} {r u v m : V}
    (h : Sep d r u v m) : Sep d r v u m := by
  exact Ne.symm h

theorem depth_zero {d : V → V → Nat} (h : MetricLaws d) {r u : V}
    (hu : d u r = 0) : u = r := by
  apply Classical.byContradiction; intro hn
  have hp := h.positive u r hn
  omega

theorem marked_deepest {d : V → V → Nat} (h : MetricLaws d) {r u v : V}
    (hne : u ≠ v) (hle : d v r ≤ d u r) : Sep d r u v u := by
  unfold Sep
  have hp := h.positive v u (Ne.symm hne)
  have hz := h.zero u
  omega

/-! Root is a landmark. It suffices to find a landmark no farther from
an unmarked deeper vertex than from a shallower one, and to separate
unmarked equal-depth pairs. This is stronger than ordinary resolving. -/
theorem layer_witness_drs {d : V → V → Nat} (h : MetricLaws d)
    (r : V) (M : V → Prop) (hr : M r)
    (lower : ∀ u v, d v r < d u r → ¬ M u → ∃ m, M m ∧ d u m ≤ d v m)
    (equal : ∀ u v, u ≠ v → d u r = d v r → ¬ M u → ¬ M v →
      ∃ m, M m ∧ d u m ≠ d v m) : RootDRS d r M := by
  classical
  refine ⟨hr, ?_⟩
  have ordered : ∀ u v, u ≠ v → d v r ≤ d u r → ∃ m, M m ∧ Sep d r u v m := by
    intro u v huv hd
    by_cases hmu : M u
    · exact ⟨u, hmu, marked_deepest h huv hd⟩
    by_cases hlt : d v r < d u r
    · obtain ⟨m, hm, hdist⟩ := lower u v hlt hmu
      exact ⟨m, hm, by unfold Sep; omega⟩
    have heq : d u r = d v r := by omega
    by_cases hmv : M v
    · exact ⟨v, hmv, sep_swap (marked_deepest h (Ne.symm huv) (by omega))⟩
    obtain ⟨m, hm, hdist⟩ := equal u v huv heq hmu hmv
    exact ⟨m, hm, by unfold Sep; omega⟩
  intro u v huv
  by_cases hd : d v r ≤ d u r
  · exact ordered u v huv hd
  · obtain ⟨m, hm, hsep⟩ := ordered v u (Ne.symm huv) (by omega)
    exact ⟨m, hm, sep_swap hsep⟩

/-! A sink has at least two distinct branch parents, encoded by their
actual distance one. -/
def TwoParents (d : V → V → Nat) (r : V) : Prop :=
  ∀ s, d s r = 2 → ∃ p q, p ≠ q ∧ d p r = 1 ∧ d q r = 1 ∧
    d s p = 1 ∧ d s q = 1

/-! All branches marked; at most one omitted sink from each parent type.
Different unmarked sink types yield the symmetric-difference witness. -/
theorem ordinary_radius_two {d : V → V → Nat} (h : MetricLaws d)
    (r : V) (M : V → Prop) (hr : M r)
    (radius : ∀ u, d u r ≤ 2)
    (parents : TwoParents d r)
    (branches : ∀ u, d u r = 1 → M u)
    (types : ∀ s t, s ≠ t → d s r = 2 → d t r = 2 → ¬ M s → ¬ M t →
      ∃ p, d p r = 1 ∧ d s p ≠ d t p) : RootDRS d r M := by
  classical
  have sink : ∀ u, ¬ M u → d u r = 2 := by
    intro u hu
    have hb := radius u
    by_cases hz : d u r = 0
    · have he := depth_zero h hz
      exact False.elim (hu (he ▸ hr))
    by_cases h1 : d u r = 1
    · exact False.elim (hu (branches u h1))
    omega
  apply layer_witness_drs h r M hr
  · intro u v hlt hu
    have h2 := sink u hu
    obtain ⟨p,q,hpq,hp,hq,hup,huq⟩ := parents u h2
    by_cases hvp : v = p
    · have hvq : v ≠ q := by intro he; exact hpq (hvp.symm.trans he)
      have hd := h.positive v q hvq
      exact ⟨q, branches q hq, by omega⟩
    · have hd := h.positive v p hvp
      exact ⟨p, branches p hp, by omega⟩
  · intro u v huv _ hu hv
    obtain ⟨p,hp,hd⟩ := types u v huv (sink u hu) (sink v hv) hu hv
    exact ⟨p, branches p hp, hd⟩

/-! Tree of parent types: distinct unmarked representatives and the
unique marked gate sink have at most one common parent. -/
def OneCommonParent (d : V → V → Nat) (r s t : V) : Prop :=
  ∀ p q, d p r = 1 → d q r = 1 → d s p = 1 → d s q = 1 →
    d t p = 1 → d t q = 1 → p = q

theorem exclusive_parent {d : V → V → Nat} {r s t : V}
    (parents : TwoParents d r) (hs : d s r = 2)
    (common : OneCommonParent d r s t) :
    ∃ p, d p r = 1 ∧ d s p = 1 ∧ d t p ≠ 1 := by
  classical
  obtain ⟨p,q,hpq,hp,hq,hsp,hsq⟩ := parents s hs
  by_cases htp : d t p = 1
  · have htq : d t q ≠ 1 := by
      intro htq
      exact hpq (common p q hp hq hsp hsq htp htq)
    exact ⟨q,hq,hsq,htq⟩
  · exact ⟨p,hp,hsp,htp⟩

theorem common_parent_swap {d : V → V → Nat} {r s t : V}
    (h : OneCommonParent d r s t) : OneCommonParent d r t s := by
  intro p q hp hq htp htq hsp hsq
  exact h p q hp hq hsp hsq htp htq

/-! Formal version of the unique sink gate exchange, including the
exceptional F={x,u} branch/sink pair. No assumption of isometry of the
radius-two induced core is made: the metric laws may be those of a
larger graph, so long as its root depths and adjacencies are unchanged. -/
theorem tree_gate_radius_two {d : V → V → Nat} (h : MetricLaws d)
    (r x g : V) (M : V → Prop) (hr : M r) (hg : M g)
    (hx : d x r = 1) (hg2 : d g r = 2) (hgx : d g x = 1)
    (radius : ∀ u, d u r ≤ 2)
    (parents : TwoParents d r)
    (branches : ∀ u, d u r = 1 → u ≠ x → M u)
    (gatecommon : ∀ s, d s r = 2 → ¬ M s → OneCommonParent d r s g)
    (typescommon : ∀ s t, s ≠ t → d s r = 2 → d t r = 2 → ¬ M s → ¬ M t →
       OneCommonParent d r s t) : RootDRS d r M := by
  classical
  have nonzero : ∀ u, ¬ M u → 0 < d u r := by
    intro u hu
    apply Classical.byContradiction; intro hn
    have he := depth_zero h (show d u r = 0 by omega)
    exact hu (he ▸ hr)
  apply layer_witness_drs h r M hr
  · intro u v hlt hu
    have hupos := nonzero u hu
    have hub := radius u
    by_cases hu1 : d u r = 1
    · have hux : u = x := by
        apply Classical.byContradiction; intro hne
        exact hu (branches u hu1 hne)
      have hvr := depth_zero h (show d v r = 0 by omega)
      subst u; subst v
      have hxg := h.symm x g
      have hrg := h.symm r g
      exact ⟨g, hg, by omega⟩
    have hu2 : d u r = 2 := by omega
    obtain ⟨p,q,hpq,hp,hq,hup,huq⟩ := parents u hu2
    by_cases hpex : p ≠ x ∧ p ≠ v
    · exact ⟨p, branches p hp hpex.1, by have := h.positive v p (Ne.symm hpex.2); omega⟩
    by_cases hqex : q ≠ x ∧ q ≠ v
    · exact ⟨q, branches q hq hqex.1, by have := h.positive v q (Ne.symm hqex.2); omega⟩
    have hpchoice : p = x ∨ p = v := by
      by_cases he : p = x
      · exact Or.inl he
      · exact Or.inr (by apply Classical.byContradiction; intro hv; exact hpex ⟨he,hv⟩)
    have hqchoice : q = x ∨ q = v := by
      by_cases he : q = x
      · exact Or.inl he
      · exact Or.inr (by apply Classical.byContradiction; intro hv; exact hqex ⟨he,hv⟩)
    have hxv : x ≠ v := by
      intro he
      have hp' : p = x := hpchoice.elim id (fun e => e.trans he.symm)
      have hq' : q = x := hqchoice.elim id (fun e => e.trans he.symm)
      exact hpq (hp'.trans hq'.symm)
    have huv : d u v = 1 := by
      rcases hpchoice with hp' | hp'
      · rcases hqchoice with hq' | hq'
        · exact False.elim (hpq (hp'.trans hq'.symm))
        · simpa [hq'] using huq
      · simpa [hp'] using hup
    have hux : d u x = 1 := by
      rcases hpchoice with hp' | hp'
      · simpa [hp'] using hup
      · rcases hqchoice with hq' | hq'
        · simpa [hq'] using huq
        · exact False.elim (hpq (hp'.trans hq'.symm))
    have hv1 : d v r = 1 := by
      rcases hpchoice with hp' | hp'
      · rcases hqchoice with hq' | hq'
        · exact False.elim (hpq (hp'.trans hq'.symm))
        · simpa [hq'] using hq
      · simpa [hp'] using hp
    have hvg1 : d g v ≠ 1 := by
      intro he
      exact hxv ((gatecommon u hu2 hu) x v hx hv1 hux huv hgx he)
    have hvgne : v ≠ g := by intro he; simp [he, hg2] at hv1
    have hvgpos := h.positive v g hvgne
    have hvgs := h.symm v g
    have hug := h.triangle u x g
    have hxg := h.symm x g
    exact ⟨g, hg, by omega⟩
  · intro u v huv heq hu hv
    have hupos := nonzero u hu
    have hub := radius u
    by_cases hu1 : d u r = 1
    · have hv1 : d v r = 1 := by omega
      have hux : u = x := by apply Classical.byContradiction; intro hn; exact hu (branches u hu1 hn)
      have hvx : v = x := by apply Classical.byContradiction; intro hn; exact hv (branches v hv1 hn)
      exact False.elim (huv (hux.trans hvx.symm))
    have hu2 : d u r = 2 := by omega
    have hv2 : d v r = 2 := by omega
    have hc := typescommon u v huv hu2 hv2 hu hv
    obtain ⟨p,hp,hup,hvp⟩ := exclusive_parent parents hu2 hc
    obtain ⟨q,hq,hvq,huq⟩ := exclusive_parent parents hv2 (common_parent_swap hc)
    by_cases hpx : p ≠ x
    · exact ⟨p, branches p hp hpx, by omega⟩
    have hqx : q ≠ x := by
      intro hq'
      have hp' : p = x := Classical.byContradiction hpx
      have he : p = q := hp'.trans hq'.symm
      exact huq (he ▸ hup)
    exact ⟨q, branches q hq hqx, by omega⟩

/-! Local horizontal component budget. `parents` counts all incoming
parent edges, `horizontal` counts edges within one connected component. -/
theorem component_budget (vertices parents horizontal marks : Nat)
    (hp : vertices ≤ parents) (hh : vertices ≤ horizontal + 1)
    (hmark : if parents + horizontal ≥ 2*vertices then marks = vertices
             else marks = vertices - 1) :
    marks + vertices ≤ parents + horizontal := by
  split at hmark <;> omega

theorem component_deficient_exact (vertices parents horizontal : Nat)
    (hp : vertices ≤ parents) (hh : vertices ≤ horizontal + 1)
    (hdef : parents + horizontal < 2 * vertices) :
    parents = vertices ∧ horizontal + 1 = vertices := by omega

theorem sum_component_budget (xs : List (Nat × Nat × Nat))
    (hb : ∀ p ∈ xs, p.1 + p.2.1 ≤ p.2.2) :
    (xs.map fun p => p.1).sum + (xs.map fun p => p.2.1).sum ≤
      (xs.map fun p => p.2.2).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := hb p (by simp)
    have htail : ∀ q ∈ ps, q.1 + q.2.1 ≤ q.2.2 := by
      intro q hq
      exact hb q (by simp [hq])
    have ht := ih htail
    simp only [List.map_cons, List.sum_cons]
    omega

theorem core_outer_budget (baseMarks baseRank outerMarks outerVertices newEdges : Nat)
    (hbase : baseMarks ≤ baseRank + 2)
    (houter : outerMarks + outerVertices ≤ newEdges) :
    baseMarks + outerMarks ≤ baseRank + newEdges - outerVertices + 2 := by omega

/-! Marked same-layer neighbor witnesses all shallower vertices; for
same-depth unmarked pairs distinct components give nonadjacency. -/
theorem horizontal_lower {d : V → V → Nat} (h : MetricLaws d)
    {r u v m : V} (hd : d v r < d u r) (hm : d m r = d u r)
    (horiz : d u m = 1) : d u m ≤ d v m := by
  have hne : v ≠ m := by intro he; simp [he,hm] at hd
  have hp := h.positive v m hne
  omega

theorem horizontal_equal {d : V → V → Nat} {u v m : V}
    (hu : d u m = 1) (hv : d v m ≠ 1) : d u m ≠ d v m := by omega

/-! A private geodesic descendant is an alternative witness for omitted
single-parent isolated vertices. The metric depth inequality follows
from triangle and symmetry, and the private property is exactly the
strict failure of a geodesic through another same-depth vertex. -/
theorem private_descendant_lower {d : V → V → Nat} (h : MetricLaws d)
    {r u v m : V} (hdeep : d v r < d u r)
    (hgeo : d u r + d u m = d m r) : d u m ≤ d v m := by
  have ht := h.triangle m v r
  have hs := h.symm m v
  omega

theorem private_descendant_equal {d : V → V → Nat} {r u v m : V}
    (heq : d u r = d v r) (hgeo : d u r + d u m = d m r)
    (hpriv : d m r < d v r + d v m) : d u m ≠ d v m := by omega

end RootedLayerDRS35

#print axioms RootedLayerDRS35.layer_witness_drs
#print axioms RootedLayerDRS35.ordinary_radius_two
#print axioms RootedLayerDRS35.tree_gate_radius_two
#print axioms RootedLayerDRS35.component_budget
#print axioms RootedLayerDRS35.component_deficient_exact
#print axioms RootedLayerDRS35.sum_component_budget
#print axioms RootedLayerDRS35.core_outer_budget
#print axioms RootedLayerDRS35.horizontal_lower
#print axioms RootedLayerDRS35.horizontal_equal
#print axioms RootedLayerDRS35.private_descendant_lower
#print axioms RootedLayerDRS35.private_descendant_equal
