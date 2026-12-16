import CactusDecomposition106
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RootedBlock106
open CactusDecomposition106

mutual
  inductive Tree : Type where
    | leaf : Nat → Tree
    | join : Tree → Tree → Tree
    | block : Nat → Block → Children → Tree
  inductive Children : Type where
    | nil : Children
    | cons : Tree → Children → Children
end

def root : Tree → Nat
  | .leaf r => r
  | .join a _ => root a
  | .block r _ _ => r

def roots : Children → List Nat
  | .nil => []
  | .cons a c => root a :: roots c

mutual
  def verts : Tree → List Nat
    | .leaf r => [r]
    | .join a b => verts a ++ verts b
    | .block r _ c => r :: childVerts c
  def childVerts : Children → List Nat
    | .nil => []
    | .cons a c => verts a ++ childVerts c
end

mutual
  def blocks : Tree → List Block
    | .leaf _ => []
    | .join a b => blocks a ++ blocks b
    | .block _ b c => b :: childBlocks c
  def childBlocks : Children → List Block
    | .nil => []
    | .cons a c => blocks a ++ childBlocks c
end

def AtRoot (b : Block) (r : Nat) (vs : List Nat) : Prop :=
  ∃ pre post : List Nat, b.vertices = pre ++ r::post ∧ vs = post++pre

def Meet (a b : List Nat) (r : Nat) : Prop := ∀ v, v ∈ a → v ∈ b → v=r
def Apart (a b : List Nat) : Prop := ∀ v, v ∈ a → v ∉ b

mutual
  inductive Valid : Tree → Prop where
    | leaf (r : Nat) : Valid (.leaf r)
    | join {a b : Tree} (ha : Valid a) (hb : Valid b) (hroot : root a = root b)
        (hmeet : Meet (verts a) (verts b) (root a)) : Valid (.join a b)
    | block {r : Nat} {b : Block} {c : Children} (horder : AtRoot b r (roots c))
        (hc : CValid c) (hout : r ∉ childVerts c) : Valid (.block r b c)
  inductive CValid : Children → Prop where
    | nil : CValid .nil
    | cons {a : Tree} {c : Children} (ha : Valid a) (hc : CValid c)
        (hdis : Apart (verts a) (childVerts c)) : CValid (.cons a c)
end

theorem root_mem (t : Tree) : root t ∈ verts t := by
  induction t using Tree.rec (motive_2 := fun _ => True) with
  | leaf r => simp [root,verts]
  | join a b ih _ => exact List.mem_append.mpr (Or.inl ih)
  | block r b c _ => simp [root,verts]
  | nil => trivial
  | cons => trivial

theorem roots_in (c : Children) : ∀ v ∈ roots c, v ∈ childVerts c := by
  induction c using Children.rec (motive_1 := fun _ => True) with
  | nil => simp [roots]
  | cons a c _ ih =>
    intro v hv
    simp only [roots,List.mem_cons] at hv
    simp only [childVerts,List.mem_append]
    rcases hv with he|hv
    · subst v; exact Or.inl (root_mem a)
    · exact Or.inr (ih v hv)
  | leaf => trivial
  | join => trivial
  | block => trivial

theorem order_perm {b : Block} {r : Nat} {vs : List Nat} (h : AtRoot b r vs) : b.vertices.Perm (r::vs) := by
  obtain ⟨pre,post,hp,hv⟩ := h
  rw [hp,hv]
  exact List.perm_middle.trans ((List.perm_append_comm).cons r)

theorem order_mem {b : Block} {r v : Nat} {vs : List Nat} (h : AtRoot b r vs) :
  v ∈ b.vertices ↔ v=r ∨ v ∈ vs := by
  simpa using (order_perm h).mem_iff (a:=v)

theorem order_nodup {b : Block} {r : Nat} {vs : List Nat} (h : AtRoot b r vs) : r ∉ vs ∧ vs.Nodup := by
  have hn := (order_perm h).nodup_iff.mp b.nodup
  simpa using hn

-- A freshly attached block is represented by leaf decorations at its other
-- vertices in the original cyclic order, rotated to the attachment.
def leaves : List Nat → Children
  | [] => .nil
  | v::vs => .cons (.leaf v) (leaves vs)

theorem leaf_roots (vs : List Nat) : roots (leaves vs)=vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp [leaves,roots,root,ih]

theorem leaf_verts (vs : List Nat) : childVerts (leaves vs)=vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp [leaves,childVerts,verts,ih]

theorem leaf_blocks (vs : List Nat) : childBlocks (leaves vs)=[] := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp [leaves,childBlocks,blocks,ih]

theorem leaf_valid (vs : List Nat) (h : vs.Nodup) : CValid (leaves vs) := by
  induction vs with
  | nil => exact .nil
  | cons v vs ih =>
    simp only [List.nodup_cons] at h
    apply CValid.cons (.leaf v) (ih h.2)
    intro x hx
    have he : x=v := by simpa [verts] using hx
    simpa [he,leaf_verts] using h.1


theorem freshBlock (b : Block) (r : Nat) (hr : r ∈ b.vertices) :
    ∃ t, Valid t ∧ root t=r ∧ blocks t=[b] ∧ ∀ v, v ∈ verts t ↔ v ∈ b.vertices := by
  obtain ⟨pre,post,hp⟩ := List.append_of_mem hr
  let vs := post++pre
  have ho : AtRoot b r vs := ⟨pre,post,hp,rfl⟩
  have hn := order_nodup ho
  let t := Tree.block r b (leaves vs)
  refine ⟨t,?_,rfl,?_,?_⟩
  · apply Valid.block
    · rw [leaf_roots]; exact ho
    · exact leaf_valid _ hn.2
    · simpa [leaf_verts] using hn.1
  · simp [t,blocks,leaf_blocks]
  · intro v
    simp [t,verts,leaf_verts,order_mem ho]

#print axioms freshBlock

def InsertT (t : Tree) (b : Block) (a : Nat) : Prop :=
  a ∈ verts t → a ∈ b.vertices → Meet (verts t) b.vertices a →
  ∃ t', Valid t' ∧ root t'=root t ∧ (blocks t').Perm (b::blocks t) ∧
    ∀ v, v ∈ verts t' ↔ v ∈ verts t ∨ v ∈ b.vertices

def InsertC (c : Children) (b : Block) (a : Nat) : Prop :=
  a ∈ childVerts c → a ∈ b.vertices → Meet (childVerts c) b.vertices a →
  ∃ c', CValid c' ∧ roots c'=roots c ∧ (childBlocks c').Perm (b::childBlocks c) ∧
    ∀ v, v ∈ childVerts c' ↔ v ∈ childVerts c ∨ v ∈ b.vertices

theorem insertRoot {t : Tree} (ht : Valid t) {b : Block} {a : Nat}
    (hr : root t=a) (hb : a∈b.vertices) (hm : Meet (verts t) b.vertices a) :
    ∃ t', Valid t' ∧ root t'=root t ∧ (blocks t').Perm (b::blocks t) ∧
      ∀ v, v ∈ verts t' ↔ v ∈ verts t ∨ v ∈ b.vertices := by
  obtain ⟨s,hs,hrs,hbs,hvs⟩ := freshBlock b a hb
  refine ⟨.join t s, Valid.join ht hs (hr.trans hrs.symm) ?_,rfl,?_,?_⟩
  · intro v h1 h2
    exact (hm v h1 ((hvs v).mp h2)).trans hr.symm
  · simp only [blocks,hbs]
    simpa using (List.perm_middle (a:=b) (l₁:=blocks t) (l₂:=[]))
  · intro v
    simp only [verts,List.mem_append,hvs]

-- The two support gluing operations only require disjointness away from the
-- root.  These helper lemmas avoid reasoning about implementation order.
theorem newMeetL {x y z w : List Nat} {r a : Nat}
    (hm : Meet x y r) (ha : a ∉ y) (hb : Meet y w a)
    (hz : ∀ v, v ∈ z ↔ v ∈ x ∨ v ∈ w) : Meet z y r := by
  intro v hv hy
  rcases (hz v).mp hv with hx|hw
  · exact hm v hx hy
  · exact False.elim (ha ((hb v hy hw) ▸ hy))

theorem newApartL {x y z w : List Nat} {a : Nat}
    (hm : Apart x y) (ha : a ∉ y) (hb : Meet y w a)
    (hz : ∀ v, v ∈ z ↔ v ∈ x ∨ v ∈ w) : Apart z y := by
  intro v hv hy
  rcases (hz v).mp hv with hx|hw
  · exact hm v hx hy
  · exact ha ((hb v hy hw) ▸ hy)

theorem meet_symm {x y : List Nat} {r : Nat} (h : Meet x y r) : Meet y x r := by
  intro v hy hx; exact h v hx hy

theorem apart_symm {x y : List Nat} (h : Apart x y) : Apart y x := by
  intro v hy hx; exact h v hx hy

theorem insertTree {t : Tree} (ht : Valid t) (b : Block) (a : Nat) : InsertT t b a := by
  induction ht using Valid.rec (motive_2 := fun c _ => InsertC c b a) with
  | leaf r =>
    intro ha hb hm
    exact insertRoot (.leaf r) (by simpa [root,verts,eq_comm] using ha) hb hm
  | @join x y hx hy hr hmeet ihx ihy =>
    intro ha hb hm
    by_cases h : root x = a
    · exact insertRoot (.join hx hy hr hmeet) h hb hm
    simp only [verts,List.mem_append] at ha
    have mx : Meet (verts x) b.vertices a := fun v hv hB => hm v (List.mem_append.mpr (Or.inl hv)) hB
    have my : Meet (verts y) b.vertices a := fun v hv hB => hm v (List.mem_append.mpr (Or.inr hv)) hB
    rcases ha with hax|hay
    · have hny : a ∉ verts y := fun hay => h ((hmeet a hax hay).symm)
      obtain ⟨x',hx',hr',hp,hv⟩ := ihx hax hb mx
      refine ⟨.join x' y, .join hx' hy (hr'.trans hr) ?_,?_,?_,?_⟩
      · rw [hr']; exact newMeetL hmeet hny my hv
      · exact hr'
      · exact hp.append_right _
      · intro v; simp only [verts,List.mem_append,hv]; grind
    · have hnx : a ∉ verts x := fun hax => h ((hmeet a hax hay).symm)
      obtain ⟨y',hy',hr',hp,hv⟩ := ihy hay hb my
      refine ⟨.join x y', .join hx hy' (hr.trans hr'.symm) ?_,rfl,?_,?_⟩
      · exact meet_symm (newMeetL (meet_symm hmeet) hnx mx hv)
      · exact (hp.append_left _).trans List.perm_middle
      · intro v; simp only [verts,List.mem_append,hv]; grind
  | @block r old c ho hc hout ih =>
    intro ha hb hm
    by_cases hr : r=a
    · exact insertRoot (.block ho hc hout) hr hb hm
    have ha' : a ∈ childVerts c := by
      simp only [verts,List.mem_cons] at ha
      rcases ha with he|ha
      · exact False.elim (hr he.symm)
      · exact ha
    have mc : Meet (childVerts c) b.vertices a := fun v hv hB => hm v (List.mem_cons.mpr (Or.inr hv)) hB
    obtain ⟨c',hc',hroots,hp,hv⟩ := ih ha' hb mc
    refine ⟨.block r old c', .block (by rw [hroots]; exact ho) hc' ?_,rfl,?_,?_⟩
    · intro hr'
      rcases (hv r).mp hr' with hc|hb'
      · exact hout hc
      · exact hr (hm r (by simp [verts]) hb')
    · exact (hp.cons old).trans (List.Perm.swap _ _ _)
    · intro v; simp only [verts,List.mem_cons,hv]; grind
  | nil => simp [InsertC,childVerts]
  | @cons x c hx hc hdis ihx ihc =>
    intro ha hb hm
    simp only [childVerts,List.mem_append] at ha
    have mx : Meet (verts x) b.vertices a := fun v hv hB => hm v (List.mem_append.mpr (Or.inl hv)) hB
    have mc : Meet (childVerts c) b.vertices a := fun v hv hB => hm v (List.mem_append.mpr (Or.inr hv)) hB
    rcases ha with hax|hac
    · obtain ⟨x',hx',hr',hp,hv⟩ := ihx hax hb mx
      refine ⟨.cons x' c, .cons hx' hc (newApartL hdis (hdis a hax) mc hv),?_,?_,?_⟩
      · simp [roots,hr']
      · exact hp.append_right _
      · intro v; simp only [childVerts,List.mem_append,hv]; grind
    · obtain ⟨c',hc',hr',hp,hv⟩ := ihc hac hb mc
      refine ⟨.cons x c', .cons hx hc' (apart_symm (newApartL (apart_symm hdis) (fun h => hdis a h hac) mx hv)),?_,?_,?_⟩
      · simp [roots,hr']
      · exact (hp.append_left _).trans List.perm_middle
      · intro v; simp only [childVerts,List.mem_append,hv]; grind

#print axioms insertTree

theorem attachedTree {r : Nat} {bs : List Block} (ha : Attached r bs) :
    ∃ t, Valid t ∧ root t=r ∧ (blocks t).Perm bs ∧ ∀ v, v∈verts t ↔ Support r bs v := by
  induction ha with
  | root =>
    refine ⟨.leaf r,.leaf r,rfl,by simp [blocks],?_⟩
    intro v; simp [verts,Support,InBlocks]
  | @add bs ha b a hsa hba only ih =>
    obtain ⟨t,ht,hr,hp,hv⟩ := ih
    have ha' := (hv a).mpr hsa
    have hm : Meet (verts t) b.vertices a := fun v htv hb => only v ((hv v).mp htv) hb
    obtain ⟨t',ht',hr',hp',hv'⟩ := insertTree ht b a ha' hba hm
    refine ⟨t',ht',hr'.trans hr,hp'.trans (hp.cons b),?_⟩
    intro v; rw [hv',hv,support_cons]

-- Rooted shape, exact multiset of original blocks, exact support, and literal
-- cyclic order are all established, not assumed as part of connectivity.
theorem rootedBlockTree {r : Nat} {bs : List Block} (hn : bs.Nodup)
    (hc : Connected r bs) (hs : Separated bs) :
    ∃ t, Valid t ∧ root t=r ∧ (blocks t).Perm bs ∧ ∀ v, v∈verts t ↔ Support r bs v := by
  obtain ⟨order,hp,ha⟩ := attachmentOrder hn hc hs
  obtain ⟨t,ht,hr,hp',hv⟩ := attachedTree ha
  exact ⟨t,ht,hr,hp'.trans hp,fun v => (hv v).trans (support_perm hp)⟩

#print axioms rootedBlockTree
end RootedBlock106
