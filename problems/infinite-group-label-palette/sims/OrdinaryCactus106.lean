import CactusClosure2
import RootedBlock106
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace OrdinaryCactus106
open CactusDecomposition106

abbrev Edge := Nat × Nat

def edge (u v : Nat) : Edge := (min u v,max u v)
def Adj (E : List Edge) (u v : Nat) : Prop := edge u v ∈ E

theorem edge_comm (u v : Nat) : edge u v = edge v u := by simp [edge,Nat.min_comm,Nat.max_comm]
theorem edge_ends (u v x : Nat) : (x=(edge u v).1 ∨ x=(edge u v).2) ↔ x=u ∨ x=v := by
  by_cases h : u≤v
  · simp [edge,Nat.min_eq_left h,Nat.max_eq_right h]
  · have hh : v≤u := by omega
    simp [edge,Nat.min_eq_right hh,Nat.max_eq_left hh,or_comm]
theorem canonical (e : Edge) (h : e.1≤e.2) : edge e.1 e.2=e := by
  cases e; simp [edge,Nat.min_eq_left h,Nat.max_eq_right h]

def endAt : Nat → List Nat → Nat
  | u,[] => u
  | _,v::xs => endAt v xs

def pathEdges : Nat → List Nat → List Edge
  | _,[] => []
  | u,v::xs => edge u v :: pathEdges v xs

def Route (E : List Edge) (u : Nat) (xs : List Nat) (v : Nat) : Prop :=
  endAt u xs=v ∧ ∀ e∈pathEdges u xs,e∈E

def OReach (E : List Edge) (u v : Nat) : Prop := ∃ xs, Route E u xs v

def Endpoint (E : List Edge) (v : Nat) : Prop := ∃ e∈E,v=e.1 ∨ v=e.2

def OConnected (r : Nat) (E : List Edge) : Prop := ∀ v, Endpoint E v → OReach E r v

def Simple (E : List Edge) : Prop := E.Nodup ∧ ∀ e∈E,e.1<e.2

@[simp] theorem route_nil {E : List Edge} {u v : Nat} : Route E u [] v ↔ u=v := by simp [Route,endAt,pathEdges]
@[simp] theorem route_cons {E : List Edge} {u v w : Nat} {xs : List Nat} :
    Route E u (v::xs) w ↔ Adj E u v ∧ Route E v xs w := by
  simp only [Route,endAt,pathEdges,Adj,List.mem_cons]
  constructor
  · rintro ⟨h,hsub⟩
    exact ⟨hsub _ (Or.inl rfl),h,fun e he => hsub e (Or.inr he)⟩
  · rintro ⟨h,hw,hsub⟩
    refine ⟨hw,?_⟩
    intro e he
    rcases he with he|he
    · rwa [he]
    · exact hsub e he

theorem end_mem (u : Nat) (xs : List Nat) : endAt u xs ∈ u::xs := by
  induction xs generalizing u with
  | nil => simp [endAt]
  | cons v xs ih => exact List.mem_cons_of_mem u (ih v)

theorem end_nonempty (u v : Nat) (xs : List Nat) : endAt u (v::xs) ∈ v::xs := end_mem v xs

theorem end_irrel (u v : Nat) (xs : List Nat) (hn : xs≠[]) : endAt u xs=endAt v xs := by
  cases xs with
  | nil => contradiction
  | cons => rfl

theorem path_mem_ends {u : Nat} {xs : List Nat} {e : Edge} (he : e∈pathEdges u xs) :
    e.1∈u::xs ∧ e.2∈u::xs := by
  induction xs generalizing u with
  | nil => simp [pathEdges] at he
  | cons v xs ih =>
    simp only [pathEdges,List.mem_cons] at he
    rcases he with he|he
    · subst e
      have h1 := (edge_ends u v (edge u v).1).mp (Or.inl rfl)
      have h2 := (edge_ends u v (edge u v).2).mp (Or.inr rfl)
      exact ⟨by rcases h1 with h|h <;> simp [h],by rcases h2 with h|h <;> simp [h]⟩
    · obtain ⟨h1,h2⟩ := ih he
      exact ⟨List.mem_cons_of_mem _ h1,List.mem_cons_of_mem _ h2⟩

theorem route_mono {E F : List Edge} {u v : Nat} {xs : List Nat}
    (h : ∀ e∈E,e∈F) (hr : Route E u xs v) : Route F u xs v := ⟨hr.1,fun e he => h e (hr.2 e he)⟩

theorem route_append {E : List Edge} {u v w : Nat} {xs ys : List Nat}
    (h : Route E u xs v) (g : Route E v ys w) : Route E u (xs++ys) w := by
  induction xs generalizing u with
  | nil => have he := route_nil.mp h; subst v; exact g
  | cons a xs ih =>
    obtain ⟨ha,hx⟩ := route_cons.mp h
    exact route_cons.mpr ⟨ha,ih hx⟩

theorem path_append (u : Nat) (xs ys : List Nat) :
    pathEdges u (xs++ys)=pathEdges u xs++pathEdges (endAt u xs) ys := by
  induction xs generalizing u with
  | nil => rfl
  | cons a xs ih => simp [pathEdges,endAt,ih]

theorem oreach_trans {E : List Edge} {u v w : Nat} (h : OReach E u v) (g : OReach E v w) : OReach E u w := by
  obtain ⟨xs,hx⟩ := h; obtain ⟨ys,hy⟩ := g
  exact ⟨xs++ys,route_append hx hy⟩

theorem adj_route {E : List Edge} {u v : Nat} (h : Adj E u v) : Route E u [v] v := route_cons.mpr ⟨h,route_nil.mpr rfl⟩

theorem route_symm {E : List Edge} {u v : Nat} {xs : List Nat} (h : Route E u xs v) : OReach E v u := by
  induction xs generalizing u with
  | nil => have he := route_nil.mp h; subst v; exact ⟨[],route_nil.mpr rfl⟩
  | cons a xs ih =>
    obtain ⟨ha,hx⟩ := route_cons.mp h
    have hb : Adj E a u := by simpa only [Adj,edge_comm a u] using ha
    exact oreach_trans (ih hx) ⟨[u],adj_route hb⟩

theorem route_suffix {E : List Edge} {u v w : Nat} {xs : List Nat}
    (h : Route E u xs v) (hn : (u::xs).Nodup) (hw : w∈u::xs) :
    ∃ ys, Route E w ys v ∧ (w::ys).Nodup := by
  induction xs generalizing u with
  | nil =>
    have he : w=u := by simpa using hw
    subst w
    exact ⟨[],h,hn⟩
  | cons a xs ih =>
    rcases List.mem_cons.mp hw with he|hw
    · subst w; exact ⟨a::xs,h,hn⟩
    · exact ih (route_cons.mp h).2 (List.nodup_cons.mp hn).2 hw

theorem simple_route {E : List Edge} {u v : Nat} {xs : List Nat} (h : Route E u xs v) :
    ∃ ys, Route E u ys v ∧ (u::ys).Nodup := by
  induction xs generalizing u with
  | nil => exact ⟨[],h,by simp⟩
  | cons a xs ih =>
    obtain ⟨ha,hx⟩ := route_cons.mp h
    obtain ⟨ys,hy,hn⟩ := ih hx
    by_cases hm : u∈a::ys
    · exact route_suffix hy hn hm
    · exact ⟨a::ys,route_cons.mpr ⟨ha,hy⟩,List.nodup_cons.mpr ⟨hm,hn⟩⟩

-- If the route ends in B, its first visit to B after the initial vertex
-- has an interior wholly outside B. The returned list is a prefix.

theorem firstHit {E : List Edge} {B : List Nat} {u v : Nat} {xs : List Nat}
    (h : Route E u xs v) (hv : v∈B) (hn : xs≠[]) :
    ∃ p w tail, xs=p++w::tail ∧ w∈B ∧ (∀ x∈p,x∉B) ∧ Route E u (p++[w]) w := by
  induction xs generalizing u with
  | nil => contradiction
  | cons a xs ih =>
    obtain ⟨ha,ht⟩ := route_cons.mp h
    by_cases hB : a∈B
    · exact ⟨[],a,xs,rfl,hB,by simp,adj_route ha⟩
    · have hn' : xs≠[] := by
        intro he; subst xs
        have he' := route_nil.mp ht
        exact hB (he' ▸ hv)
      obtain ⟨p,w,tail,he,hw,hp,hr⟩ := ih ht hn'
      refine ⟨a::p,w,tail,by simp [he],hw,?_,route_cons.mpr ⟨ha,hr⟩⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl|hx
      · exact hB
      · exact hp x hx

def lineEdges : List Nat → List Edge
  | [] => []
  | u::xs => pathEdges u xs

def cycleEdges (vs : List Nat) : List Edge := pathEdges (endAt 0 vs) vs

def blockEdges (b : Block) : List Edge := if b.vertices.length=2 then lineEdges b.vertices else cycleEdges b.vertices

def IsCycle (G : List Edge) (b : Block) : Prop := 3≤b.vertices.length ∧ ∀ e∈blockEdges b,e∈G

def Cactus (G : List Edge) : Prop := ∀ b c, IsCycle G b → IsCycle G c →
  (∃ e∈blockEdges b,e∈blockEdges c) → ∀ e,e∈blockEdges b ↔ e∈blockEdges c

def GoodBlock (G : List Edge) (b : Block) : Prop := (∀ e∈blockEdges b,e∈G) ∧
  (b.vertices.length=2 → ∀ c, IsCycle G c → ∀ e∈blockEdges b,e∉blockEdges c)

theorem line_sub_block (b : Block) : ∀ e∈lineEdges b.vertices,e∈blockEdges b := by
  intro e he
  unfold blockEdges
  split
  · exact he
  · cases h : b.vertices with
    | nil => simp [h,lineEdges] at he
    | cons a as =>
      simp only [cycleEdges,pathEdges,List.mem_cons]
      exact Or.inr (by simpa [h,lineEdges] using he)

theorem block_ends (b : Block) {e : Edge} (he : e∈blockEdges b) : e.1∈b.vertices ∧ e.2∈b.vertices := by
  unfold blockEdges at he
  split at he
  · cases h : b.vertices with
    | nil => simp [h,lineEdges] at he
    | cons a as => exact path_mem_ends (by simpa [h,lineEdges] using he)
  · have hn : b.vertices≠[] := by intro h; have hs := b.size; simp [h] at hs
    have hl : endAt 0 b.vertices∈b.vertices := by
      cases h : b.vertices with
      | nil => contradiction
      | cons a as => exact end_nonempty 0 a as
    obtain ⟨h1,h2⟩ := path_mem_ends he
    simp only [List.mem_cons] at h1 h2
    exact ⟨h1.elim (fun h => h ▸ hl) id,h2.elim (fun h => h ▸ hl) id⟩

theorem reach_head (u : Nat) (xs : List Nat) {v : Nat} (hv : v∈u::xs) : OReach (pathEdges u xs) u v := by
  induction xs generalizing u with
  | nil => have he : v=u := by simpa using hv
           subst v; exact ⟨[],route_nil.mpr rfl⟩
  | cons a xs ih =>
    rcases List.mem_cons.mp hv with rfl|hv
    · exact ⟨[],route_nil.mpr rfl⟩
    · obtain ⟨ys,hy⟩ := ih a hv
      refine ⟨a::ys,route_cons.mpr ⟨?_,?_⟩⟩
      · simp [Adj,pathEdges]
      · exact route_mono (fun e he => List.mem_cons_of_mem _ he) hy

theorem block_reach (b : Block) {u v : Nat} (hu : u∈b.vertices) (hv : v∈b.vertices) : OReach (blockEdges b) u v := by
  cases h : b.vertices with
  | nil => simp [h] at hu
  | cons a xs =>
    obtain ⟨p,hp⟩ := reach_head a xs (by simpa [h] using hu)
    obtain ⟨q,hq⟩ := reach_head a xs (by simpa [h] using hv)
    have sub : ∀ e∈pathEdges a xs,e∈blockEdges b := by
      intro e he; exact line_sub_block b e (by simpa [h,lineEdges] using he)
    exact oreach_trans (route_symm (route_mono sub hp)) ⟨q,route_mono sub hq⟩

theorem vertex_incident_line (a b : Nat) (xs : List Nat) {v : Nat} (hv : v∈a::b::xs) :
    ∃ e∈pathEdges a (b::xs),v=e.1 ∨ v=e.2 := by
  induction xs generalizing a b with
  | nil => exact ⟨edge a b,by simp [pathEdges],(edge_ends a b v).mpr (by simpa using hv)⟩
  | cons c xs ih =>
    rcases List.mem_cons.mp hv with rfl|hv
    · exact ⟨edge v b,by simp [pathEdges],(edge_ends v b v).mpr (Or.inl rfl)⟩
    · obtain ⟨e,he,hv⟩ := ih b c hv
      exact ⟨e,List.mem_cons_of_mem _ he,hv⟩

theorem vertex_incident (b : Block) {v : Nat} (hv : v∈b.vertices) : Endpoint (blockEdges b) v := by
  have hs := b.size
  cases h : b.vertices with
  | nil => simp [h] at hs
  | cons a xs =>
    cases xs with
    | nil => simp [h] at hs
    | cons c xs =>
      obtain ⟨e,he,hv⟩ := vertex_incident_line a c xs (by simpa [h] using hv)
      exact ⟨e,line_sub_block b e (by simpa [h,lineEdges] using he),hv⟩

theorem block_nonempty (b : Block) : ∃ e,e∈blockEdges b := by
  have hs := b.size
  cases h : b.vertices with
  | nil => simp [h] at hs
  | cons a xs =>
    cases xs with
    | nil => simp [h] at hs
    | cons c xs => exact ⟨edge a c,line_sub_block b _ (by simp [h,lineEdges,pathEdges])⟩

theorem route_vertices {E : List Edge} {B : List Nat} {u v : Nat} {xs : List Nat}
    (h : Route E u xs v) (hu : u∈B) (hE : ∀ e∈E,e.1∈B ∧ e.2∈B) : ∀ x∈xs,x∈B := by
  induction xs generalizing u with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨ha,ht⟩ := route_cons.mp h
    have hb : a∈B := by
      obtain ⟨h1,h2⟩ := hE _ ha
      rcases (edge_ends u a a).mpr (Or.inr rfl) with he|he
      · rwa [he]
      · rwa [he]
    intro x hx
    rcases List.mem_cons.mp hx with rfl|hx
    · exact hb
    · exact ih ht hb x hx

theorem path_length (u : Nat) (xs : List Nat) : (pathEdges u xs).length=xs.length := by
  induction xs generalizing u with
  | nil => rfl
  | cons a xs ih => simp [pathEdges,ih]

def Outside (G : List Edge) (b : Block) : List Edge := G.filter (fun e => !(blockEdges b).contains e)

theorem outside_mem {G : List Edge} {b : Block} {e : Edge} :
    e∈Outside G b ↔ e∈G ∧ e∉blockEdges b := by simp [Outside]

-- A path avoiding the edges of a bridge or cycle cannot connect two
-- distinct vertices of that block. This follows solely from the usual
-- edge-disjoint-simple-cycles definition of a cactus.
theorem no_outer_reach {G : List Edge} {b : Block} (hc : Cactus G) (hb : GoodBlock G b)
    {u v : Nat} (hu : u∈b.vertices) (hv : v∈b.vertices) (hr : OReach (Outside G b) u v) : u=v := by
  apply Classical.byContradiction
  intro hne
  obtain ⟨xs,hx⟩ := hr
  obtain ⟨xs,hx,hnd⟩ := simple_route hx
  have hn : xs≠[] := by intro h; subst xs; exact hne (route_nil.mp hx)
  obtain ⟨p,w,tail,he,hw,hp,hout⟩ := firstHit hx hv hn
  have hnd' : (u::(p++[w])).Nodup := by
    rw [he] at hnd
    have hh : u::(p++w::tail)=(u::(p++[w]))++tail := by simp [List.append_assoc]
    rw [hh] at hnd
    exact (List.nodup_append.mp hnd).1
  have hwu : w≠u := by
    intro h; subst w
    exact (List.nodup_cons.mp hnd').1 (by simp)
  obtain ⟨ys,hy⟩ := block_reach b hw hu
  obtain ⟨ys,hy,hynd⟩ := simple_route hy
  have hyn : ys≠[] := by intro h; subst ys; exact hwu (route_nil.mp hy)
  have hys := route_vertices hy hw (fun e he => block_ends b he)
  have hcycleN : ((p++[w])++ys).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨(List.nodup_cons.mp hnd').2,(List.nodup_cons.mp hynd).2,?_⟩
    intro a ha d hb' heq
    subst d
    rcases List.mem_append.mp ha with ha|ha
    · exact hp a ha (hys a hb')
    · have h : a=w := by simpa using ha
      subst a; exact (List.nodup_cons.mp hynd).1 hb'
  have hlen : 3≤((p++[w])++ys).length := by
    cases p with
    | cons a p => have h : 0<ys.length := List.length_pos_iff.mpr hyn; simp; omega
    | nil =>
      cases ys with
      | nil => contradiction
      | cons a ys =>
        cases ys with
        | cons d ys => simp
        | nil =>
          have hau : a=u := route_nil.mp (route_cons.mp hy).2
          subst a
          have he' : edge u w∈Outside G b := (route_cons.mp hout).1
          have he'' : edge w u∈blockEdges b := (route_cons.mp hy).1
          exact False.elim ((outside_mem.mp he').2 (by simpa [edge_comm w u] using he''))
  let c : Block := ⟨(p++[w])++ys,hcycleN,by omega⟩
  have houtG := route_mono (fun e he => (outside_mem.mp he).1) hout
  have hinG := route_mono hb.1 hy
  have hcg := route_append houtG hinG
  have hcc : blockEdges c=pathEdges u (p++[w])++pathEdges w ys := by
    have hne2 : c.vertices.length≠2 := by change ((p++[w])++ys).length≠2; omega
    have hnotnil : c.vertices≠[] := by simp [c]
    have he' : endAt 0 c.vertices=u := (end_irrel 0 u _ hnotnil).trans hcg.1
    simp only [blockEdges,hne2,ite_false,cycleEdges,he']
    change pathEdges u ((p++[w])++ys)=_
    rw [path_append,hout.1]
  have hcyc : IsCycle G c := ⟨hlen,by
    intro e he
    rw [hcc] at he
    exact (List.mem_append.mp he).elim (houtG.2 e) (hinG.2 e)⟩
  have hinE : ∃ e,e∈pathEdges w ys := by
    cases ys with
    | nil => contradiction
    | cons a ys => exact ⟨edge w a,by simp [pathEdges]⟩
  have houtE : ∃ e,e∈pathEdges u (p++[w]) := by
    cases p with
    | nil => exact ⟨edge u w,by simp [pathEdges]⟩
    | cons a p => exact ⟨edge u a,by simp [pathEdges]⟩
  obtain ⟨e,he⟩ := hinE
  obtain ⟨f,hf⟩ := houtE
  have hbe := hy.2 e he
  have hce : e∈blockEdges c := by rw [hcc]; exact List.mem_append_right _ he
  have hcf : f∈blockEdges c := by rw [hcc]; exact List.mem_append_left _ hf
  by_cases htwo : b.vertices.length=2
  · exact hb.2 htwo c hcyc e hbe hce
  · have hbcyc : IsCycle G b := ⟨by have hs:=b.size; omega,hb.1⟩
    have hall := hc b c hbcyc hcyc ⟨e,hbe,hce⟩ f
    exact (outside_mem.mp (hout.2 f hf)).2 (hall.mpr hcf)

def Covers (bs : List Block) (E : List Edge) : Prop := ∀ e, e∈E ↔ ∃ b∈bs,e∈blockEdges b

def DisjointBlocks (bs : List Block) : Prop := ∀ b∈bs, ∀ c∈bs,b≠c → ∀ e∈blockEdges b,e∉blockEdges c

def CycleClosed (G E : List Edge) : Prop := ∀ b, IsCycle G b →
  (∃ e∈blockEdges b,e∈E) → ∀ e∈blockEdges b,e∈E

theorem chooseBlock {G E : List Edge} {e : Edge} (hs : Simple G) (hsub : ∀ f∈E,f∈G)
    (hcl : CycleClosed G E) (he : e∈E) :
    ∃ b, GoodBlock G b ∧ e∈blockEdges b ∧ ∀ f∈blockEdges b,f∈E := by
  classical
  by_cases h : ∃ b, IsCycle G b ∧ e∈blockEdges b
  · obtain ⟨b,hb,he'⟩ := h
    exact ⟨b,⟨hb.2,by intro h; have h3:=hb.1; omega⟩,he',hcl b hb ⟨e,he',he⟩⟩
  · have hlt : e.1<e.2 := hs.2 e (hsub e he)
    let b : Block := ⟨[e.1,e.2],by simp [Nat.ne_of_lt hlt],by simp⟩
    have hb : blockEdges b=[e] := by simp [blockEdges,b,lineEdges,pathEdges,canonical e (Nat.le_of_lt hlt)]
    refine ⟨b,⟨?_,?_⟩,by simp [hb],?_⟩
    · intro f hf; rw [hb] at hf; have heq : f=e := by simpa using hf
      subst f; exact hsub e he
    · intro _ c hc f hf hfc
      rw [hb] at hf
      have heq : f=e := by simpa using hf
      subst f; exact h ⟨c,hc,hfc⟩
    · intro f hf; rw [hb] at hf; have heq : f=e := by simpa using hf
      subst f; exact he

theorem remaining_closed {G E : List Edge} {b : Block} (hc : Cactus G) (hb : GoodBlock G b)
    (hcl : CycleClosed G E) : CycleClosed G (Outside E b) := by
  intro c hcy ⟨e,he,her⟩ f hf
  have he' := outside_mem.mp her
  refine outside_mem.mpr ⟨hcl c hcy ⟨e,he,he'.1⟩ f hf,?_⟩
  intro hfb
  by_cases h : b.vertices.length=2
  · exact hb.2 h c hcy f hfb hf
  · have hb' : IsCycle G b := ⟨by have hs:=b.size; omega,hb.1⟩
    exact he'.2 ((hc b c hb' hcy ⟨f,hfb,hf⟩ e).mpr he)

theorem outside_length_lt {E : List Edge} {b : Block} {e : Edge} (he : e∈E) (hb : e∈blockEdges b) :
    (Outside E b).length<E.length := by
  induction E with
  | nil => simp at he
  | cons a E ih =>
    rcases List.mem_cons.mp he with he|he
    · subst a
      have hh : Outside (e::E) b=Outside E b := by simp [Outside,hb]
      rw [hh]
      exact Nat.lt_succ_of_le (List.length_filter_le _ E)
    · have h := ih he
      by_cases ha : a∈blockEdges b
      · have hh : Outside (a::E) b=Outside E b := by simp [Outside,ha]
        rw [hh]; exact Nat.lt_succ_of_lt h
      · have hh : Outside (a::E) b=a::Outside E b := by simp [Outside,ha]
        rw [hh]; exact Nat.succ_lt_succ h

-- All edges are partitioned into their unique cycle or singleton noncycle
-- edge. Finite induction removes one whole block, preserving cycle closure.
theorem partition_aux (G : List Edge) (hs : Simple G) (hc : Cactus G) (E : List Edge)
    (hsub : ∀ e∈E,e∈G) (hcl : CycleClosed G E) :
    ∃ bs, bs.Nodup ∧ Covers bs E ∧ DisjointBlocks bs ∧ ∀ b∈bs,GoodBlock G b := by
  classical
  induction hN : E.length using Nat.strongRecOn generalizing E with
  | ind n ih =>
    by_cases hnil : E=[]
    · subst E; exact ⟨[],by simp,by simp [Covers],by simp [DisjointBlocks],by simp⟩
    · obtain ⟨e,he⟩ : ∃ e,e∈E := by cases E with
      | nil => contradiction
      | cons a E => exact ⟨a,by simp⟩
      obtain ⟨b,hb,heb,hbsub⟩ := chooseBlock hs hsub hcl he
      let F := Outside E b
      have hlt : F.length<n := by rw [←hN]; exact outside_length_lt he heb
      obtain ⟨bs,hn,hcov,hdis,hgood⟩ := ih F.length hlt F (fun e he => hsub e (outside_mem.mp he).1)
        (remaining_closed hc hb hcl) rfl
      have hnot : b∉bs := by
        intro h
        have he' := (hcov e).mpr ⟨b,h,heb⟩
        exact (outside_mem.mp he').2 heb
      refine ⟨b::bs,List.nodup_cons.mpr ⟨hnot,hn⟩,?_,?_,?_⟩
      · intro f
        constructor
        · intro hf
          by_cases hfb : f∈blockEdges b
          · exact ⟨b,by simp,hfb⟩
          · obtain ⟨c,hc',hfc⟩ := (hcov f).mp (outside_mem.mpr ⟨hf,hfb⟩)
            exact ⟨c,List.mem_cons_of_mem _ hc',hfc⟩
        · rintro ⟨c,hc',hfc⟩
          rcases List.mem_cons.mp hc' with rfl|hc'
          · exact hbsub f hfc
          · exact (outside_mem.mp ((hcov f).mpr ⟨c,hc',hfc⟩)).1
      · intro c hc' d hd hne f hf hfd
        rcases List.mem_cons.mp hc' with rfl|hc'
        · rcases List.mem_cons.mp hd with rfl|hd
          · exact hne rfl
          · exact (outside_mem.mp ((hcov f).mpr ⟨d,hd,hfd⟩)).2 hf
        · rcases List.mem_cons.mp hd with heq|hd
          · have hfd' : f∈blockEdges b := heq ▸ hfd
            exact (outside_mem.mp ((hcov f).mpr ⟨c,hc',hf⟩)).2 hfd'
          · exact hdis c hc' d hd hne f hf hfd
      · intro c hc'
        rcases List.mem_cons.mp hc' with rfl|hc'
        · exact hb
        · exact hgood c hc'

theorem partition (G : List Edge) (hs : Simple G) (hc : Cactus G) :
    ∃ bs, bs.Nodup ∧ Covers bs G ∧ DisjointBlocks bs ∧ ∀ b∈bs,GoodBlock G b :=
  partition_aux G hs hc G (fun _ h => h) (fun _ hb _ => hb.2)

theorem route_to_blocks {bs : List Block} {G : List Edge} {u v : Nat} {xs : List Nat}
    (hc : Covers bs G) (hr : Route G u xs v) : Reach bs u v := by
  induction xs generalizing u with
  | nil => have he := route_nil.mp hr; subst v; exact .refl
  | cons a xs ih =>
    obtain ⟨ha,ht⟩ := route_cons.mp hr
    obtain ⟨b,hb,he⟩ := (hc (edge u a)).mp ha
    obtain ⟨h1,h2⟩ := block_ends b he
    have hu : u∈b.vertices := by
      rcases (edge_ends u a u).mpr (Or.inl rfl) with he|he <;> rwa [he]
    have hv : a∈b.vertices := by
      rcases (edge_ends u a a).mpr (Or.inr rfl) with he|he <;> rwa [he]
    exact reach_trans (.step .refl b hb hu hv) (ih ht)

theorem partition_connected {r : Nat} {G : List Edge} {bs : List Block}
    (hc : OConnected r G) (hcov : Covers bs G) : Connected r bs := by
  intro v hv
  rcases hv with rfl|⟨b,hb,hv⟩
  · exact .refl
  · obtain ⟨e,he,hv⟩ := vertex_incident b hv
    obtain ⟨xs,hx⟩ := hc v ⟨e,(hcov e).mpr ⟨b,hb,he⟩,hv⟩
    exact route_to_blocks hcov hx

theorem outside_block_route {bs : List Block} {G : List Edge} {b : Block}
    (hn : bs.Nodup) (hb : b∈bs) (hd : DisjointBlocks bs) (hc : Covers bs G)
    {u v : Nat} (hr : Reach (bs.erase b) u v) : OReach (Outside G b) u v := by
  induction hr with
  | refl => exact ⟨[],route_nil.mpr rfl⟩
  | step _ c hm hu hv ih =>
    obtain ⟨hne,hmc⟩ := hn.mem_erase_iff.mp hm
    obtain ⟨ys,hy⟩ := block_reach c hu hv
    exact oreach_trans ih ⟨ys,route_mono (fun e he => outside_mem.mpr
      ⟨(hc e).mpr ⟨c,hmc,he⟩,hd c hmc b hb hne e he⟩) hy⟩

theorem partition_separated {bs : List Block} {G : List Edge}
    (hn : bs.Nodup) (hd : DisjointBlocks bs) (hc : Covers bs G)
    (hca : Cactus G) (hg : ∀ b∈bs,GoodBlock G b) : Separated bs := by
  intro b hb u hu v hv hr
  exact no_outer_reach hca (hg b hb) hu hv (outside_block_route hn hb hd hc hr)

theorem support_endpoint {G : List Edge} {bs : List Block} (hc : Covers bs G) (r v : Nat) :
    Support r bs v ↔ v=r ∨ Endpoint G v := by
  constructor
  · rintro (he|⟨b,hb,hv⟩)
    · exact Or.inl he
    · obtain ⟨e,he,hv⟩ := vertex_incident b hv
      exact Or.inr ⟨e,(hc e).mpr ⟨b,hb,he⟩,hv⟩
  · rintro (he|⟨e,he,hv⟩)
    · exact Or.inl he
    · obtain ⟨b,hb,hbe⟩ := (hc e).mp he
      obtain ⟨h1,h2⟩ := block_ends b hbe
      exact Or.inr ⟨b,hb,hv.elim (fun h => h ▸ h1) (fun h => h ▸ h2)⟩

-- Literal edge-list graph, no block partition or root order in the hypotheses.
-- The output is a valid rooted block tree preserving all original edges and
-- vertices, with bridge/cycle blocks disjoint in edges and cyclic order intact.
theorem ordinary_rooted_tree (G : List Edge) (r : Nat) (hs : Simple G) (hc : Cactus G)
    (hconn : OConnected r G) :
    ∃ t : RootedBlock106.Tree, RootedBlock106.Valid t ∧ RootedBlock106.root t=r ∧
      Covers (RootedBlock106.blocks t) G ∧ (RootedBlock106.blocks t).Nodup ∧
      DisjointBlocks (RootedBlock106.blocks t) ∧
      (∀ b∈RootedBlock106.blocks t,GoodBlock G b) ∧
      ∀ v, v∈RootedBlock106.verts t ↔ v=r ∨ Endpoint G v := by
  obtain ⟨bs,hn,hcov,hd,hg⟩ := partition G hs hc
  obtain ⟨t,ht,hr,hperm,hv⟩ := RootedBlock106.rootedBlockTree hn
    (partition_connected hconn hcov) (partition_separated hn hd hcov hc hg)
  refine ⟨t,ht,hr,?_,hperm.nodup_iff.mpr hn,?_,?_,?_⟩
  · intro e
    rw [hcov e]
    constructor
    · rintro ⟨b,hb,he⟩; exact ⟨b,hperm.mem_iff.mpr hb,he⟩
    · rintro ⟨b,hb,he⟩; exact ⟨b,hperm.mem_iff.mp hb,he⟩
  · intro b hb c hc' hne e he
    exact hd b (hperm.mem_iff.mp hb) c (hperm.mem_iff.mp hc') hne e he
  · intro b hb; exact hg b (hperm.mem_iff.mp hb)
  · intro v; exact (hv v).trans (support_endpoint hcov r v)

#print axioms no_outer_reach
#print axioms partition
#print axioms ordinary_rooted_tree
end OrdinaryCactus106


-- Adapter from the ordinary, vertex-labelled rooted block tree to the
-- append-only grammar consumed by CactusClosure2.  A binary join is flattened
-- by concatenating its two append sequences; a cycle is traversed in reverse
-- cyclic order so its first child is the final (root-closing) decoration.
namespace OrdinaryCactusA2Adapter52

open CactusDecomposition106
open RootedBlock106

structure DecTranslation where
  dec : CactusClosure2.Dec
  isDecoration : CactusClosure2.Decoration dec

structure PathTranslation where
  walk : CactusClosure2.Walk
  isPath : CactusClosure2.Path walk

def appendTranslation (left : DecTranslation) :
    {d : CactusClosure2.Dec} → CactusClosure2.Decoration d → DecTranslation
  | _, .empty => left
  | _, .append h block =>
      let prefix := appendTranslation left h
      match block with
      | .bridge child =>
          ⟨.merge prefix.dec (.bridge child),
            .append prefix.isDecoration (.bridge child)⟩
      | .cycle path child =>
          ⟨.merge prefix.dec (.cycle path child),
            .append prefix.isDecoration (.cycle path child)⟩

def childCount : Children → Nat
  | .nil => 0
  | .cons _ c => childCount c + 1

theorem roots_length (c : Children) : (roots c).length = childCount c := by
  induction c with
  | nil => rfl
  | cons t c ih => simp [roots, childCount, ih]

theorem atRoot_childCount {b : Block} {r : Nat} {c : Children}
    (h : AtRoot b r (roots c)) : childCount c + 1 = b.vertices.length := by
  obtain ⟨pre, post, hb, hv⟩ := h
  rw [← roots_length c, hv, hb]
  simp [List.length_append]
  omega

mutual
  def translateTree : (t : Tree) → Valid t → DecTranslation
    | .leaf r, .leaf _ => ⟨.empty, .empty⟩
    | .join a b, .join ha hb _ _ =>
        let left := translateTree a ha
        let right := translateTree b hb
        appendTranslation left right.isDecoration
    | .block r b c, .block horder hc hout =>
        match c, hc with
        | .nil, .nil =>
            have hlen := atRoot_childCount horder
            have hsize := b.size
            simp [childCount] at hlen
            omega
        | .cons t rest, .cons ht hcRest hdis =>
            match rest with
            | .nil =>
                have hlen := atRoot_childCount horder
                have htwo : b.vertices.length = 2 := by
                  simp [childCount] at hlen
                  omega
                let child := translateTree t ht
                ⟨.merge .empty (.bridge child.dec),
                  .append .empty (.bridge child.isDecoration)⟩
            | .cons u rest2 =>
                have hlen := atRoot_childCount horder
                have hthree : 3 ≤ b.vertices.length := by
                  simp [childCount] at hlen
                  omega
                let path := pathRev (.cons u rest2) hcRest (by intro h; cases h)
                let final := translateTree t ht
                ⟨.merge .empty (.cycle path.walk final.dec),
                  .append .empty (.cycle path.isPath final.isDecoration)⟩

  def pathRev : (c : Children) → CValid c → c ≠ .nil → PathTranslation
    | .nil, .nil, h => False.elim (h rfl)
    | .cons t rest, .cons ht hcRest hdis, _ =>
        match rest with
        | .nil =>
            let child := translateTree t ht
            ⟨.one child.dec, .one child.isDecoration⟩
        | .cons u rest2 =>
            let prefix := pathRev (.cons u rest2) hcRest (by intro h; cases h)
            let child := translateTree t ht
            ⟨.snoc prefix.walk child.dec, .snoc prefix.isPath child.isDecoration⟩
end

-- Every connected simple cactus supplied to the ordinary decomposition now
-- has an exact CactusClosure2.Decoration.  This is the structural interface
-- theorem only: the separate edge-identity/color-transport lemma is still
-- required before the abstract labeling can be claimed as a coloring of G.
theorem ordinary_tree_to_A2 (G : List Edge) (r : Nat)
    (hs : Simple G) (hc : Cactus G) (hconn : OConnected r G) :
    ∃ t, ∃ ht : Valid t, root t = r ∧
      CactusClosure2.Decoration (translateTree t ht).dec := by
  obtain ⟨t, ht, hr, hcov, hn, hdis, hgood, hverts⟩ :=
    OrdinaryCactus106.ordinary_rooted_tree G r hs hc hconn
  exact ⟨t, ht, hr, (translateTree t ht).isDecoration⟩

end OrdinaryCactusA2Adapter52
