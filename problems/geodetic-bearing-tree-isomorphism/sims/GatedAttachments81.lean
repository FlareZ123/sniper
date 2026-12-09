import BlockDeck81
namespace NonuniformFiber81.MetricGraph
variable {n : Nat} (G : MetricGraph n)

-- A gate is the unique nearest member of a clique: all other members
-- are exactly one step farther away. Singleton cliques are allowed.
structure GatedClique where
  member : V n → Prop
  gate : V n → V n
  gate_mem : ∀ r, member (gate r)
  clique : ∀ u v, member u → member v → u ≠ v → G.adj u v
  dist : ∀ r v, member v → v ≠ gate r → G.d r v = G.d r (gate r) + 1

namespace GatedClique
variable {G}

theorem gate_self_iff (B : G.GatedClique) (v : V n) : B.gate v = v ↔ B.member v := by
  constructor
  · intro h; simpa [h] using B.gate_mem v
  · intro bv
    apply Classical.byContradiction
    intro no
    have h := B.dist v v bv (Ne.symm no)
    have hz := (G.zero v v).mpr rfl
    omega

theorem nearest_unique (B : G.GatedClique) (r v : V n) (bv : B.member v)
    (minimal : ∀ w, B.member w → G.d r v ≤ G.d r w) : B.gate r = v := by
  apply Classical.byContradiction
  intro no
  have h := B.dist r v bv (Ne.symm no)
  have le := minimal (B.gate r) (B.gate_mem r)
  omega

theorem adjacent_gate (B : G.GatedClique) {u v : V n} (uv : G.adj u v)
    (bv : B.member v) (bu : ¬ B.member u) : B.gate u = v := by
  apply Classical.byContradiction
  intro no
  have h := B.dist u v bv (Ne.symm no)
  have d1 := (G.one u v).mp uv
  have eq : u = B.gate u := (G.zero u (B.gate u)).mp (by omega)
  exact bu ((B.gate_self_iff u).mp eq.symm)

-- A nonsingleton gated clique cannot be properly contained in another
-- clique; an external vertex adjacent to both would have tied gates.
theorem maximal (B : G.GatedClique) (two : ∃ a b, B.member a ∧ B.member b ∧ a ≠ b)
    (C : V n → Prop) (cl : ∀ a b, C a → C b → a ≠ b → G.adj a b)
    (sub : ∀ a, B.member a → C a) : ∀ x, C x → B.member x := by
  intro x cx
  apply Classical.byContradiction
  intro bx
  obtain ⟨a,b,ba,bb,ab⟩ := two
  let g := B.gate x
  have bg : B.member g := B.gate_mem x
  have gx : g ≠ x := fun e => bx (e ▸ bg)
  have eg := cl x g cx (sub g bg) (Ne.symm gx)
  have d1 := (G.one x g).mp eg
  have ex : ∃ y, B.member y ∧ y ≠ g := by
    by_cases ag : a = g
    · exact ⟨b,bb,by intro e; exact ab (ag.trans e.symm)⟩
    · exact ⟨a,ba,ag⟩
  obtain ⟨y,by',yg⟩ := ex
  have yx : y ≠ x := fun e => bx (e ▸ by')
  have ey := cl x y cx (sub y by') (Ne.symm yx)
  have d2 := (G.one x y).mp ey
  have h := B.dist x y by' yg
  change G.d x y = G.d x g + 1 at h
  omega

-- Two closest pairs between disjoint gated cliques must coincide.
-- This is the only new geodeticity issue for simultaneous attachments.
theorem closest_pair_unique (A B : G.GatedClique)
    (disj : ∀ x, A.member x → ¬ B.member x)
    {a a' b b' : V n} (aa : A.member a) (aa' : A.member a')
    (bb : B.member b) (bb' : B.member b')
    (eq : G.d a b = G.d a' b')
    (minimal : ∀ x y, A.member x → B.member y → G.d a b ≤ G.d x y) :
    a = a' ∧ b = b' := by
  have gb := B.nearest_unique a b bb (fun w bw => minimal a w aa bw)
  have gb' := B.nearest_unique a' b' bb' (fun w bw => by rw [← eq]; exact minimal a' w aa' bw)
  have ga := A.nearest_unique b a aa (fun w aw => by rw [G.dsym b a,G.dsym b w]; exact minimal w b aw bb)
  have ga' := A.nearest_unique b' a' aa' (fun w aw => by rw [G.dsym b' a',G.dsym b' w,← eq]; exact minimal w b' aw bb')
  by_cases ea : a = a'
  · exact ⟨ea,gb.symm.trans ((congrArg B.gate ea).trans gb')⟩
  · have eb : b ≠ b' := by intro e; exact ea (ga.symm.trans ((congrArg A.gate e).trans ga'))
    have cross := B.dist a b' bb' (by rw [gb]; exact Ne.symm eb)
    rw [gb] at cross
    have ea' := A.clique a a' aa aa' ea
    have eb' := B.clique b b' bb bb' eb
    have d1 := (G.one a a').mp ea'
    have d2 := (G.one b b').mp eb'
    have parentB : G.Parent a b b' := ⟨eb',cross⟩
    have ne : a' ≠ b' := fun e => disj a' aa' (e ▸ bb')
    obtain ⟨p,ep,dp,_⟩ := G.pred a' b' ne
    have tr1 := G.tri a a' p
    have tr2 := G.tri a p b'
    have d3 := (G.one p b').mp ep
    have parentP : G.Parent a p b' := ⟨ep,by omega⟩
    have e := G.parent_unique parentP parentB
    subst p
    have bad := minimal a' b aa' bb
    omega

-- For any oriented edge u-v, the gate mass at v rooted at v equals
-- the gate mass at v rooted at u plus one exactly when both are members.
theorem edge_indicator (B : G.GatedClique) {u v : V n} (uv : G.adj u v) :
    indicator (B.gate v = v) = indicator (B.gate u = v) +
      indicator (B.member u ∧ B.member v) := by
  have ne := G.distinct_of_adj uv
  by_cases bv : B.member v
  · have gv := (B.gate_self_iff v).mpr bv
    rw [indicator_true gv]
    by_cases bu : B.member u
    · have gu := (B.gate_self_iff u).mpr bu
      rw [indicator_false (by rw [gu]; exact ne),indicator_true ⟨bu,bv⟩]
    · have gu := B.adjacent_gate uv bv bu
      rw [indicator_true gu,indicator_false (fun h => bu h.1)]
  · have gv : B.gate v ≠ v := fun e => bv ((B.gate_self_iff v).mp e)
    have gu : B.gate u ≠ v := fun e => bv (e ▸ B.gate_mem u)
    rw [indicator_false gv,indicator_false gu,indicator_false (fun h => bv h.2)]
end GatedClique

-- All maximal cliques with a shared edge coincide in a geodetic graph.
def Clique (B : V n → Prop) : Prop := ∀ a b, B a → B b → a ≠ b → G.adj a b

theorem cliques_union_of_edge {A B : V n → Prop} (ca : G.Clique A) (cb : G.Clique B)
    {u v : V n} (au : A u) (av : A v) (bu : B u) (bv : B v) (uv : u ≠ v) :
    G.Clique (fun x => A x ∨ B x) := by
  have cross : ∀ a b, A a → B b → a ≠ b → G.adj a b := by
    intro a b aa bb ab
    by_cases ua : u = a
    · subst a; exact cb u b bu bb ab
    · by_cases ub : u = b
      · subst b; exact ca a u aa au ab
      · by_cases va : v = a
        · subst a; exact cb v b bv bb ab
        · by_cases vb : v = b
          · subst b; exact ca a v aa av ab
          · exact G.clique_neighborhood (ca u a au aa ua) (ca u v au av uv)
              (cb u b bu bb ub) (ca a v aa av (Ne.symm va)) (cb v b bv bb vb) ab
  intro a b ha hb ab
  rcases ha with ha|ha <;> rcases hb with hb|hb
  · exact ca a b ha hb ab
  · exact cross a b ha hb ab
  · exact G.adj_sym (cross b a hb ha (Ne.symm ab))
  · exact cb a b ha hb ab

-- An attachment profile consists of singleton masses t(v) plus one
-- nonnegative mass for each (nonsingleton) gated clique. The finite list
-- may even contain repeated cliques: the formula recovers their total.
noncomputable def load (t : V n → Nat) (groups : List (G.GatedClique × Nat))
    (r v : V n) : Nat :=
  t v + sumBy groups (fun p => p.2 * indicator (p.1.gate r = v))

noncomputable def edgeMass (groups : List (G.GatedClique × Nat)) (u v : V n) : Nat :=
  sumBy groups (fun p => p.2 * indicator (p.1.member u ∧ p.1.member v))

theorem load_edge_recovery (t : V n → Nat) (groups : List (G.GatedClique × Nat))
    {u v : V n} (uv : G.adj u v) :
    G.load t groups v v = G.load t groups u v + G.edgeMass groups u v := by
  have e : sumBy groups (fun p => p.2 * indicator (p.1.gate v = v)) =
      sumBy groups (fun p => p.2 * indicator (p.1.gate u = v)) + G.edgeMass groups u v := by
    rw [edgeMass,← sumBy_add]
    apply sumBy_congr
    intro p _
    rw [p.1.edge_indicator uv,Nat.mul_add]
  unfold load
  omega

#print axioms GatedClique.gate_self_iff
#print axioms GatedClique.adjacent_gate
#print axioms GatedClique.maximal
#print axioms GatedClique.closest_pair_unique
#print axioms GatedClique.edge_indicator
#print axioms cliques_union_of_edge
#print axioms load_edge_recovery
end NonuniformFiber81.MetricGraph
