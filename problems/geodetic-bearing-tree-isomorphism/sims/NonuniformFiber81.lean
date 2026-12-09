import Std
namespace NonuniformFiber81

-- A finite geodetic graph specified by actual distance labels.
-- The triangle, symmetry and unique predecessor hypotheses are standard
-- consequences of unique shortest paths. All conclusions below are uniform in n.
abbrev V (n : Nat) := Fin n
structure MetricGraph (n : Nat) where
  adj : V n → V n → Prop
  d : V n → V n → Nat
  dsym : ∀ u v, d u v = d v u
  zero : ∀ u v, d u v = 0 ↔ u = v
  one : ∀ u v, adj u v ↔ d u v = 1
  tri : ∀ u v w, d u w ≤ d u v + d v w
  pred : ∀ r v, r ≠ v → ∃ u, adj u v ∧ d r v = d r u + 1 ∧
    ∀ w, adj w v → d r v = d r w + 1 → w = u

namespace MetricGraph
variable {n : Nat} (G : MetricGraph n)
def Parent (r u v : V n) : Prop := G.adj u v ∧ G.d r v = G.d r u + 1
def Internal (r u : V n) : Prop := ∃ v, G.Parent r u v
-- h is the only nonleaf child of r (and is itself nonleaf).
def UniqueBranch (r h : V n) : Prop :=
  G.adj r h ∧ G.Internal r h ∧ ∀ u, G.adj r u → G.Internal r u → u = h

theorem adj_sym {u v : V n} (e : G.adj u v) : G.adj v u := by
  apply (G.one v u).mpr
  rw [G.dsym v u]
  exact (G.one u v).mp e

theorem root_internal {r h : V n} (e : G.adj r h) : G.Internal r r := by
  exact ⟨h, e, by rw [(G.one r h).mp e, (G.zero r r).mpr rfl]⟩

theorem distinct_of_adj {r h : V n} (e : G.adj r h) : r ≠ h := by
  intro eq; subst h
  have h0 := (G.zero r r).mpr rfl
  have h1 := (G.one r r).mp e
  omega

theorem parent_unique {r v u w : V n} (a : G.Parent r u v) (b : G.Parent r w v) : u = w := by
  have ne : r ≠ v := by
    intro eq; subst v; have hz := (G.zero r r).mpr rfl; have hp := a.2; omega
  obtain ⟨p, _, _, uniq⟩ := G.pred r v ne
  exact (uniq u a.1 a.2).trans (uniq w b.1 b.2).symm

-- Every vertex beyond the first layer has its geodesic through h.
theorem branch_dist {r h : V n} (B : G.UniqueBranch r h) :
    ∀ v, 2 ≤ G.d r v → G.d r v = G.d h v + 1 := by
  intro v hv
  generalize he : G.d r v = k
  induction k using Nat.strongRecOn generalizing v with
  | ind k ih =>
    have ne : r ≠ v := by
      intro eq; subst v; have hz := (G.zero r r).mpr rfl; omega
    obtain ⟨u, e, hdu, _⟩ := G.pred r v ne
    have hl : G.d r h = 1 := (G.one r h).mp B.1
    have huv : G.d u v = 1 := (G.one u v).mp e
    have ht := G.tri r h v
    by_cases h1 : G.d r u = 1
    · have eq := B.2.2 u ((G.one r u).mpr h1) ⟨v,e,hdu⟩
      subst u; omega
    · have h2 : 2 ≤ G.d r u := by omega
      have lt : G.d r u < k := by omega
      have hu := ih (G.d r u) lt u h2 rfl
      have htri := G.tri h u v
      omega

-- Distinct common neighbors of a nonadjacent pair are forbidden.
theorem clique_neighborhood {r h y z : V n}
    (rh : G.adj r h) (ry : G.adj r y) (rz : G.adj r z)
    (hy : G.adj h y) (yz : G.adj y z) (hz : h ≠ z) : G.adj h z := by
  apply Classical.byContradiction
  intro no
  have hd : G.d h z = 2 := by
    have hhr := (G.one h r).mp (G.adj_sym rh)
    have hrz := (G.one r z).mp rz
    have ht := G.tri h r z
    have hne : G.d h z ≠ 0 := fun h0 => hz ((G.zero h z).mp h0)
    have hn1 : G.d h z ≠ 1 := fun h1 => no ((G.one h z).mpr h1)
    omega
  have hr : G.Parent h r z := ⟨rz, by rw [hd, (G.one h r).mp (G.adj_sym rh)]⟩
  have hy' : G.Parent h y z := ⟨yz, by rw [hd, (G.one h y).mp hy]⟩
  have eq := G.parent_unique hr hy'
  exact G.distinct_of_adj ry eq

-- A first-layer leaf has no neighbor outside the first layer.
theorem leaf_no_outside {r h y z : V n} (B : G.UniqueBranch r h)
    (ry : G.adj r y) (yh : y ≠ h) (yz : G.adj y z) : G.d r z ≤ 1 := by
  have hy := (G.one r y).mp ry
  have he := (G.one y z).mp yz
  have ht := G.tri r y z
  apply Classical.byContradiction
  intro hn
  have hd : G.d r z = G.d r y + 1 := by omega
  exact yh (B.2.2 y ry ⟨z,yz,hd⟩)

-- Such a first-layer leaf remains a leaf after rerooting at h.
theorem leaf_stays_leaf {r h y : V n} (B : G.UniqueBranch r h)
    (ry : G.adj r y) (yh : y ≠ h) : ¬ G.Internal h y := by
  rintro ⟨z, yz, hd⟩
  have hrz := G.leaf_no_outside B ry yh yz
  have hr := (G.one h r).mp (G.adj_sym B.1)
  have ht := G.tri h r z
  by_cases hy : G.adj h y
  · have hy' := (G.one h y).mp hy
    have hdz : G.d h z = 2 := by omega
    have nzr : z ≠ r := by intro e; subst z; omega
    have nz : G.d r z ≠ 0 := by intro h0; exact nzr ((G.zero r z).mp h0).symm
    have rz : G.adj r z := (G.one r z).mpr (by omega)
    have nhz : h ≠ z := by intro eq; subst z; have h0 := (G.zero h h).mpr rfl; omega
    have hze := G.clique_neighborhood B.1 ry rz hy yz nhz
    have hz1 := (G.one h z).mp hze
    omega
  · have hy0 : G.d h y ≠ 0 := by intro eq; exact yh ((G.zero h y).mp eq).symm
    have hy1 : G.d h y ≠ 1 := fun eq => hy ((G.one h y).mpr eq)
    omega

-- Internal status away from the two roots is invariant under rerooting.
theorem outside_internal_iff {r h v : V n} (B : G.UniqueBranch r h)
    (hv : 2 ≤ G.d r v) : G.Internal r v ↔ G.Internal h v := by
  constructor
  · rintro ⟨w, e, hp⟩
    have hw : 2 ≤ G.d r w := by omega
    have hv' := G.branch_dist B v hv
    have hw' := G.branch_dist B w hw
    exact ⟨w,e,by omega⟩
  · rintro ⟨w,e,hp⟩
    have hv' := G.branch_dist B v hv
    have hw : 2 ≤ G.d r w := by
      apply Classical.byContradiction
      intro hn
      by_cases h0 : G.d r w = 0
      · have eq := (G.zero r w).mp h0
        subst w
        have he := (G.one r v).mp (G.adj_sym e)
        omega
      · have h1 : G.d r w = 1 := by omega
        have rw' := (G.one r w).mpr h1
        by_cases eq : w = h
        · subst w; have hz := (G.zero h h).mpr rfl; omega
        · have hb := G.leaf_no_outside B rw' eq (G.adj_sym e)
          omega
    have hw' := G.branch_dist B w hw
    exact ⟨w,e,by omega⟩

theorem reroot_internal_iff {r h v : V n} (B : G.UniqueBranch r h)
    (vr : v ≠ r) (vh : v ≠ h) : G.Internal r v ↔ G.Internal h v := by
  have nz : G.d r v ≠ 0 := by intro e; exact vr ((G.zero r v).mp e).symm
  by_cases h1 : G.d r v = 1
  · have rv := (G.one r v).mpr h1
    have nr : ¬ G.Internal r v := fun i => vh (B.2.2 v rv i)
    have nh := G.leaf_stays_leaf B rv vh
    simp [nr,nh]
  · exact G.outside_internal_iff B (by omega)

-- The old root is internal in the new tree iff it has a neighbor outside
-- the first-layer clique containing h. This is exactly the nonsimplicial case.
theorem old_root_internal_iff {r h : V n} (B : G.UniqueBranch r h) :
    G.Internal h r ↔ ∃ y, G.adj r y ∧ y ≠ h ∧ ¬ G.adj h y := by
  have hr := (G.one h r).mp (G.adj_sym B.1)
  constructor
  · rintro ⟨y,e,hd⟩
    refine ⟨y,e,?_,?_⟩
    · intro eq; subst y; have h0 := (G.zero h h).mpr rfl; omega
    · intro he; have h1 := (G.one h y).mp he; omega
  · rintro ⟨y,e,ne,nh⟩
    have hy := (G.one r y).mp e
    have ht := G.tri h r y
    have h0 : G.d h y ≠ 0 := fun z => ne ((G.zero h y).mp z).symm
    have h1 : G.d h y ≠ 1 := fun z => nh ((G.one h y).mpr z)
    exact ⟨y,e,by omega⟩

-- Two mutually oriented unique branches have no third internal vertex.
theorem mutual_branches_only_two {r h v : V n}
    (B : G.UniqueBranch r h) (C : G.UniqueBranch h r)
    (vr : v ≠ r) (vh : v ≠ h) : ¬ G.Internal r v := by
  intro iv
  have nv : G.d r v ≠ 0 := by intro eq; exact vr ((G.zero r v).mp eq).symm
  have n1 : G.d r v ≠ 1 := by intro eq; exact vh (B.2.2 v ((G.one r v).mpr eq) iv)
  have vd := G.branch_dist B v (by omega)
  obtain ⟨w,e,hp⟩ := iv
  have hw : 2 ≤ G.d r w := by omega
  have wd := G.branch_dist B w hw
  have hhw : 2 ≤ G.d h w := by omega
  have wdr := G.branch_dist C w hhw
  omega

-- Exact finite counting, with no imported finset or graph library.
theorem count_one_change {α : Type} [DecidableEq α] (p q : α → Bool)
    (r : α) (l : List α) (nd : l.Nodup) (hp : p r = true) (hq : q r = false)
    (he : ∀ x, x ≠ r → p x = q x) :
    l.countP p = l.countP q + (if r ∈ l then 1 else 0) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨nm,nd'⟩ := List.nodup_cons.mp nd
    have hl := ih nd'
    by_cases eq : a = r
    · subst a
      simp [hp, hq, nm] at hl ⊢
      omega
    · have eq' : r ≠ a := Ne.symm eq
      simp only [List.countP_cons, List.mem_cons, eq', false_or, he a eq]
      omega

noncomputable def internalB (r v : V n) : Bool :=
  @decide (G.Internal r v) (Classical.propDecidable _)
noncomputable def internalCount (r : V n) : Nat :=
  (List.finRange n).countP (G.internalB r)

theorem internalB_true (r v : V n) : G.internalB r v = true ↔ G.Internal r v := by
  classical
  unfold internalB
  exact decide_eq_true_iff

theorem internalB_false (r v : V n) : G.internalB r v = false ↔ ¬ G.Internal r v := by
  classical
  unfold internalB
  exact decide_eq_false_iff_not

theorem reroot_count {r h : V n} (B : G.UniqueBranch r h) :
    G.internalCount r = G.internalCount h + (if @decide (G.Internal h r) (Classical.propDecidable _) then 0 else 1) := by
  unfold internalCount
  have ne := G.distinct_of_adj B.1
  have ir := G.root_internal B.1
  have ih := G.root_internal (G.adj_sym B.1)
  have he : ∀ v, v ≠ r → G.internalB r v = G.internalB h v := by
    intro v vr
    by_cases vh : v = h
    · subst v; rw [(G.internalB_true r h).mpr B.2.1, (G.internalB_true h h).mpr ih]
    · have H := G.reroot_internal_iff B vr vh
      by_cases it : G.Internal r v
      · rw [(G.internalB_true r v).mpr it, (G.internalB_true h v).mpr (H.mp it)]
      · rw [(G.internalB_false r v).mpr it, (G.internalB_false h v).mpr (fun x => it (H.mpr x))]
  by_cases hi : G.Internal h r
  · have eq : (List.finRange n).countP (G.internalB r) = (List.finRange n).countP (G.internalB h) := by
      apply List.countP_congr
      intro v _
      by_cases vr : v = r
      · subst v; rw [(G.internalB_true r r).mpr ir, (G.internalB_true h r).mpr hi]
      · rw [he v vr]
    simp [hi, eq]
  · have eq := count_one_change (G.internalB r) (G.internalB h) r (List.finRange n)
      (List.nodup_finRange n) ((G.internalB_true r r).mpr ir) ((G.internalB_false h r).mpr hi) he
    simpa [hi, List.mem_finRange] using eq

theorem mutual_count_two {r h : V n} (B : G.UniqueBranch r h) (C : G.UniqueBranch h r) :
    G.internalCount r = 2 := by
  let p : V n → Bool := fun x => decide (x = h)
  let q : V n → Bool := fun _ => false
  have ne := G.distinct_of_adj B.1
  have hp : p h = true := by simp [p]
  have hq : q h = false := rfl
  have hep : ∀ x, x ≠ h → p x = q x := by intro x hx; simp [p,q,hx]
  have e1 := count_one_change p q h (List.finRange n) (List.nodup_finRange n) hp hq hep
  have qz : (List.finRange n).countP q = 0 := by
    apply List.countP_eq_zero.mpr; intro x _; simp [q]
  have p1 : (List.finRange n).countP p = 1 := by simpa [qz, List.mem_finRange] using e1
  have e2 := count_one_change (G.internalB r) p r (List.finRange n) (List.nodup_finRange n)
    ((G.internalB_true r r).mpr (G.root_internal B.1)) (by simp [p,ne]) ?_
  · simpa [internalCount,p1,List.mem_finRange] using e2
  · intro x xr
    by_cases xh : x = h
    · subst x; rw [(G.internalB_true r h).mpr B.2.1, hp]
    · rw [(G.internalB_false r x).mpr (G.mutual_branches_only_two B C xr xh)]
      simp [p,xh]

-- A deck with exactly two internal-count levels, whose upper roots have a
-- unique nonleaf child, forces every upper root to be a simplicial private
-- vertex at a lower root. No degree separation is used.
theorem upper_branch_to_lower (m : Nat) (hm : 2 ≤ m)
    (upper : ∀ r, G.internalCount r = m+1 → ∃ h, G.UniqueBranch r h)
    {r : V n} (kr : G.internalCount r = m+1) :
    ∃ h, G.UniqueBranch r h ∧ G.internalCount h = m ∧ ¬ G.Internal h r ∧
      ∀ y, G.adj r y → y ≠ h → G.adj h y := by
  obtain ⟨h,B⟩ := upper r kr
  have kc := G.reroot_count B
  have nr : ¬ G.Internal h r := by
    intro hi
    have kh : G.internalCount h = m+1 := by simpa [hi,kr] using kc.symm
    obtain ⟨j,C⟩ := upper h kh
    have eq := C.2.2 r (G.adj_sym B.1) hi
    subst j
    have bad := G.mutual_count_two B C
    omega
  have kh : G.internalCount h = m := by simp [nr,kr] at kc; omega
  refine ⟨h,B,kh,nr,?_⟩
  intro y ry yh
  apply Classical.byContradiction
  intro nh
  exact nr ((G.old_root_internal_iff B).mpr ⟨y,ry,yh,nh⟩)

-- The peripheral vertices of the recovered part are actual true twins.
def ClosedAdj (u v : V n) : Prop := u = v ∨ G.adj u v

theorem private_twin {r h y : V n} (B : G.UniqueBranch r h)
    (all : ∀ z, G.adj r z → z ≠ h → G.adj h z)
    (ry : G.adj r y) (yh : y ≠ h) : ∀ z, G.ClosedAdj r z ↔ G.ClosedAdj y z := by
  have hy := all y ry yh
  intro z
  constructor
  · rintro (eq | rz)
    · subst z; exact Or.inr (G.adj_sym ry)
    · by_cases zy : z = y
      · exact Or.inl zy.symm
      · by_cases zh : z = h
        · subst z; exact Or.inr (G.adj_sym hy)
        · have hz := all z rz zh
          exact Or.inr (G.clique_neighborhood ry B.1 rz (G.adj_sym hy) hz (Ne.symm zy))
  · rintro (eq | yz)
    · subst z; exact Or.inr ry
    · have b := G.leaf_no_outside B ry yh yz
      by_cases e : G.d r z = 0
      · exact Or.inl ((G.zero r z).mp e)
      · exact Or.inr ((G.one r z).mpr (by omega))

#print axioms branch_dist
#print axioms clique_neighborhood
#print axioms reroot_internal_iff
#print axioms old_root_internal_iff
#print axioms mutual_branches_only_two
#print axioms reroot_count
#print axioms upper_branch_to_lower
#print axioms private_twin
end MetricGraph
end NonuniformFiber81
