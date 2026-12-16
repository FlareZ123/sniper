import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace CactusDecomposition106

-- A block is supplied by its distinct vertices, in the cyclic order for a
-- cycle. There is no assumed root, attachment order, or incidence tree.
structure Block where
  vertices : List Nat
  nodup : vertices.Nodup
  size : 2 ≤ vertices.length
  deriving DecidableEq

def InBlocks (bs : List Block) (v : Nat) : Prop := ∃ b ∈ bs, v ∈ b.vertices

def Support (r : Nat) (bs : List Block) (v : Nat) : Prop := v=r ∨ InBlocks bs v

inductive Reach (bs : List Block) (r : Nat) : Nat → Prop where
  | refl : Reach bs r r
  | step {u v : Nat} (h : Reach bs r u) (b : Block) (hb : b ∈ bs)
      (hu : u ∈ b.vertices) (hv : v ∈ b.vertices) : Reach bs r v

def Connected (r : Nat) (bs : List Block) : Prop := ∀ v, Support r bs v → Reach bs r v

def Separated (bs : List Block) : Prop := ∀ b ∈ bs, ∀ u ∈ b.vertices, ∀ v ∈ b.vertices,
  Reach (bs.erase b) u v → u=v

theorem reach_mono {a b : List Block} (h : ∀ t ∈ a, t ∈ b) {r v : Nat} (hr : Reach a r v) : Reach b r v := by
  induction hr with
  | refl => exact .refl
  | step _ t ht hu hv ih => exact .step ih t (h t ht) hu hv

theorem reach_trans {bs : List Block} {a b c : Nat} (h : Reach bs a b) (g : Reach bs b c) : Reach bs a c := by
  induction g with
  | refl => exact h
  | step _ t ht hu hv ih => exact .step ih t ht hu hv

theorem reach_symm {bs : List Block} {a b : Nat} (h : Reach bs a b) : Reach bs b a := by
  induction h with
  | refl => exact .refl
  | step _ t ht hu hv ih => exact reach_trans (.step .refl t ht hv hu) ih

theorem reach_support {r v : Nat} {bs : List Block} (h : Reach bs r v) : Support r bs v := by
  cases h with
  | refl => exact Or.inl rfl
  | step _ b hb _ hv => exact Or.inr ⟨b,hb,hv⟩

theorem support_mono {a b : List Block} (h : ∀ t ∈ a, t ∈ b) {r v : Nat} (hr : Support r a v) : Support r b v := by
  rcases hr with hr|⟨t,ht,hv⟩
  · exact Or.inl hr
  · exact Or.inr ⟨t,h t ht,hv⟩

theorem support_cons (r : Nat) (b : Block) (bs : List Block) (v : Nat) :
  Support r (b::bs) v ↔ Support r bs v ∨ v ∈ b.vertices := by
  constructor
  · rintro (hr|⟨t,ht,hv⟩)
    · exact Or.inl (Or.inl hr)
    · simp only [List.mem_cons] at ht
      rcases ht with ht|ht
      · subst t; exact Or.inr hv
      · exact Or.inl (Or.inr ⟨t,ht,hv⟩)
  · rintro (hr|hv)
    · exact support_mono (fun t ht => List.mem_cons_of_mem _ ht) hr
    · exact Or.inr ⟨b,by simp,hv⟩

-- An attachment list is built from an isolated root. Each new block meets the
-- existing support in exactly one vertex, which is not assumed in Connected.
inductive Attached (r : Nat) : List Block → Prop where
  | root : Attached r []
  | add {bs : List Block} (h : Attached r bs) (b : Block) (a : Nat)
      (ha : Support r bs a) (hab : a ∈ b.vertices)
      (only : ∀ v, Support r bs v → v ∈ b.vertices → v=a) : Attached r (b::bs)

theorem attached_connected {r : Nat} {bs : List Block} (h : Attached r bs) : Connected r bs := by
  induction h with
  | root =>
    intro v hv
    rcases hv with he|⟨b,hb,_⟩
    · subst v; exact .refl
    · simp at hb
  | add h b a ha hab _ ih =>
    intro v hv
    rcases (support_cons r b _ v).mp hv with hv|hv
    · exact reach_mono (fun t ht => List.mem_cons_of_mem b ht) (ih v hv)
    · exact .step (reach_mono (fun t ht => List.mem_cons_of_mem b ht) (ih a ha)) b (by simp) hab hv

-- Finite graph-theoretic search: if not every block is visited, connectivity
-- guarantees an unvisited block with an existing vertex.
theorem frontier {r : Nat} {done todo : List Block} (hc : Connected r (done++todo))
    (ht : todo ≠ []) : ∃ b ∈ todo, ∃ a ∈ b.vertices, Support r done a := by
  classical
  apply Classical.byContradiction
  intro hn
  have disj : ∀ b ∈ todo, ∀ a ∈ b.vertices, ¬ Support r done a := by
    intro b hb a ha hv
    exact hn ⟨b,hb,a,ha,hv⟩
  have all : ∀ v, Reach (done++todo) r v → Support r done v := by
    intro v hv
    induction hv with
    | refl => exact Or.inl rfl
    | step _ b hb hu hv ih =>
      rcases List.mem_append.mp hb with hb|hb
      · exact Or.inr ⟨b,hb,hv⟩
      · exact False.elim (disj b hb _ hu ih)
  obtain ⟨b,bt,hbt⟩ := List.exists_cons_of_ne_nil ht
  subst todo
  have hn' : b.vertices ≠ [] := by intro hh; have := b.size; simp [hh] at this
  obtain ⟨a,at',hat⟩ := List.exists_cons_of_ne_nil hn'
  have ha : a ∈ b.vertices := by simp [hat]
  have hr := hc a (Or.inr ⟨b,by simp,ha⟩)
  exact disj b (by simp) a ha (all a hr)

-- All visited blocks are outside b, so two old vertices of b would violate
-- the defining separation condition.
theorem uniqueIntersection {r : Nat} {done all : List Block} {b : Block}
    (hc : Connected r done) (hs : Separated all) (hb : b ∈ all)
    (hsub : ∀ t ∈ done, t ∈ all.erase b)
    {u v : Nat} (hu : Support r done u) (hv : Support r done v)
    (hub : u ∈ b.vertices) (hvb : v ∈ b.vertices) : u=v := by
  apply hs b hb u hub v hvb
  exact reach_mono hsub (reach_trans (reach_symm (hc u hu)) (hc v hv))

-- Membership and connectivity only depend on the block multiset.
theorem support_perm {r v : Nat} {a b : List Block} (hp : a.Perm b) : Support r a v ↔ Support r b v :=
  ⟨support_mono (fun _ h => hp.mem_iff.mp h),support_mono (fun _ h => hp.mem_iff.mpr h)⟩

theorem connected_perm {r : Nat} {a b : List Block} (hp : a.Perm b) (hc : Connected r a) : Connected r b := by
  intro v hv
  exact reach_mono (fun _ h => hp.mem_iff.mp h) (hc v ((support_perm hp).mpr hv))

-- Finite induction removes one unused block at each step. The output is a
-- permutation of the original unordered list, not a smaller subgraph.
theorem attachmentOrder {r : Nat} {bs : List Block} (hn : bs.Nodup)
    (hc : Connected r bs) (hs : Separated bs) : ∃ order, order.Perm bs ∧ Attached r order := by
  have finish : ∀ n : Nat, ∀ done todo : List Block,
      todo.length = n → (done++todo).Perm bs → Attached r done →
      ∃ order, order.Perm bs ∧ Attached r order := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro done todo hlen hp ha
      by_cases hnil : todo=[]
      · subst todo
        exact ⟨done,by simpa using hp,ha⟩
      · obtain ⟨b,hb,a,hab,haold⟩ := frontier (connected_perm hp.symm hc) hnil
        have hnodup : (done++todo).Nodup := hp.nodup_iff.mpr hn
        have hdis : ∀ t ∈ done, t ≠ b := by
          intro t ht
          exact (List.nodup_append.mp hnodup).2.2 t ht b hb
        have hbAll : b ∈ bs := hp.mem_iff.mp (List.mem_append.mpr (Or.inr hb))
        have hsub : ∀ t ∈ done, t ∈ bs.erase b := by
          intro t ht
          exact (List.mem_erase_of_ne (hdis t ht)).mpr (hp.mem_iff.mp (List.mem_append.mpr (Or.inl ht)))
        have only : ∀ v, Support r done v → v ∈ b.vertices → v=a := by
          intro v hv hvb
          exact uniqueIntersection (attached_connected ha) hs hbAll hsub hv haold hvb hab
        have hnext : Attached r (b::done) := .add ha b a haold hab only
        have perm1 : (done++todo).Perm (done++b::todo.erase b) := (List.perm_cons_erase hb).append_left done
        have perm2 : (done++b::todo.erase b).Perm ((b::done)++todo.erase b) := List.perm_middle
        have hpnext := perm2.symm.trans (perm1.symm.trans hp)
        have hlt : (todo.erase b).length < n := by
          rw [List.length_erase_of_mem hb, ← hlen]
          have : 0 < todo.length := by cases todo <;> simp_all <;> omega
          omega
        exact ih _ hlt (b::done) (todo.erase b) rfl hpnext hnext
  exact finish bs.length [] bs rfl (by simp) .root

#print axioms attachmentOrder
end CactusDecomposition106
