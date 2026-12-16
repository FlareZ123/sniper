import ParityCactus102

namespace ParityCactusGraph102
open ParityCactus102
set_option maxHeartbeats 0
set_option maxRecDepth 10000

structure Edge where
  u : Nat
  v : Nat
  deriving DecidableEq, Repr
structure CE where
  e : Edge
  c : C
  deriving DecidableEq, Repr
abbrev Mark := Edge × Edge
structure Part where
  vs : List Nat
  es : List Edge
  ms : List Mark
  deriving Repr

def erase (es : List CE) : List Edge := es.map CE.e
def atEdge (e : CE) (v : Nat) : P := if e.e.u = v ∨ e.e.v = v then cu e.c else 0
def parity (es : List CE) (v : Nat) : P := es.foldr (fun e a => px (atEdge e v) a) 0
def override (f : Nat → P) (r : Nat) (p : P) (v : Nat) : P := if v = r then p else f v

def Supported (es : List CE) (vs : List Nat) : Prop := ∀ e ∈ es, e.e.u ∈ vs ∧ e.e.v ∈ vs
def Apart (g h : Part) : Prop := ∀ v ∈ g.vs, v ∉ h.vs
def MeetAt (g h : Part) (r : Nat) : Prop := ∀ v ∈ g.vs, v ∈ h.vs → v = r
def ProperOn (es : List CE) (f : Nat → P) : Prop := ∀ e ∈ es, f e.e.u ≠ f e.e.v
def Mixed (es : List CE) (ms : List Mark) : Prop :=
  ∀ m ∈ ms, ∃ x y : C, x ≠ y ∧ CE.mk m.1 x ∈ es ∧ CE.mk m.2 y ∈ es

@[simp] theorem px_zero_left : ∀ a : P, px 0 a = a := by decide
theorem px_assoc : ∀ a b c : P, px (px a b) c = px a (px b c) := by decide
theorem px_comm : ∀ a b : P, px a b = px b a := by decide
@[simp] theorem px_cancel_left : ∀ a b : P, px b (px a b) = a := by decide
theorem px_ports_cancel : ∀ q x y : P, px x (px (px q (px x y)) y) = q := by decide
@[simp] theorem parity_nil (v : Nat) : parity [] v = 0 := rfl
@[simp] theorem parity_cons (e : CE) (es : List CE) (v : Nat) : parity (e::es) v = px (atEdge e v) (parity es v) := rfl
@[simp] theorem parity_singleton (e : CE) (v : Nat) : parity [e] v = atEdge e v := by simp
theorem parity_append (a b : List CE) (v : Nat) : parity (a++b) v = px (parity a v) (parity b v) := by
  induction a with
  | nil => simp
  | cons e a ih => simp [ih,px_assoc]

theorem parity_outside {es : List CE} {vs : List Nat} (h : Supported es vs) {v : Nat} (hv : v ∉ vs) : parity es v = 0 := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have he := h e (by simp)
    have hne : ¬ (e.e.u = v ∨ e.e.v = v) := by
      intro ht
      rcases ht with h1|h2
      · exact hv (h1 ▸ he.1)
      · exact hv (h2 ▸ he.2)
    have ht : Supported es vs := fun e he => h e (by simp [he])
    simp [atEdge,hne,ih ht]

theorem proper_congr {es : List CE} {vs : List Nat} {f g : Nat → P}
    (hs : Supported es vs) (he : ∀ v ∈ vs, g v = f v) (hp : ProperOn es f) : ProperOn es g := by
  intro e hm
  have h := hs e hm
  rw [he _ h.1,he _ h.2]
  exact hp _ hm

theorem proper_append {a b : List CE} {f : Nat → P} (ha : ProperOn a f) (hb : ProperOn b f) : ProperOn (a++b) f := by
  intro e hm
  rcases List.mem_append.mp hm with hm|hm
  · exact ha e hm
  · exact hb e hm

theorem mixed_mono {a b : List CE} {ms : List Mark} (h : ∀ e ∈ a, e ∈ b) (hm : Mixed a ms) : Mixed b ms := by
  intro m hm0
  obtain ⟨x,y,hne,hx,hy⟩ := hm m hm0
  exact ⟨x,y,hne,h _ hx,h _ hy⟩

theorem mixed_append {es : List CE} {a b : List Mark} (ha : Mixed es a) (hb : Mixed es b) : Mixed es (a++b) := by
  intro m hm
  rcases List.mem_append.mp hm with hm|hm
  · exact ha m hm
  · exact hb m hm

theorem supported_mono {es : List CE} {a b : List Nat} (h : ∀ v ∈ a, v ∈ b) (hs : Supported es a) : Supported es b := by
  intro e he
  have hh := hs e he
  exact ⟨h _ hh.1,h _ hh.2⟩
theorem supported_append {a b : List CE} {vs : List Nat} (ha : Supported a vs) (hb : Supported b vs) : Supported (a++b) vs := by
  intro e he
  rcases List.mem_append.mp he with he|he
  · exact ha e he
  · exact hb e he

-- Actual ordinary edge-list construction. No colors in these shapes.
def leafPart (r : Nat) : Part := ⟨[r],[],[]⟩
def mergePart (g h : Part) : Part := ⟨g.vs++h.vs,g.es++h.es,g.ms++h.ms⟩
def bridgePart (r v : Nat) (g : Part) : Part := ⟨r::g.vs,⟨r,v⟩::g.es,g.ms⟩
def markIf (m : Bool) (a b : Edge) : List Mark := if m then [(a,b)] else []
def stepPart (g : Part) (l v r : Nat) (m : Bool) : Part := ⟨g.vs,g.es,g.ms++markIf m ⟨l,v⟩ ⟨v,r⟩⟩
def joinPart (g h : Part) (a b : Nat) : Part := ⟨g.vs++h.vs,g.es++⟨a,b⟩::h.es,g.ms++h.ms⟩
def cyclePart (g : Part) (r f l : Nat) (m : Bool) : Part :=
  ⟨r::g.vs,⟨r,f⟩::(g.es++[⟨l,r⟩]),g.ms++markIf (!m) ⟨r,f⟩ ⟨l,r⟩⟩

-- Walk carries actual ordered interior endpoint vertices and exterior ports.
-- Apart/MeetAt ensure no unintended shared vertices. These hypotheses are
-- fulfilled by the usual rooted block decomposition of a finite simple cactus.
def StepShape (D : Nat → Part → Prop) (m : Bool) (l v r : Nat) (g : Part) : Prop :=
  ∃ h, g = stepPart h l v r m ∧ D v h ∧ l ∉ h.vs ∧ r ∉ h.vs

mutual
  def DShape : Dec → Nat → Part → Prop
    | .leaf,r,g => g = leafPart r
    | .merge d b,r,g => ∃ a h, g = mergePart a h ∧ DShape d r a ∧ BShape b r h ∧ MeetAt a h r
  def BShape : Block → Nat → Part → Prop
    | .bridge d,r,g => ∃ v h, g = bridgePart r v h ∧ DShape d v h ∧ r ∉ h.vs
    | @Block.cycle m w,r,g => ∃ f l h, g = cyclePart h r f l m ∧ WShape w r f l r h
  def WShape : {m : Bool} → Walk m → Nat → Nat → Nat → Nat → Part → Prop
    | _,.pair m n _ a b,l,f,z,r,g => ∃ h i, g = joinPart h i f z ∧
        StepShape (DShape a) m l f z h ∧ StepShape (DShape b) n f z r i ∧ Apart h i ∧ l ∉ i.vs ∧ r ∉ h.vs
    | _,.snoc _ n _ w d,l,f,z,r,g => ∃ a h i, g = joinPart h i a z ∧
        WShape w l f a z h ∧ StepShape (DShape d) n a z r i ∧ Apart h i ∧ l ∉ i.vs ∧ r ∉ h.vs
end

def SShape (d : Dec) := StepShape (DShape d)

def DReal (g : Part) (r : Nat) (p v : P) : Prop := ∃ es : List CE,
  erase es = g.es ∧ Supported es g.vs ∧ r ∈ g.vs ∧ parity es r = v ∧
  ProperOn es (override (parity es) r p) ∧ Mixed es g.ms

def port (l r : Nat) (x : C) : CE := ⟨⟨l,r⟩,x⟩
def fullPath (es : List CE) (l f z r : Nat) (x y : C) : List CE := port l f x :: (es++[port z r y])
def PathReal (g : Part) (l f z r : Nat) (x : C) (p : P) (y : C) (q : P) : Prop := ∃ es : List CE,
  erase es = g.es ∧ Supported es g.vs ∧ f ∈ g.vs ∧ z ∈ g.vs ∧ l ∉ g.vs ∧ r ∉ g.vs ∧
  let full := fullPath es l f z r x y
  parity full z = q ∧ p ≠ parity full f ∧ ProperOn es (parity full) ∧ Mixed full g.ms

@[simp] theorem erase_cons (e : CE) (es : List CE) : erase (e::es) = e.e :: erase es := rfl
@[simp] theorem erase_append (a b : List CE) : erase (a++b) = erase a ++ erase b := by simp [erase]
@[simp] theorem erase_nil : erase [] = [] := rfl
@[simp] theorem port_u (l r : Nat) (x : C) : (port l r x).e.u = l := rfl
@[simp] theorem port_v (l r : Nat) (x : C) : (port l r x).e.v = r := rfl
@[simp] theorem port_edge (l r : Nat) (x : C) : (port l r x).e = ⟨l,r⟩ := rfl
@[simp] theorem at_port_left (l r : Nat) (x : C) : atEdge (port l r x) l = cu x := by simp [atEdge,port]
@[simp] theorem at_port_right (l r : Nat) (x : C) : atEdge (port l r x) r = cu x := by simp [atEdge,port]
theorem at_port_outside {l r v : Nat} {x : C} (hl : v ≠ l) (hr : v ≠ r) : atEdge (port l r x) v = 0 := by
  simp [atEdge,Ne.symm hl,Ne.symm hr]

theorem realize_leaf (r : Nat) (p : P) : DReal (leafPart r) r p 0 := by
  refine ⟨[],rfl,?_,by simp [leafPart],rfl,?_,?_⟩ <;> simp [Supported,ProperOn,Mixed,leafPart]

theorem realize_merge {g h : Part} {r : Nat} {p a b : P}
    (hg : DReal g r p a) (hh : DReal h r p b) (meet : MeetAt g h r) : DReal (mergePart g h) r p (px a b) := by
  obtain ⟨E,he,hs,hr,hp,hpr,hm⟩ := hg
  obtain ⟨F,hf,ht,hr',hq,hqr,hn⟩ := hh
  have left : ∀ v ∈ g.vs, override (parity (E++F)) r p v = override (parity E) r p v := by
    intro v hv
    by_cases hvr : v=r
    · simp [override,hvr]
    · have hnot : v ∉ h.vs := fun hmem => hvr (meet v hv hmem)
      simp [override,hvr,parity_append,parity_outside ht hnot]
  have right : ∀ v ∈ h.vs, override (parity (E++F)) r p v = override (parity F) r p v := by
    intro v hv
    by_cases hvr : v=r
    · simp [override,hvr]
    · have hnot : v ∉ g.vs := fun hmem => hvr (meet v hmem hv)
      simp [override,hvr,parity_append,parity_outside hs hnot]
  refine ⟨E++F,by simp [mergePart,he,hf],?_,by simp [mergePart,hr],by simp [parity_append,hp,hq],?_,?_⟩
  · exact supported_append (supported_mono (fun v hv => List.mem_append_left _ hv) hs) (supported_mono (fun v hv => List.mem_append_right _ hv) ht)
  · exact proper_append (proper_congr hs left hpr) (proper_congr ht right hqr)
  · exact mixed_append (mixed_mono (fun e he => List.mem_append_left _ he) hm) (mixed_mono (fun e he => List.mem_append_right _ he) hn)

theorem realize_bridge {g : Part} {r v : Nat} {x : C} {p q : P}
    (h : DReal g v q (px q (cu x))) (hout : r ∉ g.vs) (hne : p ≠ q) : DReal (bridgePart r v g) r p (cu x) := by
  obtain ⟨E,he,hs,hv,hpar,hprop,hm⟩ := h
  have hrv : r ≠ v := fun h => hout (h ▸ hv)
  let e := port r v x
  have pv : parity (e::E) v = q := by simp [e,hpar]
  have pr : parity (e::E) r = cu x := by simp [e,parity_outside hs hout]
  have eq : ∀ u ∈ g.vs, override (parity (e::E)) r p u = override (parity E) v q u := by
    intro u hu
    have hur : u ≠ r := fun h => hout (h ▸ hu)
    by_cases huv : u=v
    · subst u; simp [override,Ne.symm hrv,pv]
    · simp [override,hur,huv,e,at_port_outside hur huv]
  refine ⟨e::E,by simp [bridgePart,e,he],?_,by simp [bridgePart],pr,?_,?_⟩
  · intro a ha
    rcases List.mem_cons.mp ha with rfl|ha
    · simp [bridgePart,e,hv]
    · have hs' := hs a ha
      exact ⟨by simp [bridgePart,hs'.1],by simp [bridgePart,hs'.2]⟩
  · intro a ha
    rcases List.mem_cons.mp ha with rfl|ha
    · simpa [e,override,Ne.symm hrv,pv] using hne
    · exact proper_congr hs eq hprop a ha
  · exact mixed_mono (fun a ha => List.mem_cons_of_mem _ ha) hm

theorem realize_step {g : Part} {l v r : Nat} {m : Bool} {x y : C} {p q : P}
    (h : DReal g v q (px q (px (cu x) (cu y)))) (hl : l ∉ g.vs) (hr : r ∉ g.vs)
    (hne : p ≠ q) (hmark : m = true → x ≠ y) : PathReal (stepPart g l v r m) l v v r x p y q := by
  obtain ⟨E,he,hs,hv,hpar,hprop,hm⟩ := h
  let full := fullPath E l v v r x y
  have pv : parity full v = q := by
    simp [full,fullPath,parity_append,hpar,px_ports_cancel]
  have eq : ∀ u ∈ g.vs, parity full u = override (parity E) v q u := by
    intro u hu
    by_cases huv : u=v
    · subst u; simp [override,pv]
    · have hul : u ≠ l := fun h => hl (h ▸ hu)
      have hur : u ≠ r := fun h => hr (h ▸ hu)
      simp [full,fullPath,override,huv,parity_append,at_port_outside hul huv,at_port_outside huv hur]
  refine ⟨E,he,hs,hv,hv,hl,hr,pv,?_,proper_congr hs eq hprop,?_⟩
  · rw [pv]; exact hne
  · apply mixed_append
    · exact mixed_mono (fun e he => by simp [fullPath,he]) hm
    · intro mark hmark'
      cases hm' : m with
      | false => simp [markIf,hm'] at hmark'
      | true =>
        have hme : mark = (⟨l,v⟩,⟨v,r⟩) := by simpa [markIf,hm'] using hmark'
        subst mark
        exact ⟨x,y,hmark hm',by simp [fullPath,port],by simp [fullPath,port]⟩

-- Joining two paths identifies their common port edge and nothing else.
theorem realize_join {g h : Part} {l f a b z r : Nat} {x c y : C} {p t q : P}
    (hg : PathReal g l f a b x p c t) (hh : PathReal h a b z r c t y q)
    (disj : Apart g h) (hl : l ∉ h.vs) (hr : r ∉ g.vs) :
    PathReal (joinPart g h a b) l f z r x p y q := by
  obtain ⟨E,he,hs,hf,ha,houtl,houtb,ht,hp,hpr,hm⟩ := hg
  obtain ⟨F,hF,hS,hb,hz,houta,houtr,hq,hT,hPR,hM⟩ := hh
  let mid := port a b c
  let en := port l f x
  let ex := port z r y
  let U := fullPath E l f a b x c
  let V := fullPath F a b z r c y
  let J := E ++ mid :: F
  let W := fullPath J l f z r x y
  have W1 : W = U ++ (F++[ex]) := by simp [W,U,J,fullPath,mid,ex,List.append_assoc]
  have W2 : W = (en::E) ++ V := by simp [W,V,J,fullPath,mid,en,List.append_assoc]
  have left : ∀ u ∈ g.vs, parity W u = parity U u := by
    intro u hu
    have noth := disj u hu
    have hne_z : u ≠ z := fun e => noth (e ▸ hz)
    have hne_r : u ≠ r := fun e => hr (e ▸ hu)
    simp [W1,parity_append,parity_outside hS noth,ex,at_port_outside hne_z hne_r]
  have right : ∀ u ∈ h.vs, parity W u = parity V u := by
    intro u hu
    have notg : u ∉ g.vs := fun hmem => disj u hmem hu
    have hne_l : u ≠ l := fun e => hl (e ▸ hu)
    have hne_f : u ≠ f := fun e => notg (e ▸ hf)
    simp [W2,parity_append,parity_outside hs notg,en,at_port_outside hne_l hne_f]
  refine ⟨J,by simp [J,mid,joinPart,he,hF],?_,by simp [joinPart,hf],by simp [joinPart,hz],?_,?_,?_,?_,?_,?_⟩
  · intro e hm'
    rcases List.mem_append.mp hm' with hm'|hm'
    · have h := hs e hm'
      exact ⟨List.mem_append_left _ h.1,List.mem_append_left _ h.2⟩
    · rcases List.mem_cons.mp hm' with rfl|hm'
      · exact ⟨List.mem_append_left _ ha,List.mem_append_right _ hb⟩
      · have h := hS e hm'
        exact ⟨List.mem_append_right _ h.1,List.mem_append_right _ h.2⟩
  · simp [joinPart,houtl,hl]
  · simp [joinPart,hr,houtr]
  · exact (right z hz).trans hq
  · rwa [left f hf]
  · apply proper_append (proper_congr hs left hpr)
    intro e he'
    rcases List.mem_cons.mp he' with rfl|he'
    · change parity W a ≠ parity W b
      rw [left a ha,right b hb,show parity U a=t from ht]
      exact hT
    · exact proper_congr hS right hPR e he'
  · apply mixed_append
    · exact mixed_mono (fun e he' => by change e ∈ W; rw [W1]; exact List.mem_append_left _ he') hm
    · exact mixed_mono (fun e he' => by change e ∈ W; rw [W2]; exact List.mem_append_right _ he') hM

-- The two exterior vertices are the same attachment root in a cycle.
theorem realize_cycle {g : Part} {r f z : Nat} {m : Bool} {x y : C} {p q : P}
    (h : PathReal g r f z r x p y q) (hne : q ≠ p) (hmark : m = false → x ≠ y) :
    DReal (cyclePart g r f z m) r p (px (cu x) (cu y)) := by
  obtain ⟨E,he,hs,hf,hz,hr,_,hq,hp,hpr,hm⟩ := h
  let W := fullPath E r f z r x y
  have eq : ∀ u ∈ g.vs, override (parity W) r p u = parity W u := by
    intro u hu
    have hne : u ≠ r := fun e => hr (e ▸ hu)
    simp [override,hne]
  have hfne : f ≠ r := fun e => hr (e ▸ hf)
  have hzne : z ≠ r := fun e => hr (e ▸ hz)
  have rootpar : parity W r = px (cu x) (cu y) := by
    simp [W,fullPath,parity_append,parity_outside hs hr]
  refine ⟨W,by simp [W,fullPath,cyclePart,he],?_,by simp [cyclePart],rootpar,?_,?_⟩
  · intro e hm'
    rcases List.mem_cons.mp hm' with rfl|hm'
    · simp [cyclePart,hf]
    · rcases List.mem_append.mp hm' with hm'|hm'
      · have hh := hs e hm'
        exact ⟨by simp [cyclePart,hh.1],by simp [cyclePart,hh.2]⟩
      · have he' : e=port z r y := by simpa using hm'
        subst e; simp [cyclePart,hz]
  · intro e he'
    rcases List.mem_cons.mp he' with rfl|he'
    · simpa [override,hfne] using hp
    · rcases List.mem_append.mp he' with he'|he'
      · exact proper_congr hs eq hpr e he'
      · have he'' : e=port z r y := by simpa using he'
        subst e
        have hq' : parity W z = q := hq
        simpa [override,hzne,hq'] using hne
  · apply mixed_append hm
    intro mark hmark'
    cases hm' : m with
    | true => simp [markIf,hm'] at hmark'
    | false =>
      have hme : mark = (⟨r,f⟩,⟨z,r⟩) := by simpa [markIf,hm'] using hmark'
      subst mark
      exact ⟨x,y,hmark hm',by simp [fullPath,port],by simp [fullPath,port]⟩

-- The shape and witness are independent: for ANY concrete decomposition
-- with these disjointness conditions, a good witness gives actual edge colors.
theorem dec_real {d : Dec} {p v : P} (good : DGood d p v) : ∀ r g, DShape d r g → DReal g r p v := by
  induction good using DGood.rec
    (motive_2 := fun b p v _ => ∀ r g, BShape b r g → DReal g r p v)
    (motive_3 := fun d m x p y q _ => ∀ l v r g, SShape d m l v r g → PathReal g l v v r x p y q)
    (motive_4 := fun w x p y q _ => ∀ l f z r g, WShape w l f z r g → PathReal g l f z r x p y q) with
  | leaf =>
    intro r g sh; change g = leafPart r at sh; subst g; exact realize_leaf _ _
  | merge _ _ ihg ihh =>
    intro r g sh
    rcases sh with ⟨a,b,rfl,sa,sb,meet⟩
    exact realize_merge (ihg _ _ sa) (ihh _ _ sb) meet
  | bridge hne _ ih =>
    rename_i r g sh
    rcases sh with ⟨v,h,rfl,sg,hout⟩
    exact realize_bridge (ih _ _ sg) hout hne
  | cycle _ hne hm ih =>
    rename_i r g sh
    rcases sh with ⟨f,l,h,rfl,sw⟩
    exact realize_cycle (ih _ _ _ _ _ sw) hne hm
  | step hne hm _ ih =>
    rename_i l v r g sh
    rcases sh with ⟨h,rfl,sg,hl,hr⟩
    exact realize_step (ih _ _ sg) hl hr hne hm
  | pair _ _ iha ihb =>
    rename_i l f z r g sh
    rcases sh with ⟨a,b,rfl,sa,sb,disj,hl,hr⟩
    exact realize_join (iha _ _ _ _ sa) (ihb _ _ _ _ sb) disj hl hr
  | snoc _ _ iha ihb =>
    rename_i l f z r g sh
    rcases sh with ⟨a,h,i,rfl,sa,sb,disj,hl,hr⟩
    exact realize_join (iha _ _ _ _ _ sa) (ihb _ _ _ _ sb) disj hl hr

theorem actual_marked_cactus_parity {d : Dec} {r : Nat} {g : Part} (shape : DShape d r g) (hs : 2 ≤ decSize d) :
    ∃ es : List CE, erase es = g.es ∧ ProperOn es (parity es) ∧ Mixed es g.ms := by
  obtain ⟨p,hp⟩ := all_marked_cactus_parity d hs
  obtain ⟨es,he,_,_,hp',hpr,hm⟩ := dec_real hp r g shape
  refine ⟨es,he,?_,hm⟩
  intro e he'
  have hh := hpr e he'
  have eq : ∀ v, override (parity es) r p v = parity es v := by
    intro v
    by_cases h : v=r
    · subst v; simp [override,hp']
    · simp [override,h]
  rwa [eq,eq] at hh

#print axioms realize_join
#print axioms realize_cycle
#print axioms dec_real
#print axioms actual_marked_cactus_parity

-- Link XOR labels to literal per-color incidence counts, not abstract states.
def count (es : List CE) (v : Nat) (c : C) : Nat :=
  (es.filter (fun e => decide ((e.e.u = v ∨ e.e.v = v) ∧ e.c = c))).length

def pack (a b c : Nat) : P := Fin.ofNat 8 (a%2+2*(b%2)+4*(c%2))

theorem pack_inc (a b c : Nat) (x : C) :
    pack (a+(if x=0 then 1 else 0)) (b+(if x=1 then 1 else 0)) (c+(if x=2 then 1 else 0)) =
      px (cu x) (pack a b c) := by
  have ha : a%2=0 ∨ a%2=1 := by omega
  have hb : b%2=0 ∨ b%2=1 := by omega
  have hc : c%2=0 ∨ c%2=1 := by omega
  have hx : x=0 ∨ x=1 ∨ x=2 := by decide +revert
  rcases hx with rfl|rfl|rfl <;> rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;>
    simp [pack,Nat.add_mod,ha,hb,hc] <;> decide

theorem count_cons (e : CE) (es : List CE) (v : Nat) (c : C) :
    count (e::es) v c = count es v c + (if (e.e.u = v ∨ e.e.v = v) ∧ e.c = c then 1 else 0) := by
  unfold count
  by_cases h : (e.e.u = v ∨ e.e.v = v) ∧ e.c = c <;> simp [h,Nat.add_comm]

theorem parity_eq_counts (es : List CE) (v : Nat) :
    parity es v = pack (count es v 0) (count es v 1) (count es v 2) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rw [parity_cons,ih,count_cons,count_cons,count_cons]
    by_cases h : e.e.u = v ∨ e.e.v = v
    · simpa [atEdge,h] using (pack_inc (count es v 0) (count es v 1) (count es v 2) e.c).symm
    · simp [atEdge,h]

theorem parity_diff_count {es : List CE} {u v : Nat} (h : parity es u ≠ parity es v) :
    ∃ c : C, count es u c % 2 ≠ count es v c % 2 := by
  by_cases h0 : count es u 0 % 2 = count es v 0 % 2
  · by_cases h1 : count es u 1 % 2 = count es v 1 % 2
    · by_cases h2 : count es u 2 % 2 = count es v 2 % 2
      · exact False.elim (h (by simp [parity_eq_counts,pack,h0,h1,h2]))
      · exact ⟨2,h2⟩
    · exact ⟨1,h1⟩
  · exact ⟨0,h0⟩

theorem actual_marked_cactus_literal {d : Dec} {r : Nat} {g : Part} (shape : DShape d r g) (hs : 2 ≤ decSize d) :
    ∃ es : List CE, erase es = g.es ∧
      (∀ e ∈ es, ∃ c : C, count es e.e.u c % 2 ≠ count es e.e.v c % 2) ∧ Mixed es g.ms := by
  obtain ⟨es,he,hp,hm⟩ := actual_marked_cactus_parity shape hs
  exact ⟨es,he,fun e hm => parity_diff_count (hp e hm),hm⟩

#print axioms pack_inc
#print axioms parity_eq_counts
#print axioms actual_marked_cactus_literal

-- On a simple edge list, each edge receives exactly one color function value.
theorem label_function (es : List CE) (hn : (erase es).Nodup) :
    ∃ f : Edge → C, es = (erase es).map (fun e => CE.mk e (f e)) := by
  induction es with
  | nil => exact ⟨fun _ => 0,rfl⟩
  | cons a es ih =>
    have hn' := List.nodup_cons.mp hn
    obtain ⟨f,hf⟩ := ih hn'.2
    let g : Edge → C := fun e => if e=a.e then a.c else f e
    refine ⟨g,?_⟩
    simp only [erase_cons,List.map_cons,List.cons.injEq]
    constructor
    · cases a; simp [g]
    · calc
        es = (erase es).map (fun e => CE.mk e (f e)) := hf
        _ = (erase es).map (fun e => CE.mk e (g e)) := by
          apply List.map_congr_left
          intro e he
          have hne : e ≠ a.e := fun hh => hn'.1 (hh ▸ he)
          simp [g,hne]

def labelCount (es : List Edge) (f : Edge → C) (v : Nat) (c : C) : Nat :=
  (es.filter (fun e => decide ((e.u = v ∨ e.v = v) ∧ f e = c))).length

theorem count_map_label (es : List Edge) (f : Edge → C) (v : Nat) (c : C) :
    count (es.map fun e => CE.mk e (f e)) v c = labelCount es f v c := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [List.map_cons,count_cons,ih]
    unfold labelCount
    by_cases h : (e.u = v ∨ e.v = v) ∧ f e = c <;> simp [h,Nat.add_comm]

theorem block_size_pos (b : Block) : 0 < blockSize b := by
  cases b with
  | bridge d => simp [blockSize]
  | cycle w => have h := walk_size_ge_two w; simp [blockSize]; omega

theorem zero_shape {d : Dec} {r : Nat} {g : Part} (h : decSize d = 0) (sh : DShape d r g) : g = leafPart r := by
  cases d with
  | leaf => exact sh
  | merge a b =>
    have hb := block_size_pos b
    simp [decSize] at h
    omega

theorem small_shape {d : Dec} {r : Nat} {g : Part} (h : decSize d ≤ 1) (sh : DShape d r g) :
    ∃ s : Nat, ∀ v ∈ g.vs, v=r ∨ v=s := by
  cases d with
  | leaf =>
    change g=leafPart r at sh; subst g
    exact ⟨r,by simp [leafPart]⟩
  | merge a b =>
    have hb := block_size_pos b
    have hs : decSize a + blockSize b ≤ 1 := h
    have ha0 : decSize a=0 := by omega
    have hb1 : blockSize b=1 := by omega
    rcases sh with ⟨g1,g2,rfl,sa,sb,_⟩
    have hg1 := zero_shape ha0 sa
    subst g1
    cases b with
    | bridge c =>
      have hc0 : decSize c=0 := by simp [blockSize] at hb1; omega
      rcases sb with ⟨u,g3,rfl,sc,_⟩
      have hg3 := zero_shape hc0 sc
      subst g3
      exact ⟨u,by simp [mergePart,leafPart,bridgePart]⟩
    | cycle w =>
      have hw := walk_size_ge_two w
      simp [blockSize] at hb1
      omega

def AtLeastThree (g : Part) : Prop := ∃ a b c : Nat, a ∈ g.vs ∧ b ∈ g.vs ∧ c ∈ g.vs ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

theorem size_of_three {d : Dec} {r : Nat} {g : Part} (sh : DShape d r g) (ht : AtLeastThree g) : 2 ≤ decSize d := by
  by_cases hs : 2 ≤ decSize d
  · exact hs
  · have hsmall : decSize d ≤ 1 := by omega
    obtain ⟨s,hs'⟩ := small_shape hsmall sh
    obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := ht
    have h1 := hs' a ha; have h2 := hs' b hb; have h3 := hs' c hc
    omega

-- Final literal theorem on the actual uncolored simple edge list. All count
-- differences and marks refer to the same global edge-label function.
theorem actual_marked_cactus_label {d : Dec} {r : Nat} {g : Part}
    (shape : DShape d r g) (hn : g.es.Nodup) (ht : AtLeastThree g) :
    ∃ f : Edge → C,
      (∀ e ∈ g.es, ∃ c : C, labelCount g.es f e.u c % 2 ≠ labelCount g.es f e.v c % 2) ∧
      (∀ m ∈ g.ms, m.1 ∈ g.es ∧ m.2 ∈ g.es ∧ f m.1 ≠ f m.2) := by
  obtain ⟨es,he,hpr,hm⟩ := actual_marked_cactus_literal shape (size_of_three shape ht)
  obtain ⟨f,hf⟩ := label_function es (he ▸ hn)
  rw [he] at hf
  refine ⟨f,?_,?_⟩
  · intro e he'
    have hc : CE.mk e (f e) ∈ es := by rw [hf]; exact List.mem_map.mpr ⟨e,he',rfl⟩
    obtain ⟨c,hc'⟩ := hpr _ hc
    rw [hf,count_map_label,count_map_label] at hc'
    exact ⟨c,hc'⟩
  · intro m hm'
    obtain ⟨x,y,hne,hx,hy⟩ := hm m hm'
    rw [hf] at hx hy
    obtain ⟨a,ha,ha'⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,hb'⟩ := List.mem_map.mp hy
    cases ha'; cases hb'
    exact ⟨ha,hb,hne⟩

#print axioms label_function
#print axioms size_of_three
#print axioms actual_marked_cactus_label
end ParityCactusGraph102
