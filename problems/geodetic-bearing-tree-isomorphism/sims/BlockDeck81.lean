import NonuniformFiber81
namespace NonuniformFiber81.MetricGraph
variable {n : Nat} (G : MetricGraph n)

def Simplicial (v : V n) : Prop :=
  ∀ a b, G.adj v a → G.adj v b → a ≠ b → G.adj a b

theorem simplicial_not_internal {r v : V n} (S : G.Simplicial v)
    (ne : r ≠ v) : ¬ G.Internal r v := by
  rintro ⟨w, e, hw⟩
  obtain ⟨u,eu,hu,_⟩ := G.pred r v ne
  have uw : u ≠ w := by intro eq; subst w; omega
  have e' := S u w (G.adj_sym eu) e uw
  have tr := G.tri r u w
  have d1 := (G.one u w).mp e'
  omega

-- A leaf child of the root is exactly a simplicial neighbor.
theorem leaf_neighbor_iff {r y : V n} (ry : G.adj r y) :
    ¬ G.Internal r y ↔ G.Simplicial y := by
  constructor
  · intro no a b ya yb ne
    have bound : ∀ z, G.adj y z → G.d r z ≤ 1 := by
      intro z yz
      have tr := G.tri r y z
      have h1 := (G.one r y).mp ry
      have h2 := (G.one y z).mp yz
      apply Classical.byContradiction
      intro bad
      exact no ⟨z,yz,by omega⟩
    have ba := bound a ya
    have bb := bound b yb
    by_cases ar : a = r
    · subst a
      have nz : G.d r b ≠ 0 := fun h => ne ((G.zero r b).mp h)
      exact (G.one r b).mpr (by omega)
    · have an : G.d r a ≠ 0 := fun h => ar ((G.zero r a).mp h).symm
      have ra := (G.one r a).mpr (by omega)
      by_cases br : b = r
      · subst b; exact G.adj_sym ra
      · have bn : G.d r b ≠ 0 := fun h => br ((G.zero r b).mp h).symm
        have rb := (G.one r b).mpr (by omega)
        exact G.clique_neighborhood ra ry rb (G.adj_sym ya) yb ne
  · intro S
    exact G.simplicial_not_internal S (G.distinct_of_adj ry)

-- If r is simplicial and h is adjacent, rerooting at h can only shorten
-- the distances to other vertices by zero or one.
theorem simplicial_dist_le {r h : V n} (S : G.Simplicial r) (rh : G.adj r h) :
    ∀ v, v ≠ r → G.d h v ≤ G.d r v := by
  intro v vr
  generalize he : G.d r v = k
  induction k using Nat.strongRecOn generalizing v with
  | ind k ih =>
    by_cases eq : v = h
    · subst v; rw [(G.zero h h).mpr rfl]; omega
    · by_cases av : G.adj r v
      · have hv := S h v rh av (Ne.symm eq)
        rw [(G.one h v).mp hv]
        have h1 := (G.one r v).mp av
        omega
      · obtain ⟨u,eu,hu,_⟩ := G.pred r v (Ne.symm vr)
        have ur : u ≠ r := by intro eq; subst u; exact av eu
        have hle := ih (G.d r u) (by omega) u ur rfl
        have tr := G.tri h u v
        have d1 := (G.one u v).mp eu
        omega

theorem simplicial_dist_split {r h v : V n} (S : G.Simplicial r)
    (rh : G.adj r h) (vr : v ≠ r) :
    G.d r v = G.d h v ∨ G.d r v = G.d h v + 1 := by
  have hle := G.simplicial_dist_le S rh v vr
  have tr := G.tri r h v
  have hr := (G.one r h).mp rh
  omega

-- Rerooting at a neighbor of a simplicial root leaves every parent edge
-- whose parent is neither root unchanged. This is stronger than merely
-- preserving internal status and holds without a unique-branch hypothesis.
theorem simplicial_reroot_parent {r h v w : V n} (S : G.Simplicial r)
    (rh : G.adj r h) (vr : v ≠ r) (vh : v ≠ h) :
    G.Parent r v w ↔ G.Parent h v w := by
  have hv := G.simplicial_dist_split S rh vr
  have drh := (G.one r h).mp rh
  have dhr := (G.one h r).mp (G.adj_sym rh)
  constructor
  · intro p
    have wr : w ≠ r := by
      intro eq; subst w; have hz := (G.zero r r).mpr rfl; have hp := p.2; omega
    have wh : w ≠ h := by
      intro eq; subst w
      have hz : G.d r v ≠ 0 := fun hz => vr ((G.zero r v).mp hz).symm
      have hp := p.2; omega
    have hw := G.simplicial_dist_split S rh wr
    have tr := G.tri h v w
    have dvw := (G.one v w).mp p.1
    have hp := p.2
    rcases hv with hv|hv <;> rcases hw with hw|hw
    · exact ⟨p.1,by omega⟩
    · -- If w is closer to h, its h-predecessor must also be its r-predecessor.
      obtain ⟨u,eu,hu,_⟩ := G.pred h w (Ne.symm wh)
      have t1 := G.tri r h u
      have t2 := G.tri r u w
      have duw := (G.one u w).mp eu
      have eq := G.parent_unique p (show G.Parent r u w from ⟨eu,by omega⟩)
      subst u; omega
    · omega
    · exact ⟨p.1,by omega⟩
  · intro p
    have wh : w ≠ h := by
      intro eq; subst w; have hz := (G.zero h h).mpr rfl; have hp := p.2; omega
    have wr : w ≠ r := by
      intro eq; subst w
      have hz : G.d h v ≠ 0 := fun hz => vh ((G.zero h v).mp hz).symm
      have hp := p.2; omega
    have hw := G.simplicial_dist_split S rh wr
    have tr := G.tri r v w
    have dvw := (G.one v w).mp p.1
    have hp := p.2
    rcases hv with hv|hv <;> rcases hw with hw|hw
    · exact ⟨p.1,by omega⟩
    · omega
    · -- If w is equidistant, its r-predecessor is also its h-predecessor,
      -- unless that predecessor is r itself (then w is adjacent to h).
      obtain ⟨u,eu,hu,_⟩ := G.pred r w (Ne.symm wr)
      have ur : u ≠ r := by
        intro eq; subst u
        have hz := (G.zero r r).mpr rfl
        have hv0 : G.d h v ≠ 0 := fun hz => vh ((G.zero h v).mp hz).symm
        omega
      have hs := G.simplicial_dist_split S rh ur
      have t1 := G.tri h u w
      have duw := (G.one u w).mp eu
      have eq := G.parent_unique p (show G.Parent h u w from ⟨eu,by omega⟩)
      subst u; omega
    · exact ⟨p.1,by omega⟩

theorem simplicial_reroot_internal {r h v : V n} (S : G.Simplicial r)
    (rh : G.adj r h) (vr : v ≠ r) (vh : v ≠ h) :
    G.Internal r v ↔ G.Internal h v := by
  constructor
  · rintro ⟨w,p⟩; exact ⟨w,(G.simplicial_reroot_parent S rh vr vh).mp p⟩
  · rintro ⟨w,p⟩; exact ⟨w,(G.simplicial_reroot_parent S rh vr vh).mpr p⟩

theorem simplicial_reroot_count {r h : V n} (S : G.Simplicial r)
    (rh : G.adj r h) (hs : ¬ G.Simplicial h) :
    G.internalCount r = G.internalCount h + 1 := by
  classical
  have ne := G.distinct_of_adj rh
  have ir := G.root_internal rh
  have ih := G.root_internal (G.adj_sym rh)
  have ihr : G.Internal r h := by
    apply Classical.byContradiction
    intro no
    exact hs ((G.leaf_neighbor_iff rh).mp no)
  have nr := G.simplicial_not_internal S (Ne.symm ne)
  have he : ∀ v, v ≠ r → G.internalB r v = G.internalB h v := by
    intro v vr
    by_cases vh : v = h
    · subst v; rw [(G.internalB_true r h).mpr ihr, (G.internalB_true h h).mpr ih]
    · have H := G.simplicial_reroot_internal S rh vr vh
      by_cases it : G.Internal r v
      · rw [(G.internalB_true r v).mpr it, (G.internalB_true h v).mpr (H.mp it)]
      · rw [(G.internalB_false r v).mpr it, (G.internalB_false h v).mpr (fun x => it (H.mpr x))]
  have eq := count_one_change (G.internalB r) (G.internalB h) r (List.finRange n)
      (List.nodup_finRange n) ((G.internalB_true r r).mpr ir) ((G.internalB_false h r).mpr nr) he
  simpa [internalCount,List.mem_finRange] using eq

-- Find a vertex at distance exactly two from any nonuniversal root.
theorem exists_dist_two {r v : V n} (hv : 2 ≤ G.d r v) : ∃ w, G.d r w = 2 := by
  generalize he : G.d r v = k
  induction k using Nat.strongRecOn generalizing v with
  | ind k ih =>
    by_cases e : k = 2
    · exact ⟨v,he.trans e⟩
    · have ne : r ≠ v := by intro eq; subst v; have hz := (G.zero r r).mpr rfl; omega
      obtain ⟨u,_,hu,_⟩ := G.pred r v ne
      exact ih (G.d r u) (by omega) (v := u) (by omega) rfl

-- Every simplicial vertex of a noncomplete graph has a nonsimplicial neighbor.
theorem simplicial_has_core_neighbor {r : V n} (S : G.Simplicial r)
    (nc : ∃ a b, a ≠ b ∧ ¬ G.adj a b) : ∃ h, G.adj r h ∧ ¬ G.Simplicial h := by
  obtain ⟨a,b,ab,nab⟩ := nc
  have outside : ∃ v, 2 ≤ G.d r v := by
    apply Classical.byContradiction
    intro no
    have h : ∀ v, v ≠ r → G.adj r v := by
      intro v vr
      have hle : G.d r v < 2 := by
        apply Classical.byContradiction
        intro bad
        exact no ⟨v,by omega⟩
      have nz : G.d r v ≠ 0 := fun hz => vr ((G.zero r v).mp hz).symm
      exact (G.one r v).mpr (by omega)
    apply nab
    by_cases ar : a = r
    · subst a; exact h b (Ne.symm ab)
    · by_cases br : b = r
      · subst b; exact G.adj_sym (h a ar)
      · exact S a b (h a ar) (h b br) ab
  obtain ⟨v,hv⟩ := outside
  obtain ⟨w,hw⟩ := G.exists_dist_two hv
  have rw' : r ≠ w := by intro eq; subst w; have hz := (G.zero r r).mpr rfl; omega
  obtain ⟨h,eh,dh,_⟩ := G.pred r w rw'
  have rh := (G.one r h).mpr (by omega)
  exact ⟨h,rh,fun sh => ((G.leaf_neighbor_iff rh).mpr sh) ⟨w,eh,dh⟩⟩

-- In a noncomplete geodetic graph no simplicial root has minimum k.
theorem simplicial_not_min {r : V n} (S : G.Simplicial r)
    (nc : ∃ a b, a ≠ b ∧ ¬ G.adj a b) (m : Nat)
    (min : ∀ v, m ≤ G.internalCount v) : m + 1 ≤ G.internalCount r := by
  obtain ⟨h,rh,hs⟩ := G.simplicial_has_core_neighbor S nc
  have hc := G.simplicial_reroot_count S rh hs
  have l := min h
  omega

-- Elementary finite counting; the observable number of leaf children is
-- the sum of degrees of all simplicial vertices.
def sumBy {α : Type} (l : List α) (f : α → Nat) : Nat := (l.map f).sum

theorem sumBy_congr {α : Type} (l : List α) (f g : α → Nat)
    (he : ∀ x ∈ l, f x = g x) : sumBy l f = sumBy l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := he a (by simp)
    have hl := ih (fun x hx => he x (by simp [hx]))
    simp [sumBy] at hl ⊢
    omega

theorem sumBy_add {α : Type} (l : List α) (f g : α → Nat) :
    sumBy l (fun x => f x + g x) = sumBy l f + sumBy l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sumBy] at ih ⊢; omega

theorem sumBy_zero {α : Type} (l : List α) : sumBy l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simpa [sumBy] using ih

theorem sumBy_swap {α β : Type} (l : List α) (k : List β) (f : α → β → Nat) :
    sumBy l (fun x => sumBy k (f x)) = sumBy k (fun y => sumBy l (fun x => f x y)) := by
  induction l with
  | nil => simpa [sumBy] using (sumBy_zero k).symm
  | cons a l ih =>
    calc
      _ = sumBy k (f a) + sumBy l (fun x => sumBy k (f x)) := by rfl
      _ = sumBy k (f a) + sumBy k (fun y => sumBy l (fun x => f x y)) := by rw [ih]
      _ = sumBy k (fun y => f a y + sumBy l (fun x => f x y)) := (sumBy_add _ _ _).symm
      _ = _ := by rfl

theorem sumBy_mono {α : Type} (l : List α) (f g : α → Nat)
    (he : ∀ x ∈ l, f x ≤ g x) : sumBy l f ≤ sumBy l g := by
  induction l with
  | nil => simp [sumBy]
  | cons a l ih =>
    have ha := he a (by simp)
    have hl := ih (fun x hx => he x (by simp [hx]))
    simp [sumBy] at hl ⊢
    omega

theorem sumBy_strict {α : Type} (l : List α) (f g : α → Nat)
    (he : ∀ x ∈ l, f x ≤ g x) (ex : ∃ x ∈ l, f x < g x) :
    sumBy l f < sumBy l g := by
  induction l with
  | nil => simp at ex
  | cons a l ih =>
    obtain ⟨x,hx,hs⟩ := ex
    have ha := he a (by simp)
    have hle : ∀ y ∈ l, f y ≤ g y := fun y hy => he y (by simp [hy])
    rcases List.mem_cons.mp hx with e|hx
    · subst x
      have hl := sumBy_mono l f g hle
      simp [sumBy] at hl ⊢
      omega
    · have hl := ih hle ⟨x,hx,hs⟩
      simp [sumBy] at hl ⊢
      omega

noncomputable def indicator (P : Prop) : Nat :=
  if @decide P (Classical.propDecidable P) then 1 else 0

theorem indicator_true {P : Prop} (h : P) : indicator P = 1 := by
  classical
  simp [indicator,h]

theorem indicator_false {P : Prop} (h : ¬ P) : indicator P = 0 := by
  classical
  simp [indicator,h]

noncomputable def degree (r : V n) : Nat :=
  sumBy (List.finRange n) (fun v => indicator (G.adj r v))

noncomputable def leafRootCount (r : V n) : Nat :=
  sumBy (List.finRange n) (fun v => indicator (G.adj r v ∧ ¬ G.Internal r v))

noncomputable def simplicialDegree (v : V n) : Nat :=
  if @decide (G.Simplicial v) (Classical.propDecidable _) then G.degree v else 0

noncomputable def upperDegree (m : Nat) (v : V n) : Nat :=
  if G.internalCount v = m+1 then G.degree v else 0

theorem leaf_pair_indicator (r v : V n) :
    indicator (G.adj r v ∧ ¬ G.Internal r v) = indicator (G.adj v r ∧ G.Simplicial v) := by
  apply congrArg indicator
  apply propext
  constructor
  · intro h; exact ⟨G.adj_sym h.1,(G.leaf_neighbor_iff h.1).mp h.2⟩
  · intro h; exact ⟨G.adj_sym h.1,(G.leaf_neighbor_iff (G.adj_sym h.1)).mpr h.2⟩

theorem leaf_degree_total :
    sumBy (List.finRange n) G.leafRootCount =
      sumBy (List.finRange n) G.simplicialDegree := by
  classical
  calc
    _ = sumBy (List.finRange n) (fun r => sumBy (List.finRange n)
            (fun v => indicator (G.adj v r ∧ G.Simplicial v))) := by
      apply sumBy_congr
      intro r _
      apply sumBy_congr
      intro v _
      exact G.leaf_pair_indicator r v
    _ = sumBy (List.finRange n) (fun v => sumBy (List.finRange n)
            (fun r => indicator (G.adj v r ∧ G.Simplicial v))) := sumBy_swap _ _ _
    _ = _ := by
      apply sumBy_congr
      intro v _
      by_cases sv : G.Simplicial v
      · simp [simplicialDegree,sv,degree]
      · have he : sumBy (List.finRange n) (fun r => indicator (G.adj v r ∧ G.Simplicial v)) =
            sumBy (List.finRange n) (fun _ => 0) := by
          apply sumBy_congr
          intro r _
          exact indicator_false (fun h => sv h.2)
        simpa [simplicialDegree,sv,sumBy_zero] using he

theorem degree_positive (nc : ∃ a b, a ≠ b ∧ ¬ G.adj a b) (v : V n) : 0 < G.degree v := by
  obtain ⟨a,b,ab,_⟩ := nc
  have ex : ∃ r, r ≠ v := by
    by_cases av : a = v
    · subst a; exact ⟨b,Ne.symm ab⟩
    · exact ⟨a,av⟩
  obtain ⟨r,rv⟩ := ex
  obtain ⟨u,eu,_,_⟩ := G.pred r v rv
  have vu := G.adj_sym eu
  have h := sumBy_strict (List.finRange n) (fun _ => 0) (fun w => indicator (G.adj v w))
    (by intro w _; omega) ⟨u,List.mem_finRange _,by rw [indicator_true vu]; omega⟩
  simpa [degree,sumBy_zero] using h

-- Main recognition implication: the entire simplicial set is recovered
-- from the two internal-count levels and a single observable mass equality.
theorem upper_is_simplicial (nc : ∃ a b, a ≠ b ∧ ¬ G.adj a b) (m : Nat)
    (levels : ∀ v, G.internalCount v = m ∨ G.internalCount v = m+1)
    (mass : sumBy (List.finRange n) G.leafRootCount =
            sumBy (List.finRange n) (G.upperDegree m)) :
    ∀ v, G.Simplicial v ↔ G.internalCount v = m+1 := by
  classical
  have min : ∀ v, m ≤ G.internalCount v := by
    intro v; rcases levels v with h|h <;> omega
  have sub : ∀ v, G.Simplicial v → G.internalCount v = m+1 := by
    intro v sv
    have h := G.simplicial_not_min sv nc m min
    rcases levels v with e|e <;> omega
  have eq := G.leaf_degree_total
  have mono : ∀ v ∈ List.finRange n, G.simplicialDegree v ≤ G.upperDegree m v := by
    intro v _
    by_cases sv : G.Simplicial v
    · simp [simplicialDegree,upperDegree,sv,sub v sv]
    · simp [simplicialDegree,upperDegree,sv]
  intro v
  constructor
  · exact sub v
  · intro kv
    apply Classical.byContradiction
    intro sv
    have pos := G.degree_positive nc v
    have h := sumBy_strict (List.finRange n) G.simplicialDegree (G.upperDegree m) mono
      ⟨v,List.mem_finRange _,by simpa [simplicialDegree,upperDegree,sv,kv] using pos⟩
    omega

-- The internal vertex set is the complete nonsimplicial core plus,
-- when applicable, the simplicial root itself.
noncomputable def coreB (v : V n) : Bool :=
  @decide (¬ G.Simplicial v) (Classical.propDecidable _)
noncomputable def allowedB (r v : V n) : Bool :=
  @decide (¬ G.Simplicial v ∨ v = r) (Classical.propDecidable _)

theorem coreB_true (v : V n) : G.coreB v = true ↔ ¬ G.Simplicial v := by
  classical
  unfold coreB
  exact @decide_eq_true_iff _ (Classical.propDecidable _)

theorem allowedB_true (r v : V n) : G.allowedB r v = true ↔ ¬ G.Simplicial v ∨ v = r := by
  classical
  unfold allowedB
  exact @decide_eq_true_iff _ (Classical.propDecidable _)

theorem boolCount_as_sum {α : Type} (l : List α) (p : α → Bool) :
    l.countP p = sumBy l (fun x => if p x then 1 else 0) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.countP_cons,ih]
    simp [sumBy]
    omega

theorem allowed_count (r : V n) : (List.finRange n).countP (G.allowedB r) =
    (List.finRange n).countP G.coreB + indicator (G.Simplicial r) := by
  classical
  by_cases sr : G.Simplicial r
  · have eq := count_one_change (G.allowedB r) G.coreB r (List.finRange n)
      (List.nodup_finRange n) ((G.allowedB_true r r).mpr (Or.inr rfl)) (by simp [coreB,sr]) ?_
    · simpa [List.mem_finRange,indicator_true sr] using eq
    · intro v vr
      simp [allowedB,coreB,vr]
  · have eq : (List.finRange n).countP (G.allowedB r) = (List.finRange n).countP G.coreB := by
      apply List.countP_congr
      intro v _
      rw [G.allowedB_true,G.coreB_true]
      constructor
      · rintro (s|eq)
        · exact s
        · subst v; exact sr
      · exact Or.inl
    simpa [indicator_false sr] using eq

theorem visible_internal (nc : ∃ a b, a ≠ b ∧ ¬ G.adj a b) (m : Nat)
    (levels : ∀ v, G.internalCount v = m ∨ G.internalCount v = m+1)
    (mass : sumBy (List.finRange n) G.leafRootCount =
      sumBy (List.finRange n) (G.upperDegree m))
    (lowerCount : (List.finRange n).countP
      (fun v => decide (G.internalCount v = m)) = m) :
    ∀ r v, G.Internal r v ↔ ¬ G.Simplicial v ∨ v = r := by
  classical
  have ss := G.upper_is_simplicial nc m levels mass
  have cc : (List.finRange n).countP G.coreB = m := by
    rw [← lowerCount]
    apply List.countP_congr
    intro v _
    rw [G.coreB_true,decide_eq_true_iff,ss v]
    have e := levels v
    omega
  intro r v
  have sub : ∀ w, G.Internal r w → ¬ G.Simplicial w ∨ w = r := by
    intro w iw
    by_cases wr : w = r
    · exact Or.inr wr
    · exact Or.inl (fun sw => G.simplicial_not_internal sw (Ne.symm wr) iw)
  have keq : G.internalCount r = m + indicator (G.Simplicial r) := by
    by_cases sr : G.Simplicial r
    · rw [indicator_true sr,(ss r).mp sr]
    · rw [indicator_false sr]
      have hn : G.internalCount r ≠ m+1 := fun h => sr ((ss r).mpr h)
      rcases levels r with h|h <;> omega
  have cnt : G.internalCount r = (List.finRange n).countP (G.allowedB r) := by
    rw [G.allowed_count,cc,keq]
  constructor
  · exact sub v
  · intro av
    apply Classical.byContradiction
    intro iv
    let f : V n → Nat := fun w => if G.internalB r w then 1 else 0
    let g : V n → Nat := fun w => if G.allowedB r w then 1 else 0
    have mono : ∀ w ∈ List.finRange n, f w ≤ g w := by
      intro w _
      by_cases it : G.Internal r w
      · simp [f,g,(G.internalB_true r w).mpr it,(G.allowedB_true r w).mpr (sub w it)]
      · simp [f,(G.internalB_false r w).mpr it]
    have lt : f v < g v := by
      simp [f,g,(G.internalB_false r v).mpr iv,(G.allowedB_true r v).mpr av]
    have bad := sumBy_strict (List.finRange n) f g mono ⟨v,List.mem_finRange _,lt⟩
    have e1 : G.internalCount r = sumBy (List.finRange n) f := boolCount_as_sum _ _
    have e2 : (List.finRange n).countP (G.allowedB r) = sumBy (List.finRange n) g := boolCount_as_sum _ _
    omega

-- The actual distance predecessor of a core vertex from a core root
-- is again in the core. Thus the induced core inherits the metric interface.
theorem core_predecessor {r v : V n} (cr : ¬ G.Simplicial r) (rv : r ≠ v) :
    ∃ u, ¬ G.Simplicial u ∧ G.Parent r u v := by
  obtain ⟨u,eu,du,_⟩ := G.pred r v rv
  refine ⟨u,?_,eu,du⟩
  by_cases ur : u = r
  · simpa [ur] using cr
  · intro su
    exact G.simplicial_not_internal su (Ne.symm ur) ⟨v,eu,du⟩

-- Adjacent simplicial vertices are actual true twins.
theorem simplicial_twins {x y : V n} (sx : G.Simplicial x) (sy : G.Simplicial y)
    (xy : G.adj x y) : ∀ z, G.ClosedAdj x z ↔ G.ClosedAdj y z := by
  intro z
  constructor
  · rintro (e|xz)
    · subst z; exact Or.inr (G.adj_sym xy)
    · by_cases zy : z = y
      · exact Or.inl zy.symm
      · exact Or.inr (sx y z xy xz (Ne.symm zy))
  · rintro (e|yz)
    · subst z; exact Or.inr xy
    · by_cases zx : z = x
      · exact Or.inl zx.symm
      · exact Or.inr (sy x z (G.adj_sym xy) yz (Ne.symm zx))

#print axioms leaf_neighbor_iff
#print axioms simplicial_reroot_parent
#print axioms simplicial_reroot_count
#print axioms simplicial_has_core_neighbor
#print axioms simplicial_not_min
#print axioms leaf_degree_total
#print axioms upper_is_simplicial
#print axioms visible_internal
#print axioms core_predecessor
#print axioms simplicial_twins
end NonuniformFiber81.MetricGraph
