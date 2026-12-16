import BlockDeck81
namespace NonuniformFiber81.MetricGraph
variable {n : Nat}

theorem nodup_map_injective {α β : Type} (f : α → β) (inj : Function.Injective f)
    (l : List α) (nd : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨an,ln⟩ := List.nodup_cons.mp nd
    apply List.nodup_cons.mpr
    refine ⟨?_,ih ln⟩
    intro h
    obtain ⟨x,hx,he⟩ := List.mem_map.mp h
    exact an ((inj he) ▸ hx)

theorem sumBy_perm {α : Type} {l k : List α} (p : l.Perm k) (f : α → Nat) :
    sumBy l f = sumBy k f := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [sumBy] at ih ⊢; omega
  | swap a b l => simp [sumBy]; omega
  | trans p q hp hq => exact hp.trans hq

theorem sumBy_bij (f : V n → V n) (inj : Function.Injective f) (surj : Function.Surjective f)
    (g : V n → Nat) : sumBy (List.finRange n) (fun x => g (f x)) = sumBy (List.finRange n) g := by
  have p : ((List.finRange n).map f).Perm (List.finRange n) := by
    apply (List.perm_ext_iff_of_nodup (nodup_map_injective f inj _ (List.nodup_finRange n))
      (List.nodup_finRange n)).mpr
    intro x
    constructor
    · intro _; exact List.mem_finRange x
    · intro _
      obtain ⟨y,hy⟩ := surj x
      exact List.mem_map.mpr ⟨y,List.mem_finRange y,hy⟩
  simpa [sumBy,List.map_map,Function.comp_def] using (sumBy_perm p g)

-- Literal root bijection and separate root-preserving tree bijection
-- for every vertex, with actual distance-predecessor edge equivalence.
structure RootedDeckIso (G H : MetricGraph n) where
  roots : V n → V n
  roots_inj : Function.Injective roots
  roots_surj : Function.Surjective roots
  trees : V n → V n → V n
  tree_inj : ∀ r, Function.Injective (trees r)
  tree_surj : ∀ r, Function.Surjective (trees r)
  root : ∀ r, trees r r = roots r
  parent : ∀ r u v, G.Parent r u v ↔ H.Parent (roots r) (trees r u) (trees r v)

variable {G H : MetricGraph n}
namespace RootedDeckIso

theorem internal (D : RootedDeckIso G H) (r v : V n) :
    G.Internal r v ↔ H.Internal (D.roots r) (D.trees r v) := by
  constructor
  · rintro ⟨w,p⟩; exact ⟨D.trees r w,(D.parent r v w).mp p⟩
  · rintro ⟨w,p⟩
    obtain ⟨u,eu⟩ := D.tree_surj r w
    exact ⟨u,(D.parent r v u).mpr (eu.symm ▸ p)⟩

theorem root_parent (G : MetricGraph n) (r v : V n) :
    G.Parent r r v ↔ G.adj r v := by
  constructor
  · exact And.left
  · intro e; exact ⟨e,by rw [(G.zero r r).mpr rfl,(G.one r v).mp e]⟩

theorem adjacent_root (D : RootedDeckIso G H) (r v : V n) :
    G.adj r v ↔ H.adj (D.roots r) (D.trees r v) := by
  have e := D.parent r r v
  rw [D.root r,root_parent G,root_parent H] at e
  exact e

theorem count_eq (D : RootedDeckIso G H) (r : V n) :
    G.internalCount r = H.internalCount (D.roots r) := by
  rw [internalCount,internalCount,boolCount_as_sum,boolCount_as_sum]
  calc
    _ = sumBy (List.finRange n) (fun v => if H.internalB (D.roots r) (D.trees r v) then 1 else 0) := by
      apply sumBy_congr
      intro v _
      by_cases it : G.Internal r v
      · rw [(G.internalB_true r v).mpr it,(H.internalB_true _ _).mpr ((D.internal r v).mp it)]
      · rw [(G.internalB_false r v).mpr it,(H.internalB_false _ _).mpr (fun i => it ((D.internal r v).mpr i))]
    _ = _ := sumBy_bij (D.trees r) (D.tree_inj r) (D.tree_surj r) (fun v => if H.internalB (D.roots r) v then 1 else 0)

theorem degree_eq (D : RootedDeckIso G H) (r : V n) : G.degree r = H.degree (D.roots r) := by
  unfold degree
  calc
    _ = sumBy (List.finRange n) (fun v => indicator (H.adj (D.roots r) (D.trees r v))) := by
      apply sumBy_congr
      intro v _
      exact congrArg indicator (propext (D.adjacent_root r v))
    _ = _ := sumBy_bij (D.trees r) (D.tree_inj r) (D.tree_surj r) (fun v => indicator (H.adj (D.roots r) v))

theorem leaf_eq (D : RootedDeckIso G H) (r : V n) : G.leafRootCount r = H.leafRootCount (D.roots r) := by
  unfold leafRootCount
  calc
    _ = sumBy (List.finRange n) (fun v => indicator (H.adj (D.roots r) (D.trees r v) ∧
          ¬ H.Internal (D.roots r) (D.trees r v))) := by
      apply sumBy_congr
      intro v _
      apply congrArg indicator
      exact propext (and_congr (D.adjacent_root r v) (not_congr (D.internal r v)))
    _ = _ := sumBy_bij (D.trees r) (D.tree_inj r) (D.tree_surj r) (fun v => indicator (H.adj (D.roots r) v ∧ ¬ H.Internal (D.roots r) v))

theorem noncomplete (D : RootedDeckIso G H) (nc : ∃ a b, a ≠ b ∧ ¬ G.adj a b) :
    ∃ a b, a ≠ b ∧ ¬ H.adj a b := by
  obtain ⟨a,b,ab,ne⟩ := nc
  refine ⟨D.roots a,D.trees a b,?_,fun e => ne ((D.adjacent_root a b).mpr e)⟩
  intro eq
  exact ab (D.tree_inj a ((D.root a).trans eq))

-- All ingredients of the visibility criterion are invariants of the
-- literal rooted bearing-tree deck, with no supplied vertex correspondence
-- beyond the separate tree isomorphisms.
def Visible (G : MetricGraph n) (m : Nat) : Prop :=
  (∃ a b, a ≠ b ∧ ¬ G.adj a b) ∧
  (∀ v, G.internalCount v = m ∨ G.internalCount v = m+1) ∧
  (sumBy (List.finRange n) G.leafRootCount = sumBy (List.finRange n) (G.upperDegree m)) ∧
  (List.finRange n).countP (fun v => decide (G.internalCount v = m)) = m

theorem visible_transfer (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) : Visible H m := by
  obtain ⟨nc,levels,mass,lower⟩ := vis
  refine ⟨D.noncomplete nc,?_,?_,?_⟩
  · intro v
    obtain ⟨r,er⟩ := D.roots_surj v
    rw [← er,← D.count_eq r]
    exact levels r
  · have e1 : sumBy (List.finRange n) G.leafRootCount = sumBy (List.finRange n) H.leafRootCount := by
      calc
        _ = sumBy (List.finRange n) (fun r => H.leafRootCount (D.roots r)) := by
          apply sumBy_congr; intro r _; exact D.leaf_eq r
        _ = _ := sumBy_bij D.roots D.roots_inj D.roots_surj _
    have e2 : sumBy (List.finRange n) (G.upperDegree m) = sumBy (List.finRange n) (H.upperDegree m) := by
      calc
        _ = sumBy (List.finRange n) (fun r => H.upperDegree m (D.roots r)) := by
          apply sumBy_congr; intro r _; simp [upperDegree,D.count_eq r,D.degree_eq r]
        _ = _ := sumBy_bij D.roots D.roots_inj D.roots_surj _
    omega
  · have e : (List.finRange n).countP (fun v => decide (G.internalCount v = m)) =
        (List.finRange n).countP (fun v => decide (H.internalCount v = m)) := by
      rw [boolCount_as_sum,boolCount_as_sum]
      calc
        _ = sumBy (List.finRange n) (fun v => if decide (H.internalCount (D.roots v) = m) then 1 else 0) := by
          apply sumBy_congr; intro r _; rw [D.count_eq r]
        _ = _ := sumBy_bij D.roots D.roots_inj D.roots_surj (fun v => if decide (H.internalCount v = m) then 1 else 0)
    omega

-- The intrinsic nonsimplicial core has the same rooted-deck relation
-- after pruning; this uses actual graph vertices and predecessor edges.
abbrev Core (G : MetricGraph n) := {v : V n // ¬ G.Simplicial v}

theorem core_roots_iff (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r : V n) :
    ¬ G.Simplicial r ↔ ¬ H.Simplicial (D.roots r) := by
  have visH := D.visible_transfer vis
  obtain ⟨nc,l,ma,_⟩ := vis
  obtain ⟨nc',l',ma',_⟩ := visH
  rw [G.upper_is_simplicial nc m l ma,H.upper_is_simplicial nc' m l' ma',D.count_eq r]

def coreRoots (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r : Core G) : Core H :=
  ⟨D.roots r.val,(D.core_roots_iff vis r.val).mp r.property⟩

theorem coreRoots_inj (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) :
    Function.Injective (D.coreRoots vis) := by
  intro a b eq
  apply Subtype.ext
  exact D.roots_inj (congrArg Subtype.val eq)

theorem coreRoots_surj (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) :
    Function.Surjective (D.coreRoots vis) := by
  intro b
  obtain ⟨a,e⟩ := D.roots_surj b.val
  have ca : ¬ G.Simplicial a := (D.core_roots_iff vis a).mpr (e.symm ▸ b.property)
  exact ⟨⟨a,ca⟩,Subtype.ext e⟩

theorem core_tree_iff (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m)
    (r : Core G) (v : V n) : ¬ G.Simplicial v ↔ ¬ H.Simplicial (D.trees r.val v) := by
  have visH := D.visible_transfer vis
  have cr := (D.core_roots_iff vis r.val).mp r.property
  obtain ⟨nc,l,ma,lc⟩ := vis
  obtain ⟨nc',l',ma',lc'⟩ := visH
  have ig := G.visible_internal nc m l ma lc r.val v
  have ih := H.visible_internal nc' m l' ma' lc' (D.roots r.val) (D.trees r.val v)
  have i := D.internal r.val v
  constructor
  · intro cv
    rcases ih.mp (i.mp (ig.mpr (Or.inl cv))) with c|e
    · exact c
    · simpa [e] using cr
  · intro cv
    rcases ig.mp (i.mpr (ih.mpr (Or.inl cv))) with c|e
    · exact c
    · simpa [e] using r.property

def coreTrees (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r v : Core G) : Core H :=
  ⟨D.trees r.val v.val,(D.core_tree_iff vis r v.val).mp v.property⟩

theorem coreTrees_inj (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r : Core G) :
    Function.Injective (D.coreTrees vis r) := by
  intro a b eq
  apply Subtype.ext
  exact D.tree_inj r.val (congrArg Subtype.val eq)

theorem coreTrees_surj (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r : Core G) :
    Function.Surjective (D.coreTrees vis r) := by
  intro b
  obtain ⟨a,e⟩ := D.tree_surj r.val b.val
  have ca : ¬ G.Simplicial a := (D.core_tree_iff vis r a).mpr (e.symm ▸ b.property)
  exact ⟨⟨a,ca⟩,Subtype.ext e⟩

theorem coreRoot_preserved (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r : Core G) :
    D.coreTrees vis r r = D.coreRoots vis r := Subtype.ext (D.root r.val)

theorem coreParent_preserved (D : RootedDeckIso G H) {m : Nat} (vis : Visible G m) (r u v : Core G) :
    G.Parent r.val u.val v.val ↔ H.Parent (D.coreRoots vis r).val (D.coreTrees vis r u).val (D.coreTrees vis r v).val :=
  D.parent r.val u.val v.val

#print axioms count_eq
#print axioms visible_transfer
#print axioms core_roots_iff
#print axioms coreTrees_surj
#print axioms coreRoot_preserved
#print axioms coreParent_preserved
end RootedDeckIso
end NonuniformFiber81.MetricGraph
