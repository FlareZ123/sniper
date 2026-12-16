import OrdinaryCactus106
import CactusGraph64

namespace CactusOrdinary64
open CactusClosure2 CactusGraph64 CactusDecomposition106 RootedBlock106
open OrdinaryCactus106 hiding edge edge_comm
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The two sources use definitionally identical canonical undirected edges.
private theorem edge_eq (u v : Nat) : CactusGraph64.edge u v=OrdinaryCactus106.edge u v := rfl

def flatEdges (bs : List CactusDecomposition106.Block) : List CactusGraph64.Edge := bs.flatMap blockEdges
@[simp] theorem flat_nil : flatEdges []=[] := rfl
@[simp] theorem flat_cons (b : CactusDecomposition106.Block) (bs : List CactusDecomposition106.Block) :
    flatEdges (b::bs)=blockEdges b++flatEdges bs := rfl
@[simp] theorem flat_append (a b : List CactusDecomposition106.Block) :
    flatEdges (a++b)=flatEdges a++flatEdges b := by simp [flatEdges,List.flatMap_append]

theorem end_append (u : Nat) (xs ys : List Nat) : endAt u (xs++ys)=endAt (endAt u xs) ys := by
  induction xs generalizing u with
  | nil => rfl
  | cons a xs ih => exact ih a

theorem cycle_rotate (xs ys : List Nat) : (cycleEdges (xs++ys)).Perm (cycleEdges (ys++xs)) := by
  by_cases hx : xs=[]
  · subst xs; simp
  by_cases hy : ys=[]
  · subst ys; simp
  have ha : endAt 0 (xs++ys)=endAt 0 ys := (end_append _ _ _).trans (end_irrel _ _ _ hy)
  have hb : endAt 0 (ys++xs)=endAt 0 xs := (end_append _ _ _).trans (end_irrel _ _ _ hx)
  unfold cycleEdges
  rw [ha,hb,path_append,path_append,end_irrel (endAt 0 ys) 0 xs hx,end_irrel (endAt 0 xs) 0 ys hy]
  exact List.perm_append_comm

theorem block_rotate_cycle {b : CactusDecomposition106.Block} {r : Nat} {vs : List Nat}
    (ho : AtRoot b r vs) (hs : 3≤b.vertices.length) :
    (blockEdges b).Perm (cycleEdges (r::vs)) := by
  obtain ⟨pre,post,hp,hv⟩ := ho
  have hn : b.vertices.length≠2 := by omega
  rw [blockEdges,if_neg hn,hp,hv]
  exact cycle_rotate pre (r::post)

theorem block_rotate_bridge {b : CactusDecomposition106.Block} {r v : Nat}
    (ho : AtRoot b r [v]) : blockEdges b=[CactusGraph64.edge r v] := by
  obtain ⟨pre,post,hp,hv⟩ := ho
  have hlen : b.vertices.length=2 := by
    have H := congrArg List.length hv
    simp [hp] at H ⊢; omega
  rw [blockEdges,if_pos hlen,hp]
  cases post with
  | nil => simp at hv; subst pre; simp [lineEdges,pathEdges,edge_eq,OrdinaryCactus106.edge_comm]
  | cons a post =>
    have he : a=v ∧ post++pre=[] := by simpa using hv.symm
    obtain ⟨rfl,hh⟩ := he
    obtain ⟨rfl,rfl⟩ := List.append_eq_nil_iff.mp hh
    rfl

-- Permutations used to insert a connecting edge between two lists of blocks.
private theorem shuffle {A : Type} (a b c : List A) (e : A) :
    (b++c++e::a).Perm ((a++b)++e::c) := by
  calc
    (b++c++e::a).Perm (e::(b++c++a)) := List.perm_middle
    _ = e::((b++c)++a) := rfl
    _ |>.Perm (e::(a++(b++c))) := (List.perm_append_comm).cons e
    _ = e::((a++b)++c) := by simp [List.append_assoc]
    _ |>.Perm ((a++b)++e::c) := List.perm_middle.symm

private theorem cycle_shuffle {A : Type} (a b c : List A) (e f g : A) :
    (e::((b++c++f::a)++[g])).Perm ((g::f::c++[e])++(a++b)) := by
  -- A single cyclic permutation of the ports is immaterial to the edge multiset.
  calc
    (e::((b++c++f::a)++[g])).Perm (e::(((a++b)++f::c)++[g])) := ((shuffle a b c f).append_right [g]).cons e
    _ = [e]++(a++b)++(f::c++[g]) := by simp [List.append_assoc]
    _ |>.Perm ((f::c++[g])++([e]++(a++b))) := List.perm_append_comm
    _ = f::(c++g::e::(a++b)) := by simp [List.append_assoc]
    _ |>.Perm (f::g::(c++e::(a++b))) := (List.perm_middle).cons f
    _ |>.Perm (g::f::(c++e::(a++b))) := List.Perm.swap g f _
    _ = ((g::f::c++[e])++(a++b)) := by simp [List.append_assoc]

-- Existence in Prop, rather than eliminating a validity proof into Type.
def TReal (t : Tree) : Prop := ∃ d : Dec, ∃ g : Part,
  DShape d (root t) g ∧ (∀ v, v∈g.vs ↔ v∈verts t) ∧ g.es.Perm (flatEdges (blocks t))

inductive Ready : Children → Prop where
  | nil : Ready .nil
  | cons {t : Tree} {c : Children} (ht : TReal t) (hc : Ready c)
      (hd : RootedBlock106.Apart (verts t) (childVerts c)) : Ready (.cons t c)

def lastRoot (c : Children) : Nat := endAt 0 (roots c)
def headRoot (c : Children) : Nat := (roots c).headD 0

private theorem last_cons {t : Tree} {c : Children} (h : c≠.nil) : lastRoot (.cons t c)=lastRoot c := by
  unfold lastRoot; simp only [roots,endAt]
  apply end_irrel
  cases c <;> simp_all [roots]

private theorem head_in {c : Children} (h : c≠.nil) : headRoot c∈childVerts c := by
  cases c with
  | nil => contradiction
  | cons t c => exact List.mem_append_left _ (root_mem t)

private theorem last_in {c : Children} (h : c≠.nil) : lastRoot c∈childVerts c := by
  apply roots_in
  unfold lastRoot
  cases c with
  | nil => contradiction
  | cons t c => exact end_nonempty _ _ _

private theorem line_cons (t u : Tree) (c : Children) :
    lineEdges (roots (.cons t (.cons u c))) = CactusGraph64.edge (root u) (root t)::lineEdges (roots (.cons u c)) := by
  simp [roots,lineEdges,pathEdges,edge_eq,OrdinaryCactus106.edge_comm (root t) (root u)]

-- Traverse the tail first. The edge permutation is independent of traversal direction.
theorem ready_walk {c : Children} (h : Ready c) : ∀ l r, c≠.nil → l∉childVerts c → r∉childVerts c →
    ∃ w : Walk, ∃ g : Part, WShape w l (lastRoot c) (headRoot c) r g ∧
      (∀ v, v∈g.vs ↔ v∈childVerts c) ∧ g.es.Perm (flatEdges (childBlocks c)++lineEdges (roots c)) := by
  induction h with
  | nil => intro l r hn; contradiction
  | @cons t c ht hc hd ih =>
    intro l r hn hl hr
    obtain ⟨d,g,hs,hv,he⟩ := ht
    have hlG : l∉g.vs := fun hm => hl (List.mem_append_left _ ((hv l).mp hm))
    have hrG : r∉g.vs := fun hm => hr (List.mem_append_left _ ((hv r).mp hm))
    cases c with
    | nil =>
      refine ⟨.one d,g,?_,?_,?_⟩
      · exact ⟨rfl,hs,hlG,hrG⟩
      · intro v; simpa [childVerts] using hv v
      · simpa [childBlocks,roots,lineEdges,pathEdges] using he
    | cons u c =>
      have hn' : Children.cons u c≠.nil := by simp
      have hlC : l∉childVerts (.cons u c) := fun hm => hl (List.mem_append_right _ hm)
      have hrC : r∉childVerts (.cons u c) := fun hm => hr (List.mem_append_right _ hm)
      have htC : root t∉childVerts (.cons u c) := hd _ (root_mem t)
      obtain ⟨w,i,hw,hi,hei⟩ := ih l (root t) hn' hlC htC
      have hmid : headRoot (.cons u c)∉g.vs := fun hm => hd _ ((hv _).mp hm) (head_in hn')
      have ha : CactusGraph64.Apart i g := fun v hm hg => hd v ((hv v).mp hg) ((hi v).mp hm)
      refine ⟨.snoc w d,joinPart i g (headRoot (.cons u c)) (root t),?_,?_,?_⟩
      · rw [last_cons hn']
        exact ⟨headRoot (.cons u c),i,g,rfl,hw,hs,hmid,hrG,ha,hlG,fun hm => hrC ((hi _).mp hm)⟩
      · intro v; simp [joinPart,childVerts,hv,hi,or_comm]
      · change (i.es++CactusGraph64.edge (root u) (root t)::g.es).Perm _
        rw [childBlocks,flat_append,line_cons]
        exact (hei.append_cons _ he).trans (shuffle _ _ _ _)

-- Rotation of the original cycle is accounted for by a literal edge permutation.
theorem ready_block (b : CactusDecomposition106.Block) (r : Nat) (c : Children)
    (ho : AtRoot b r (roots c)) (hc : Ready c) (hout : r∉childVerts c) : TReal (.block r b c) := by
  have hs := b.size
  have hp := order_perm ho
  have hlen := hp.length_eq
  cases hc with
  | nil => simp [roots] at hlen; omega
  | @cons t c ht hc hd =>
    obtain ⟨d,g,hg,hvg,heg⟩ := ht
    have hrG : r∉g.vs := fun hm => hout (List.mem_append_left _ ((hvg r).mp hm))
    cases c with
    | nil =>
      have hb : blockEdges b=[CactusGraph64.edge r (root t)] := block_rotate_bridge ho
      refine ⟨.bridge d,bridgePart r (root t) g,⟨root t,g,rfl,hg,hrG⟩,?_,?_⟩
      · intro v; simp [bridgePart,verts,childVerts,hvg]
      · simpa [bridgePart,blocks,childBlocks,hb] using heg.cons (CactusGraph64.edge r (root t))
    | cons u c =>
      have hn : Children.cons u c≠.nil := by simp
      have hrC : r∉childVerts (.cons u c) := fun hm => hout (List.mem_append_right _ hm)
      obtain ⟨w,i,hi,hvi,hei⟩ := ready_walk hc r (root t) hn hrC (hd _ (root_mem t))
      have hmid : headRoot (.cons u c)∉g.vs := fun hm => hd _ ((hvg _).mp hm) (head_in hn)
      have ha : CactusGraph64.Apart i g := fun v hm hg => hd v ((hvg v).mp hg) ((hvi v).mp hm)
      let f := lastRoot (.cons u c)
      let m := headRoot (.cons u c)
      let z := root t
      refine ⟨.cycle w d,cyclePart (joinPart i g m z) r f z,⟨f,z,m,i,g,rfl,hi,hg,hmid,hrG,ha⟩,?_,?_⟩
      · intro v; simp [cyclePart,joinPart,verts,childVerts,hvg,hvi,or_left_comm,or_comm,or_assoc]
      · have hbsize : 3≤b.vertices.length := by simp [roots] at hlen; omega
        have hp' := block_rotate_cycle ho hbsize
        have hc' : cycleEdges (r::roots (.cons t (.cons u c))) =
            CactusGraph64.edge r f :: CactusGraph64.edge z r :: lineEdges (roots (.cons t (.cons u c))) := by
          unfold cycleEdges
          change pathEdges (endAt 0 (r::roots (.cons t (.cons u c)))) (r::roots (.cons t (.cons u c))) = _
          have hf : endAt 0 (r::roots (.cons t (.cons u c)))=f := by
            simp only [roots,endAt,f,lastRoot]
          rw [hf]
          simp [pathEdges,lineEdges,roots,edge_eq,OrdinaryCactus106.edge_comm f r,OrdinaryCactus106.edge_comm r z,z]
        -- The original cycle edge order may differ, but its edge multiset is identical.
        rw [hc',line_cons] at hp'
        change (CactusGraph64.edge r f :: ((i.es++CactusGraph64.edge m z::g.es)++[CactusGraph64.edge z r])).Perm _
        rw [blocks,flat_cons,childBlocks,flat_append]
        have h1 := ((hei.append_cons (CactusGraph64.edge m z) heg).append_right [CactusGraph64.edge z r]).cons (CactusGraph64.edge r f)
        -- The three cycle boundary ports and the internal path are exactly the rotated cycle.
        have h2 := cycle_shuffle (flatEdges (blocks t)) (flatEdges (childBlocks (.cons u c)))
          (lineEdges (roots (.cons u c))) (CactusGraph64.edge r f) (CactusGraph64.edge m z) (CactusGraph64.edge z r)
        -- Move the closing edge to the front of the rotated cycle list.
        have hp'' : (CactusGraph64.edge z r :: CactusGraph64.edge m z :: lineEdges (roots (.cons u c))++[CactusGraph64.edge r f]).Perm (blockEdges b) := by
          apply List.Perm.trans _ hp'.symm
          change (_::_::_++[_]).Perm (_::_::_::_)
          exact (List.perm_middle (a:=CactusGraph64.edge r f) (l₁:=CactusGraph64.edge z r::CactusGraph64.edge m z::lineEdges (roots (.cons u c))) (l₂:=[])).trans (by simp [m,z,headRoot,roots])
        exact h1.trans (h2.trans (hp''.append_right _))

theorem tree_real {t : Tree} (h : RootedBlock106.Valid t) : TReal t := by
  induction h using RootedBlock106.Valid.rec (motive_2 := fun c _ => Ready c) with
  | leaf r => exact ⟨.empty,leafPart r,rfl,by intro v; rfl,by rfl⟩
  | @join a b ha hb hr hm ia ib =>
    obtain ⟨d,g,hg,hvg,heg⟩ := ia
    obtain ⟨e,i,hi,hvi,hei⟩ := ib
    rw [←hr] at hi
    refine ⟨.merge d e,mergePart g i,⟨g,i,rfl,hg,hi,?_⟩,?_,?_⟩
    · intro v hv hw; exact hm v ((hvg v).mp hv) ((hvi v).mp hw)
    · intro v; simp [mergePart,verts,hvg,hvi]
    · simpa [mergePart,blocks] using heg.append hei
  | @block r b c ho hc hout ih => exact ready_block b r c ho ih hout
  | nil => exact .nil
  | cons ha hc hd ia ic => exact .cons ia ic hd

#print axioms tree_real

-- Edge multiplicity is not silently discarded: each original block is a
-- simple path/cycle, and the block partition has disjoint edge sets.
theorem path_nodup (u : Nat) (xs : List Nat) (h : (u::xs).Nodup) : (pathEdges u xs).Nodup := by
  induction xs generalizing u with
  | nil => simp [pathEdges]
  | cons a xs ih =>
    obtain ⟨hu,ht⟩ := List.nodup_cons.mp h
    apply List.nodup_cons.mpr
    refine ⟨?_,ih a ht⟩
    intro hm
    obtain ⟨h1,h2⟩ := path_mem_ends hm
    have H := (edge_ends u a u).mpr (Or.inl rfl)
    exact hu (H.elim (fun h => h.symm ▸ h1) (fun h => h.symm ▸ h2))

theorem cycle_nodup (vs : List Nat) (hn : vs.Nodup) (hs : 3≤vs.length) : (cycleEdges vs).Nodup := by
  cases vs with
  | nil => simp at hs
  | cons r vs =>
    cases vs with
    | nil => simp at hs
    | cons a xs =>
      have hx : xs≠[] := by intro h; subst xs; simp at hs
      let z := endAt a xs
      have hz : z∈xs := by cases xs with
        | nil => contradiction
        | cons b ys => exact end_nonempty a b ys
      have hnd := List.nodup_cons.mp hn
      have hnd' := List.nodup_cons.mp hnd.2
      have hza : z≠a := fun h => hnd'.1 (h ▸ hz)
      have hzr : z≠r := fun h => hnd.1 (List.mem_cons_of_mem _ (h ▸ hz))
      change (OrdinaryCactus106.edge z r::pathEdges r (a::xs)).Nodup
      apply List.nodup_cons.mpr
      refine ⟨?_,path_nodup r (a::xs) hn⟩
      intro hm
      rcases List.mem_cons.mp hm with he|he
      · have H := (edge_ends z r z).mpr (Or.inl rfl)
        rw [he] at H
        exact ((edge_ends r a z).mp H).elim hzr hza
      · obtain ⟨h1,h2⟩ := path_mem_ends he
        have H := (edge_ends z r r).mpr (Or.inr rfl)
        exact hnd.1 (H.elim (fun h => h.symm ▸ h1) (fun h => h.symm ▸ h2))

theorem block_nodup (b : CactusDecomposition106.Block) : (blockEdges b).Nodup := by
  unfold blockEdges
  split
  · cases h : b.vertices with
    | nil => simp [lineEdges]
    | cons u xs => exact path_nodup u xs (h ▸ b.nodup)
  · rename_i h
    exact cycle_nodup b.vertices b.nodup (by have := b.size; omega)

theorem flat_nodup {bs : List CactusDecomposition106.Block} (hn : bs.Nodup) (hd : DisjointBlocks bs) : (flatEdges bs).Nodup := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    obtain ⟨hb,hn'⟩ := List.nodup_cons.mp hn
    rw [flat_cons,List.nodup_append]
    refine ⟨block_nodup b,ih hn' (fun c hc d hd' hne => hd c (List.mem_cons_of_mem _ hc) d (List.mem_cons_of_mem _ hd') hne),?_⟩
    intro e he f hf h
    subst f
    obtain ⟨c,hc,hce⟩ := List.mem_flatMap.mp hf
    exact hd b (by simp) c (by simp [hc]) (fun h => hb (h.symm ▸ hc)) e he hce

theorem flat_perm_graph {bs : List CactusDecomposition106.Block} {G : List CactusGraph64.Edge}
    (hc : Covers bs G) (hn : bs.Nodup) (hd : DisjointBlocks bs) (hg : G.Nodup) : (flatEdges bs).Perm G := by
  apply (List.perm_ext_iff_of_nodup (flat_nodup hn hd) hg).mpr
  intro e; exact List.mem_flatMap.trans (hc e).symm

-- The endpoint-set formulation counts actual vertices, not occurrences of
-- the root in the decomposition. No block decomposition is assumed.
theorem ordinary_robust (C : CactusWord64.WordCertificate) (G : List CactusGraph64.Edge) (r : Nat)
    (hs : Simple G) (hc : Cactus G) (hconn : OConnected r G)
    (h3 : ∃ a b c : Nat, a≠b ∧ b≠c ∧ a≠c ∧
      (a=r ∨ Endpoint G a) ∧ (b=r ∨ Endpoint G b) ∧ (c=r ∨ Endpoint G c)) :
    ∃ f : CactusGraph64.Edge → Color, ∀ e∈G, robust (labelCount G f e.1) (labelCount G f e.2) := by
  obtain ⟨t,ht,hr,hcov,hn,hd,hgood,hv⟩ := ordinary_rooted_tree G r hs hc hconn
  obtain ⟨d,g,sh,he,hp⟩ := tree_real ht
  obtain ⟨a,b,c,hab,hbc,hac,ha,hb,hc'⟩ := h3
  have h3' : AtLeastThree g.vs := by
    exact ⟨a,b,c,(he a).mpr ((hv a).mpr ha),(he b).mpr ((hv b).mpr hb),(he c).mpr ((hv c).mpr hc'),hab,hac,hbc⟩
  exact literal_cactus C sh (hp.trans (flat_perm_graph hcov hn hd hs.1)) hs.1 h3'

#print axioms flat_perm_graph
#print axioms ordinary_robust
end CactusOrdinary64
