import CactusWord64

namespace CactusGraph64
open CactusClosure2
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Edge := Nat × Nat

def edge (u v : Nat) : Edge := (min u v,max u v)

theorem edge_comm (u v : Nat) : edge u v = edge v u := by simp [edge,Nat.min_comm,Nat.max_comm]

def Incident (e : Edge) (u : Nat) : Prop := u=e.1 ∨ u=e.2
instance (e : Edge) (u : Nat) : Decidable (Incident e u) := by unfold Incident; infer_instance

theorem incident_edge (u v x : Nat) : Incident (edge u v) x ↔ x=u ∨ x=v := by
  by_cases h : u≤v
  · simp [Incident,edge,Nat.min_eq_left h,Nat.max_eq_right h]
  · have hh : v≤u := by omega
    simp [Incident,edge,Nat.min_eq_right hh,Nat.max_eq_left hh,or_comm]

theorem robust_symm {p q : Count} (h : robust p q) : robust q p := by
  unfold robust primitive vsub intVec at *
  have he (a b : Int) : (a-b).natAbs = (b-a).natAbs := by
    have H : a-b= -(b-a) := by omega
    rw [H,Int.natAbs_neg]
  simpa only [he (q.x:Int) p.x,he (q.y:Int) p.y,he (q.z:Int) p.z] using h

@[simp] theorem add_zero (p : Count) : add p zero=p := by cases p; rfl
@[simp] theorem zero_add (p : Count) : add zero p=p := by cases p; simp [add,zero]
theorem add_assoc (a b c : Count) : add (add a b) c=add a (add b c) := by cases a; cases b; cases c; simp [add,Nat.add_assoc]
theorem add_comm (a b : Count) : add a b=add b a := by cases a; cases b; simp [add,Nat.add_comm]
theorem add_left_comm (a b c : Count) : add a (add b c)=add b (add a c) := by rw [<- add_assoc,add_comm a b,add_assoc]

structure CE where
  e : Edge
  c : Color
  deriving DecidableEq

def erase (E : List CE) : List Edge := E.map CE.e
def atEdge (e : CE) (v : Nat) : Count := if Incident e.e v then unit e.c else zero
def counts (E : List CE) (v : Nat) : Count := E.foldr (fun e a => add (atEdge e v) a) zero

def port (l r : Nat) (x : Color) : CE := ⟨edge l r,x⟩

@[simp] theorem erase_nil : erase []=[] := rfl
@[simp] theorem erase_cons (e : CE) (E : List CE) : erase (e::E)=e.e::erase E := rfl
@[simp] theorem erase_append (E F : List CE) : erase (E++F)=erase E++erase F := by simp [erase]
@[simp] theorem port_edge (l r : Nat) (x : Color) : (port l r x).e=edge l r := rfl
@[simp] theorem count_nil (v : Nat) : counts [] v=zero := rfl
@[simp] theorem count_cons (e : CE) (E : List CE) (v : Nat) : counts (e::E) v=add (atEdge e v) (counts E v) := rfl
@[simp] theorem count_single (e : CE) (v : Nat) : counts [e] v=atEdge e v := by simp

theorem count_append (E F : List CE) (v : Nat) : counts (E++F) v=add (counts E v) (counts F v) := by
  induction E with
  | nil => simp
  | cons e E ih => simp [ih,add_assoc]

@[simp] theorem at_port_left (l r : Nat) (x : Color) : atEdge (port l r x) l=unit x := by simp [atEdge,incident_edge,port]
@[simp] theorem at_port_right (l r : Nat) (x : Color) : atEdge (port l r x) r=unit x := by simp [atEdge,incident_edge,port]
theorem at_port_outside {l r v : Nat} {x : Color} (hl : v≠l) (hr : v≠r) : atEdge (port l r x) v=zero := by simp [atEdge,port,incident_edge,hl,hr]

structure Part where
  vs : List Nat
  es : List Edge

def Supported (E : List CE) (V : List Nat) : Prop := ∀ e∈E, e.e.1∈V ∧ e.e.2∈V
def Apart (g h : Part) : Prop := ∀ v∈g.vs, v∉h.vs
def MeetAt (g h : Part) (r : Nat) : Prop := ∀ v∈g.vs, v∈h.vs → v=r

def ProperOn (E : List CE) (f : Nat → Count) : Prop := ∀ e∈E, robust (f e.e.1) (f e.e.2)
def override (f : Nat → Count) (r : Nat) (p : Count) (v : Nat) : Count := if v=r then p else f v

theorem count_outside {E : List CE} {V : List Nat} (h : Supported E V) {v : Nat} (hv : v∉V) : counts E v=zero := by
  induction E with
  | nil => rfl
  | cons e E ih =>
    have he := h e (by simp)
    have hn : ¬ Incident e.e v := by
      intro H; rcases H with H|H
      · exact hv (H.symm ▸ he.1)
      · exact hv (H.symm ▸ he.2)
    have ht : Supported E V := fun e he => h e (by simp [he])
    simp [atEdge,hn,ih ht]

theorem supported_mono {E : List CE} {V W : List Nat} (h : ∀ v∈V,v∈W) (hs : Supported E V) : Supported E W := by
  intro e he; exact ⟨h _ (hs e he).1,h _ (hs e he).2⟩

theorem supported_append {E F : List CE} {V : List Nat} (hE : Supported E V) (hF : Supported F V) : Supported (E++F) V := by
  intro e he; rcases List.mem_append.mp he with h|h
  · exact hE e h
  · exact hF e h

theorem supported_port {V : List Nat} {a b : Nat} {x : Color} (ha : a∈V) (hb : b∈V) : Supported [port a b x] V := by
  intro e he; have h : e=port a b x := by simpa using he
  subst e
  have h1 := (incident_edge a b (edge a b).1).mp (Or.inl rfl)
  have h2 := (incident_edge a b (edge a b).2).mp (Or.inr rfl)
  exact ⟨h1.elim (fun h => h.symm ▸ ha) (fun h => h.symm ▸ hb),h2.elim (fun h => h.symm ▸ ha) (fun h => h.symm ▸ hb)⟩

theorem proper_congr {E : List CE} {V : List Nat} {f g : Nat → Count} (hs : Supported E V)
    (he : ∀ v∈V,g v=f v) (hp : ProperOn E f) : ProperOn E g := by
  intro e hm; rw [he _ (hs e hm).1,he _ (hs e hm).2]; exact hp e hm

theorem proper_append {E F : List CE} {f : Nat → Count} (hE : ProperOn E f) (hF : ProperOn F f) : ProperOn (E++F) f := by
  intro e he; rcases List.mem_append.mp he with h|h
  · exact hE e h
  · exact hF e h

theorem proper_port {f : Nat → Count} {a b : Nat} {x : Color} (h : robust (f a) (f b)) : ProperOn [port a b x] f := by
  intro e he
  have h' : e=port a b x := by simpa using he
  subst e
  by_cases hab : a≤b
  · simpa [port,edge,Nat.min_eq_left hab,Nat.max_eq_right hab] using h
  · have hba : b≤a := by omega
    simpa [port,edge,Nat.min_eq_right hba,Nat.max_eq_left hba] using robust_symm h

def leafPart (r : Nat) : Part := ⟨[r],[]⟩
def mergePart (g h : Part) : Part := ⟨g.vs++h.vs,g.es++h.es⟩
def bridgePart (r v : Nat) (g : Part) : Part := ⟨r::g.vs,edge r v::g.es⟩
def joinPart (g h : Part) (a b : Nat) : Part := ⟨g.vs++h.vs,g.es++edge a b::h.es⟩
def cyclePart (g : Part) (r f z : Nat) : Part := ⟨r::g.vs,edge r f::(g.es++[edge z r])⟩

def DReal (g : Part) (r : Nat) (p v : Count) : Prop := ∃ E : List CE,
  erase E=g.es ∧ Supported E g.vs ∧ r∈g.vs ∧ counts E r=v ∧ ProperOn E (override (counts E) r p)

def fullPath (E : List CE) (l f z r : Nat) (x y : Color) : List CE := port l f x::(E++[port z r y])
def WReal (g : Part) (l f z r : Nat) (x : Color) (p : Count) (y : Color) (q : Count) : Prop := ∃ E : List CE,
  erase E=g.es ∧ Supported E g.vs ∧ f∈g.vs ∧ z∈g.vs ∧ l∉g.vs ∧ r∉g.vs ∧
  let U := fullPath E l f z r x y
  counts U z=q ∧ robust p (counts U f) ∧ ProperOn E (counts U)

-- Explicit ordinary vertex sets, canonical undirected edge lists, and the
-- root-only intersections required by the abstract cactus grammar.
mutual
  def DShape : Dec → Nat → Part → Prop
    | .empty,r,g => g=leafPart r
    | .merge a b,r,g => ∃ h i, g=mergePart h i ∧ DShape a r h ∧ DShape b r i ∧ MeetAt h i r
    | .bridge a,r,g => ∃ v h, g=bridgePart r v h ∧ DShape a v h ∧ r∉h.vs
    | .cycle w a,r,g => ∃ f z m h i, g=cyclePart (joinPart h i m z) r f z ∧
        WShape w r f m z h ∧ DShape a z i ∧ m∉i.vs ∧ r∉i.vs ∧ Apart h i
  def WShape : Walk → Nat → Nat → Nat → Nat → Part → Prop
    | .one a,l,f,z,r,g => f=z ∧ DShape a f g ∧ l∉g.vs ∧ r∉g.vs
    | .snoc w a,l,f,z,r,g => ∃ m h i, g=joinPart h i m z ∧ WShape w l f m z h ∧ DShape a z i ∧
        m∉i.vs ∧ r∉i.vs ∧ Apart h i ∧ l∉i.vs ∧ r∉h.vs
end

theorem realize_leaf (r : Nat) (p : Count) : DReal (leafPart r) r p zero := by
  exact ⟨[],rfl,by simp [Supported],by simp [leafPart],rfl,by simp [ProperOn]⟩

theorem realize_merge {g h : Part} {r : Nat} {p a b : Count}
    (hg : DReal g r p a) (hh : DReal h r p b) (meet : MeetAt g h r) : DReal (mergePart g h) r p (add a b) := by
  obtain ⟨E,he,hs,hr,hp,hpr⟩ := hg
  obtain ⟨F,hf,ht,hr',hq,hqr⟩ := hh
  have left : ∀ v∈g.vs, override (counts (E++F)) r p v=override (counts E) r p v := by
    intro v hv; by_cases hvr : v=r
    · simp [override,hvr]
    · have hnot : v∉h.vs := fun hmem => hvr (meet v hv hmem)
      simp [override,hvr,count_append,count_outside ht hnot]
  have right : ∀ v∈h.vs, override (counts (E++F)) r p v=override (counts F) r p v := by
    intro v hv; by_cases hvr : v=r
    · simp [override,hvr]
    · have hnot : v∉g.vs := fun hmem => hvr (meet v hmem hv)
      simp [override,hvr,count_append,count_outside hs hnot]
  refine ⟨E++F,by simp [mergePart,he,hf],?_,by simp [mergePart,hr],by simp [count_append,hp,hq],?_⟩
  · exact supported_append (supported_mono (fun v hv => List.mem_append_left _ hv) hs) (supported_mono (fun v hv => List.mem_append_right _ hv) ht)
  · exact proper_append (proper_congr hs left hpr) (proper_congr ht right hqr)

theorem realize_bridge {g : Part} {r v : Nat} {x : Color} {p a : Count}
    (h : DReal g v (add a (unit x)) a) (hout : r∉g.vs) (hne : robust p (add a (unit x))) : DReal (bridgePart r v g) r p (unit x) := by
  obtain ⟨E,he,hs,hv,hpar,hprop⟩ := h
  have hrv : r≠v := fun h => hout (h ▸ hv)
  let e := port r v x
  have pv : counts (e::E) v=add a (unit x) := by simp [e,hpar,add_comm]
  have pr : counts (e::E) r=unit x := by simp [e,count_outside hs hout]
  have eq : ∀ u∈g.vs, override (counts (e::E)) r p u=override (counts E) v (add a (unit x)) u := by
    intro u hu
    have hur : u≠r := fun h => hout (h ▸ hu)
    by_cases huv : u=v
    · subst u; simp [override,Ne.symm hrv,pv]
    · simp [override,hur,huv,e,at_port_outside hur huv]
  refine ⟨e::E,by simp [bridgePart,e,he],?_,by simp [bridgePart],pr,?_⟩
  · change Supported ([e]++E) (r::g.vs)
    exact supported_append (supported_port (by simp) (by simp [hv])) (supported_mono (fun u hu => List.mem_cons_of_mem _ hu) hs)
  · change ProperOn ([e]++E) (override (counts (e::E)) r p)
    exact proper_append (proper_port (by simpa [override,Ne.symm hrv,pv] using hne)) (proper_congr hs eq hprop)

theorem realize_one {g : Part} {l v r : Nat} {x y : Color} {p a : Count}
    (h : DReal g v (add a (add (unit x) (unit y))) a) (hl : l∉g.vs) (hr : r∉g.vs)
    (hne : robust p (add a (add (unit x) (unit y)))) : WReal g l v v r x p y (add a (add (unit x) (unit y))) := by
  obtain ⟨E,he,hs,hv,hpar,hprop⟩ := h
  let U := fullPath E l v v r x y
  have pv : counts U v=add a (add (unit x) (unit y)) := by
    simp [U,fullPath,count_append,hpar,add_comm,add_left_comm]
  have eq : ∀ u∈g.vs, counts U u=override (counts E) v (add a (add (unit x) (unit y))) u := by
    intro u hu; by_cases huv : u=v
    · subst u; simp [override,pv]
    · have hul : u≠l := fun h => hl (h ▸ hu)
      have hur : u≠r := fun h => hr (h ▸ hu)
      simp [U,fullPath,override,huv,count_append,at_port_outside hul huv,at_port_outside huv hur]
  exact ⟨E,he,hs,hv,hv,hl,hr,pv,by rw [pv];exact hne,proper_congr hs eq hprop⟩

theorem realize_join {g h : Part} {l f a b z r : Nat} {x c y : Color} {p t q : Count}
    (hg : WReal g l f a b x p c t) (hh : WReal h a b z r c t y q)
    (disj : Apart g h) (hl : l∉h.vs) (hr : r∉g.vs) : WReal (joinPart g h a b) l f z r x p y q := by
  obtain ⟨E,he,hs,hf,ha,houtl,houtb,ht,hp,hpr⟩ := hg
  obtain ⟨F,hF,hS,hb,hz,houta,houtr,hq,hT,hPR⟩ := hh
  let mid := port a b c
  let en := port l f x
  let ex := port z r y
  let U := fullPath E l f a b x c
  let V := fullPath F a b z r c y
  let J := E ++ mid :: F
  let W := fullPath J l f z r x y
  have W1 : W=U++(F++[ex]) := by simp [W,U,J,fullPath,mid,ex,List.append_assoc]
  have W2 : W=(en::E)++V := by simp [W,V,J,fullPath,mid,en,List.append_assoc]
  have left : ∀ u∈g.vs, counts W u=counts U u := by
    intro u hu
    have noth := disj u hu
    have hne_z : u≠z := fun e => noth (e ▸ hz)
    have hne_r : u≠r := fun e => hr (e ▸ hu)
    simp [W1,count_append,count_outside hS noth,ex,at_port_outside hne_z hne_r]
  have right : ∀ u∈h.vs, counts W u=counts V u := by
    intro u hu
    have notg : u∉g.vs := fun hmem => disj u hmem hu
    have hne_l : u≠l := fun e => hl (e ▸ hu)
    have hne_f : u≠f := fun e => notg (e ▸ hf)
    simp [W2,count_append,count_outside hs notg,en,at_port_outside hne_l hne_f]
  refine ⟨J,by simp [J,mid,joinPart,he,hF],?_,by simp [joinPart,hf],by simp [joinPart,hz],?_,?_,?_,?_,?_⟩
  · change Supported (E++([mid]++F)) (g.vs++h.vs)
    exact supported_append (supported_mono (fun u hu => List.mem_append_left _ hu) hs)
      (supported_append (supported_port (List.mem_append_left _ ha) (List.mem_append_right _ hb))
        (supported_mono (fun u hu => List.mem_append_right _ hu) hS))
  · simp [joinPart,houtl,hl]
  · simp [joinPart,hr,houtr]
  · change counts W z=q
    rw [right z hz]; exact hq
  · change robust p (counts W f)
    rw [left f hf]; exact hp
  · change ProperOn (E++([mid]++F)) (counts W)
    apply proper_append (proper_congr hs left hpr)
    apply proper_append _ (proper_congr hS right hPR)
    apply proper_port
    rw [left a ha,right b hb,ht]
    exact hT

theorem realize_cycle {g : Part} {r f z : Nat} {x y : Color} {p q : Count}
    (hg : WReal g r f z r x p y q) (hclose : robust q p) : DReal (cyclePart g r f z) r p (add (unit x) (unit y)) := by
  obtain ⟨E,he,hs,hf,hz,hr,_,hq,hp,hprop⟩ := hg
  let U := fullPath E r f z r x y
  have pr : counts U r=add (unit x) (unit y) := by simp [U,fullPath,count_append,count_outside hs hr]
  have hrf : r≠f := fun e => hr (e ▸ hf)
  have hrz : r≠z := fun e => hr (e ▸ hz)
  have eq : ∀ u∈g.vs, override (counts U) r p u=counts U u := by
    intro u hu; have hur : u≠r := fun e => hr (e ▸ hu)
    simp [override,hur]
  refine ⟨U,by simp [U,fullPath,cyclePart,he],?_,by simp [cyclePart],pr,?_⟩
  · change Supported ([port r f x]++(E++[port z r y])) (r::g.vs)
    exact supported_append (supported_port (by simp) (by simp [hf]))
      (supported_append (supported_mono (fun u hu => List.mem_cons_of_mem _ hu) hs)
        (supported_port (by simp [hz]) (by simp)))
  · change ProperOn ([port r f x]++(E++[port z r y])) (override (counts U) r p)
    apply proper_append
    · apply proper_port; simpa [override,Ne.symm hrf] using hp
    · apply proper_append (proper_congr hs eq hprop)
      apply proper_port; simpa [override,Ne.symm hrz,show counts U z=q from hq] using hclose

-- The exact edge-list interpretation of every admissible abstract labeling.
theorem dec_real {d : Dec} (L : DLabel d) : ∀ p r g, valid L p → DShape d r g → DReal g r p (rootCount L) := by
  induction L using DLabel.rec (motive_2 := fun w W => ∀ p l f z r g,
    walkValid W p → WShape w l f z r g → WReal g l f z r (firstColor W) p (lastColor W) (lastCount W)) with
  | empty =>
    intro p r g _ sh; change g=leafPart r at sh; subst g; exact realize_leaf r p
  | @merge a b A B ha hb =>
    intro p r g hv sh
    obtain ⟨h,i,rfl,sha,shb,meet⟩ := sh
    exact realize_merge (ha p r h hv.1 sha) (hb p r i hv.2 shb) meet
  | @bridge a x A ha =>
    intro p r g hv sh
    obtain ⟨v,h,rfl,sha,hout⟩ := sh
    exact realize_bridge (ha _ v h hv.1 sha) hout hv.2
  | @cycle w a W A y hw ha =>
    intro p r g hv sh
    obtain ⟨f,z,m,h,i,rfl,shw,sha,hm,hr,apart⟩ := sh
    have H := hw p r f m z h hv.1 shw
    have I := realize_one (ha _ z i hv.2.1 sha) hm hr hv.2.2.1
    have J := realize_join H I apart hr (by obtain ⟨_,_,_,_,_,hout,_,_,_,_⟩ := H; exact hout)
    -- For the outer root, the initial exterior vertex is also the final one.
    exact realize_cycle J hv.2.2.2
  | @one a A x y ha p l f z r g hv sh =>
    obtain ⟨rfl,sha,hl,hr⟩ := sh
    exact realize_one (ha _ f g hv.1 sha) hl hr hv.2
  | @snoc w a W A y hw ha p l f z r g hv sh =>
    obtain ⟨m,h,i,rfl,shw,sha,hm,hr,apart,hl,hr'⟩ := sh
    exact realize_join (hw p l f m z h hv.1 shw) (realize_one (ha _ z i hv.2.1 sha) hm hr hv.2.2) apart hl hr'

#print axioms dec_real

-- Recover a single global edge-label function from a colored edge list.
def paint (E : List Edge) (f : Edge → Color) : List CE := E.map (fun e => ⟨e,f e⟩)

theorem paint_congr {E : List Edge} {f g : Edge → Color} (h : ∀ e∈E, f e=g e) : paint E f=paint E g := by
  unfold paint
  apply List.map_congr_left
  intro e he; rw [h e he]

theorem label_function (E : List CE) (hn : (erase E).Nodup) : ∃ f : Edge → Color, paint (erase E) f=E := by
  induction E with
  | nil => exact ⟨fun _ => .red,rfl⟩
  | cons e E ih =>
    have h := List.nodup_cons.mp hn
    obtain ⟨f,hf⟩ := ih h.2
    let g : Edge → Color := fun k => if k=e.e then e.c else f k
    refine ⟨g,?_⟩
    have ht : paint (erase E) g=paint (erase E) f := paint_congr (fun k hk => by
      have hn : k≠e.e := fun he => h.1 (he ▸ hk)
      simp [g,hn])
    change CE.mk e.e (g e.e) :: paint (erase E) g = e::E
    rw [ht,hf]
    have he : g e.e=e.c := by simp [g]
    rw [he]

def labelCount (G : List Edge) (f : Edge → Color) (v : Nat) : Count := counts (paint G f) v

def incidentCount (G : List Edge) (f : Edge → Color) (v : Nat) (c : Color) : Nat :=
  (G.filter (fun e => decide (Incident e v ∧ f e=c))).length

theorem counts_literal (G : List Edge) (f : Edge → Color) (v : Nat) : labelCount G f v =
    ⟨incidentCount G f v .red,incidentCount G f v .green,incidentCount G f v .blue⟩ := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    change add (atEdge ⟨e,f e⟩ v) (labelCount G f v) = _
    rw [ih]
    by_cases h : Incident e v
    · cases hc : f e <;> simp [atEdge,h,hc,unit,add,incidentCount,Nat.add_comm]
    · simp [atEdge,h,incidentCount]

theorem counts_perm {E F : List CE} (h : E.Perm F) (v : Nat) : counts E v=counts F v := by
  induction h with
  | nil => rfl
  | cons e _ ih => simp [ih]
  | swap a b E => simp [add_left_comm]
  | trans _ _ h1 h2 => exact h1.trans h2

theorem labelCount_perm {E F : List Edge} (h : E.Perm F) (f : Edge → Color) (v : Nat) : labelCount E f v=labelCount F f v := counts_perm (h.map _) v

-- The numerical size parameter is not a substitute for graph order: show
-- explicitly that three distinct actual vertices force decSize at least two.
theorem zero_shape {d : Dec} (hs : decSize d=0) {r : Nat} {g : Part} (sh : DShape d r g) : ∀ v∈g.vs, v=r := by
  induction d using Dec.rec (motive_2 := fun _ => True) generalizing r g with
  | empty => subst g; simp [leafPart]
  | merge a b ha hb =>
    obtain ⟨h,i,rfl,sha,shb,_⟩ := sh
    have H : decSize a=0 ∧ decSize b=0 := by simp [decSize] at hs; exact hs
    intro v hv; rcases List.mem_append.mp hv with hv|hv
    · exact ha H.1 sha v hv
    · exact hb H.2 shb v hv
  | bridge a ha => simp [decSize] at hs
  | cycle w a hw ha => simp [decSize] at hs
  | one => trivial
  | snoc => trivial

theorem small_shape {d : Dec} (hs : decSize d≤1) {r : Nat} {g : Part} (sh : DShape d r g) : ∃ u : Nat, ∀ v∈g.vs, v=r ∨ v=u := by
  induction d using Dec.rec (motive_2 := fun _ => True) generalizing r g with
  | empty => subst g; exact ⟨r,by simp [leafPart]⟩
  | merge a b ha hb =>
    obtain ⟨h,i,rfl,sha,shb,_⟩ := sh
    change decSize a+decSize b≤1 at hs
    by_cases H : decSize a=0
    · obtain ⟨u,hu⟩ := hb (by omega) shb
      refine ⟨u,?_⟩; intro v hv
      rcases List.mem_append.mp hv with hv|hv
      · exact Or.inl (zero_shape H sha v hv)
      · exact hu v hv
    · have H' : decSize b=0 := by omega
      obtain ⟨u,hu⟩ := ha (by omega) sha
      refine ⟨u,?_⟩; intro v hv
      rcases List.mem_append.mp hv with hv|hv
      · exact hu v hv
      · exact Or.inl (zero_shape H' shb v hv)
  | bridge a ha =>
    obtain ⟨v,h,rfl,sha,_⟩ := sh
    have H : decSize a=0 := by simp [decSize] at hs; exact hs
    refine ⟨v,?_⟩; intro u hu
    rcases List.mem_cons.mp hu with hu|hu
    · exact Or.inl hu
    · exact Or.inr (zero_shape H sha u hu)
  | cycle w a hw ha => have h := walkSize_pos w; simp [decSize] at hs; omega
  | one => trivial
  | snoc => trivial

def AtLeastThree (V : List Nat) : Prop := ∃ a b c, a∈V ∧ b∈V ∧ c∈V ∧ a≠b ∧ a≠c ∧ b≠c

theorem size_of_three {d : Dec} {r : Nat} {g : Part} (sh : DShape d r g) (ht : AtLeastThree g.vs) : 2≤decSize d := by
  by_cases hn : 2≤decSize d
  · exact hn
  exfalso
  obtain ⟨u,hu⟩ := small_shape (by omega) sh
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := ht
  rcases hu a ha with h|h <;> rcases hu b hb with h'|h' <;> rcases hu c hc with h''|h'' <;> omega

theorem literal_cactus (C : CactusWord64.WordCertificate) {d : Dec} {r : Nat} {g : Part} {G : List Edge}
    (sh : DShape d r g) (hG : g.es.Perm G) (hn : G.Nodup) (ht : AtLeastThree g.vs) :
    ∃ f : Edge → Color, ∀ e∈G, robust (labelCount G f e.1) (labelCount G f e.2) := by
  obtain ⟨L,hL⟩ := CactusWord64.robust_all C d (size_of_three sh ht)
  obtain ⟨E,he,hs,hr,hcnt,hprop⟩ := dec_real L _ r g hL sh
  have hn' : (erase E).Nodup := by rw [he]; exact hG.nodup_iff.mpr hn
  obtain ⟨f,hf⟩ := label_function E hn'
  have heq : ∀ v, override (counts E) r (rootCount L) v=counts E v := by
    intro v; by_cases H : v=r <;> simp [override,H,hcnt]
  have hc : ∀ v, labelCount G f v=counts E v := by
    intro v
    have h := labelCount_perm (show (erase E).Perm G from he ▸ hG) f v
    simpa [labelCount,hf] using h.symm
  refine ⟨f,?_⟩
  intro e hm
  have hm' : e∈erase E := by rw [he]; exact hG.mem_iff.mpr hm
  obtain ⟨ce,hce,heq'⟩ := List.mem_map.mp hm'
  have h := hprop ce hce
  rw [heq,heq',heq] at h
  simpa [hc] using h

#print axioms label_function
#print axioms counts_literal
#print axioms size_of_three
#print axioms literal_cactus
end CactusGraph64
