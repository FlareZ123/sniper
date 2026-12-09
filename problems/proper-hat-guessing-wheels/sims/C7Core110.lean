import Std
import Std.Tactic
import Std.Sat.CNF.Dimacs
import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

/-! Arbitrary proper hat strategies on the seven-cycle. No stationarity,
color-equivariance or restricted rule form is assumed. The finite formulas
below are generated from the literal game, not imported DIMACS strings. -/
namespace C7Core110
open Std.Sat Std.Tactic.BVDecide
set_option maxHeartbeats 3000000
abbrev Vertex := Fin 7
abbrev World (q : Nat) := Vertex → Fin q
abbrev Rule (q : Nat) := Vertex → Fin q → Fin q → Fin q
abbrev C := Fin 5

def next (i : Vertex) : Vertex := i+1
def prev (i : Vertex) : Vertex := i-1
def Proper {q : Nat} (w : World q) : Prop := ∀ i, w i ≠ w (next i)
def Legal {q : Nat} (f : Rule q) : Prop := ∀ i a c, f i a c ≠ a ∧ f i a c ≠ c
def Wins {q : Nat} (f : Rule q) : Prop := ∀ w : World q, Proper w → ∃ i, f i (w (prev i)) (w (next i)) = w i
def CanWin (q : Nat) : Prop := ∃ f : Rule q, Wins f
def WinsOn (B : List C) (f : Rule 5) : Prop := ∀ w : World 5, Proper w → w 0 ∈ B → ∃ i, f i (w (prev i)) (w (next i))=w i

def mkWorld {q : Nat} (a b c d e f g : Fin q) : World q := fun i =>
  if i=0 then a else if i=1 then b else if i=2 then c else if i=3 then d else if i=4 then e else if i=5 then f else g

private theorem vertex_cases (i : Vertex) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by
  have h := i.isLt
  have hh : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 ∨ i.val=6 := by omega
  rcases hh with hh|hh|hh|hh|hh|hh|hh
  all_goals first | exact Or.inl (Fin.ext hh) | exact Or.inr (Or.inl (Fin.ext hh)) | exact Or.inr (Or.inr (Or.inl (Fin.ext hh))) | exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext hh)))) | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext hh))))) | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext hh)))))) | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext hh))))))

theorem world_eq {q : Nat} (w : World q) : mkWorld (w 0) (w 1) (w 2) (w 3) (w 4) (w 5) (w 6)=w := by
  funext i
  rcases vertex_cases i with h|h|h|h|h|h|h <;> subst i <;> simp [mkWorld]

def center4 (a c : Fin 4) : Fin 4 :=
  if (0 : Fin 4) ≠ a ∧ 0 ≠ c ∧ a ≠ 0+1 ∧ c ≠ 0+2 then 0 else
  if (1 : Fin 4) ≠ a ∧ 1 ≠ c ∧ a ≠ 1+1 ∧ c ≠ 1+2 then 1 else
  if (2 : Fin 4) ≠ a ∧ 2 ≠ c ∧ a ≠ 2+1 ∧ c ≠ 2+2 then 2 else 3

def rule4 : Rule 4 := fun i a c => if i=0 then c+1 else if i=1 then center4 a c else if i=2 then a+2 else 0
private theorem triple4 : ∀ a b c : Fin 4, a≠b → b≠c → b+1=a ∨ center4 a c=b ∨ b+2=c := by decide

theorem win4 : CanWin 4 := by
  refine ⟨rule4,?_⟩
  intro w hp
  have h01 : w 0 ≠ w 1 := hp 0
  have h12 : w 1 ≠ w 2 := hp 1
  rcases triple4 (w 0) (w 1) (w 2) h01 h12 with h|h|h
  · exact ⟨0,h⟩
  · exact ⟨1,h⟩
  · exact ⟨2,h⟩

def embed {k q : Nat} (h : k≤q) (c : Fin k) : Fin q := ⟨c.val,Nat.lt_of_lt_of_le c.isLt h⟩
def cut {k q : Nat} (hk : 0<k) (c : Fin q) : Fin k := if hc:c.val<k then ⟨c.val,hc⟩ else ⟨0,hk⟩
private theorem embed_injective {k q : Nat} (h : k≤q) {a b : Fin k} : embed h a=embed h b → a=b := by
  intro he; exact Fin.ext (congrArg (fun c : Fin q => c.val) he)
private theorem cut_embed {k q : Nat} (hk : 0<k) (h : k≤q) (c : Fin k) : cut hk (embed h c)=c := by simp [cut,embed,c.isLt]

theorem monotone {k q : Nat} (hk : 0<k) (h : k≤q) : CanWin q → CanWin k := by
  rintro ⟨f,hf⟩
  refine ⟨fun i a c => cut hk (f i (embed h a) (embed h c)),?_⟩
  intro w hw
  let w' : World q := fun i => embed h (w i)
  have hp : Proper w' := fun i he => hw i (embed_injective h he)
  obtain ⟨i,hi⟩ := hf w' hp
  refine ⟨i,?_⟩
  change cut hk (f i (embed h (w (prev i))) (embed h (w (next i))))=w i
  change f i (embed h (w (prev i))) (embed h (w (next i)))=embed h (w i) at hi
  rw [hi,cut_embed]

def fallback5 (a c : C) : C := if (0:C)≠a ∧ 0≠c then 0 else if (1:C)≠a ∧ 1≠c then 1 else 2
private theorem fallback5_legal : ∀ a c, fallback5 a c≠a ∧ fallback5 a c≠c := by decide
def normalize5 (f : Rule 5) : Rule 5 := fun i a c => if f i a c≠a ∧ f i a c≠c then f i a c else fallback5 a c

theorem normalize5_legal (f : Rule 5) : Legal (normalize5 f) := by
  intro i a c; unfold normalize5; split
  · assumption
  · exact fallback5_legal a c
private theorem prev_next : ∀ i : Vertex, next (prev i)=i := by decide

theorem normalize5_wins {f : Rule 5} (h : Wins f) : Wins (normalize5 f) := by
  intro w hw
  obtain ⟨i,hi⟩ := h w hw
  have h1 : w i ≠ w (prev i) := by
    have h' := hw (prev i); rw [prev_next] at h'; exact Ne.symm h'
  have h2 := hw i
  exact ⟨i,by simp [normalize5,hi,h1,h2]⟩

-- Exact actual symmetries; these transform entire arbitrary strategies.
structure ColorPerm where
  forward : C → C
  backward : C → C
  left : ∀ a, backward (forward a)=a
  right : ∀ a, forward (backward a)=a

theorem ColorPerm.inj (p : ColorPerm) {a b : C} (h : p.forward a=p.forward b) : a=b := by
  have := congrArg p.backward h; simpa [p.left] using this
private theorem ColorPerm.binj (p : ColorPerm) {a b : C} (h : p.backward a=p.backward b) : a=b := by
  have := congrArg p.forward h; simpa [p.right] using this

def colorTransport (p : ColorPerm) (f : Rule 5) : Rule 5 := fun i a c => p.forward (f i (p.backward a) (p.backward c))

theorem colorTransport_wins (p : ColorPerm) (f : Rule 5) (h : Wins f) : Wins (colorTransport p f) := by
  intro w hw
  let w' : World 5 := fun i => p.backward (w i)
  have hp : Proper w' := fun i he => hw i (p.binj he)
  obtain ⟨i,hi⟩ := h w' hp
  change f i (p.backward (w (prev i))) (p.backward (w (next i)))=p.backward (w i) at hi
  exact ⟨i,by simp [colorTransport,hi,p.right]⟩

theorem colorTransport_legal (p : ColorPerm) (f : Rule 5) (h : Legal f) : Legal (colorTransport p f) := by
  intro i a c
  constructor
  · intro he; apply (h i (p.backward a) (p.backward c)).1
    have := congrArg p.backward he; simpa [colorTransport,p.left] using this
  · intro he; apply (h i (p.backward a) (p.backward c)).2
    have := congrArg p.backward he; simpa [colorTransport,p.left] using this

def shift (v : Vertex) (f : Rule 5) : Rule 5 := fun i a c => f (i+v) a c
private theorem shift_legal (v : Vertex) (f : Rule 5) (h : Legal f) : Legal (shift v f) := fun i a c => h (i+v) a c
private theorem shift_next : ∀ i v : Vertex, next (i-v)=next i-v := by decide
private theorem shift_prev : ∀ i v : Vertex, prev (i-v)=prev i-v := by decide
private theorem shift_cancel : ∀ i v : Vertex, i-v+v=i := by decide

theorem shift_wins (v : Vertex) (f : Rule 5) (h : Wins f) : Wins (shift v f) := by
  intro w hw
  let w' : World 5 := fun i => w (i-v)
  have hp : Proper w' := by
    intro i he; change w (i-v)=w (next i-v) at he
    rw [← shift_next] at he; exact hw (i-v) he
  obtain ⟨i,hi⟩ := h w' hp
  change f i (w (prev i-v)) (w (next i-v))=w (i-v) at hi
  exact ⟨i-v,by simpa [shift,shift_cancel,shift_prev,shift_next] using hi⟩

def skip (c : C) (j : Fin 4) : C := if j.val<c.val then ⟨j.val,by omega⟩ else ⟨j.val+1,by omega⟩
def toZero (c a : C) : C := if a=c then 0 else if h:a.val<c.val then ⟨a.val+1,by have := c.isLt; omega⟩ else a
def fromZero (c a : C) : C := if h:a.val=0 then c else skip c ⟨a.val-1,by omega⟩
private theorem zero_left : ∀ c a : C, fromZero c (toZero c a)=a := by decide
private theorem zero_right : ∀ c a : C, toZero c (fromZero c a)=a := by decide
private theorem from_zero_center : ∀ c : C, fromZero c 0=c := by decide
private theorem from_zero_skip : ∀ c : C, ∀ j : Fin 4, fromZero c (skip 0 j)=skip c j := by decide
def zeroPerm (c : C) : ColorPerm := ⟨toZero c,fromZero c,zero_left c,zero_right c⟩

-- All assignments are typed by literal legal/illegal output atoms.
structure Atom where
  i : Vertex
  a : C
  c : C
  b : C
  deriving DecidableEq

def encode (v : Atom) : Nat := ((v.i.val*5+v.a.val)*5+v.c.val)*5+v.b.val

theorem encode_inj {x y : Atom} (h : encode x=encode y) : x=y := by
  rcases x with ⟨i,a,c,b⟩; rcases y with ⟨i',a',c',b'⟩
  simp only [encode] at h
  have hi : i.val=i'.val := by omega
  have ha : a.val=a'.val := by omega
  have hc : c.val=c'.val := by omega
  have hb : b.val=b'.val := by omega
  rw [Fin.ext hi,Fin.ext ha,Fin.ext hc,Fin.ext hb]

abbrev RawClause := List (Atom × Bool)
abbrev RawCNF := List RawClause
abbrev Assignment := Atom → Bool
def RawClauseSat (a : Assignment) (c : RawClause) : Prop := ∃ x∈c, a x.1=x.2
def RawSat (a : Assignment) (cs : RawCNF) : Prop := ∀ c∈cs, RawClauseSat a c
def mkCNF (cs : RawCNF) : CNF Atom := ⟨(cs.map CNF.Clause.ofLiterals).toArray⟩
def dimCNF (cs : RawCNF) : CNF Nat := (mkCNF cs).relabel encode

theorem raw_to_sat {a : Assignment} {cs : RawCNF} (h : RawSat a cs) : (mkCNF cs).Sat a := by
  apply CNF.sat_of_all_mem_sat
  intro c hc
  simp [mkCNF,CNF.Internal.mem_iff] at hc
  obtain ⟨d,hd,rfl⟩ := hc
  simpa [CNF.Clause.sat_iff_exists_mem_eq,RawClauseSat,Membership.mem] using h d hd

theorem no_raw_sat {cs : RawCNF} (h : (dimCNF cs).Unsat) (a : Assignment) : ¬RawSat a cs := by
  have hu : (mkCNF cs).Unsat := (CNF.unsat_relabel_iff (fun _ _ h => encode_inj h)).mp h
  intro hs; exact CNF.unsat_iff_not_sat.mp hu a (raw_to_sat hs)

private theorem raw_append {a : Assignment} {x y : RawCNF} (hx : RawSat a x) (hy : RawSat a y) : RawSat a (x++y) := by
  intro c hc; rcases List.mem_append.mp hc with h|h
  · exact hx c h
  · exact hy c h
private theorem raw_flatMap {a : Assignment} {xs : List α} {g : α → RawCNF} (h : ∀ x∈xs, RawSat a (g x)) : RawSat a (xs.flatMap g) := by
  intro c hc; obtain ⟨x,hx,hc⟩ := List.mem_flatMap.mp hc; exact h x hx c hc
private theorem raw_map {a : Assignment} {xs : List α} {g : α → RawClause} (h : ∀ x∈xs, RawClauseSat a (g x)) : RawSat a (xs.map g) := by
  intro c hc; obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hc; exact h x hx
private theorem raw_single {a : Assignment} {c : RawClause} (h : RawClauseSat a c) : RawSat a [c] := by
  intro d hd; simpa [List.mem_singleton.mp hd] using h

-- All proper worlds and all legal observations. The completeness proof
-- below checks the reverse direction as well as UNSAT soundness.
def allWorlds : List (World 5) :=
  (List.finRange 5).flatMap fun a => (List.finRange 5).flatMap fun b =>
  (List.finRange 5).flatMap fun c => (List.finRange 5).flatMap fun d =>
  (List.finRange 5).flatMap fun e => (List.finRange 5).flatMap fun f =>
  (List.finRange 5).map fun g => mkWorld a b c d e f g

theorem world_mem (w : World 5) : w ∈ allWorlds := by
  unfold allWorlds
  apply List.mem_flatMap.mpr
  refine ⟨w 0,List.mem_finRange _,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨w 1,List.mem_finRange _,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨w 2,List.mem_finRange _,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨w 3,List.mem_finRange _,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨w 4,List.mem_finRange _,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨w 5,List.mem_finRange _,?_⟩
  apply List.mem_map.mpr
  exact ⟨w 6,List.mem_finRange _,world_eq w⟩

def properB (w : World 5) : Bool := (List.finRange 7).all (fun i => w i != w (next i))
private theorem proper_of_B {w : World 5} (h : properB w=true) : Proper w := by
  intro i; have hh := List.all_eq_true.mp h i (List.mem_finRange i); simpa using hh
private theorem B_of_proper {w : World 5} (h : Proper w) : properB w=true := by
  apply List.all_eq_true.mpr
  intro i _; simpa using h i

def outputs (a c : C) : List C := (List.finRange 5).filter (fun b => b != a && b != c)
def positiveRow (i : Vertex) (a c : C) : RawClause := (outputs a c).map (fun b => (⟨i,a,c,b⟩,true))
def negativePair (i : Vertex) (a c b d : C) : RawClause := [(⟨i,a,c,b⟩,false),(⟨i,a,c,d⟩,false)]
def rowRaw (i : Vertex) (a c : C) : RawCNF :=
  [positiveRow i a c] ++
  ((List.finRange 5).flatMap fun b => ((List.finRange 5).filter (fun d => b.val<d.val)).map (negativePair i a c b))
def worldRaw (w : World 5) : RawClause := (List.finRange 7).map (fun i => (⟨i,w (prev i),w (next i),w i⟩,true))
def allRows : RawCNF := (List.finRange 7).flatMap fun i => (List.finRange 5).flatMap fun a => (List.finRange 5).flatMap (rowRaw i a)
def baseRaw (B : List C) : RawCNF := allRows ++ ((allWorlds.filter (fun w => properB w && B.contains (w 0))).map worldRaw)
def assign (f : Rule 5) (v : Atom) : Bool := decide (f v.i v.a v.c=v.b)

private theorem row_sat (f : Rule 5) (hl : Legal f) (i : Vertex) (a c : C) : RawSat (assign f) (rowRaw i a c) := by
  unfold rowRaw
  apply raw_append
  · apply raw_single
    refine ⟨(⟨i,a,c,f i a c⟩,true),?_,by simp [assign]⟩
    apply List.mem_map.mpr
    exact ⟨_,by simp [outputs,(hl i a c).1,(hl i a c).2],rfl⟩
  · apply raw_flatMap
    intro b _; apply raw_map; intro d hd
    have hbd : b≠d := by
      have hh := (List.mem_filter.mp hd).2
      intro he; subst d; simp at hh
    by_cases h : f i a c=b
    · have hn : f i a c≠d := fun he => hbd (h.symm.trans he)
      exact ⟨(⟨i,a,c,d⟩,false),by simp [negativePair],by simp [assign,hn]⟩
    · exact ⟨(⟨i,a,c,b⟩,false),by simp [negativePair],by simp [assign,h]⟩

theorem base_sat (f : Rule 5) (hl : Legal f) (hw : WinsOn B f) : RawSat (assign f) (baseRaw B) := by
  unfold baseRaw allRows
  apply raw_append
  · apply raw_flatMap; intro i _; apply raw_flatMap; intro a _; apply raw_flatMap; intro c _; exact row_sat f hl i a c
  · apply raw_map; intro w hh
    have hh' := (List.mem_filter.mp hh).2
    simp only [Bool.and_eq_true] at hh'
    have hp : properB w=true := hh'.1
    have hb : w 0 ∈ B := by simpa using hh'.2
    obtain ⟨i,hi⟩ := hw w (proper_of_B hp) hb
    exact ⟨(⟨i,w (prev i),w (next i),w i⟩,true),List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩,by simp [assign,hi]⟩

private theorem row_of_base {a : Assignment} {B : List C} (h : RawSat a (baseRaw B)) (i : Vertex) (x y : C) : RawSat a (rowRaw i x y) := by
  intro c hc; apply h; apply List.mem_append_left
  unfold allRows
  exact List.mem_flatMap.mpr ⟨i,List.mem_finRange _,List.mem_flatMap.mpr ⟨x,List.mem_finRange _,List.mem_flatMap.mpr ⟨y,List.mem_finRange _,hc⟩⟩⟩

private theorem positive_of_row {a : Assignment} {i : Vertex} {x y : C} (h : RawSat a (rowRaw i x y)) : ∃ b, b≠x ∧ b≠y ∧ a ⟨i,x,y,b⟩=true := by
  obtain ⟨l,hl,he⟩ := h (positiveRow i x y) (by simp [rowRaw])
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hl
  simp [outputs] at hb
  exact ⟨b,hb.1,hb.2,he⟩

private theorem unique_of_row {a : Assignment} {i : Vertex} {x y b d : C} (h : RawSat a (rowRaw i x y)) (hb : a ⟨i,x,y,b⟩=true) (hd : a ⟨i,x,y,d⟩=true) : b=d := by
  apply Classical.byContradiction
  intro hn
  have hh : b.val<d.val ∨ d.val<b.val := by
    have hv : b.val≠d.val := fun he => hn (Fin.ext he)
    omega
  rcases hh with hh|hh
  · have hm : negativePair i x y b d ∈ rowRaw i x y := by
      unfold rowRaw
      apply List.mem_append_right
      exact List.mem_flatMap.mpr ⟨b,List.mem_finRange _,List.mem_map.mpr ⟨d,by simp [hh],rfl⟩⟩
    obtain ⟨l,hl,he⟩ := h _ hm
    simp [negativePair] at hl
    rcases hl with rfl|rfl <;> simp_all
  · have hm : negativePair i x y d b ∈ rowRaw i x y := by
      unfold rowRaw
      apply List.mem_append_right
      exact List.mem_flatMap.mpr ⟨d,List.mem_finRange _,List.mem_map.mpr ⟨b,by simp [hh],rfl⟩⟩
    obtain ⟨l,hl,he⟩ := h _ hm
    simp [negativePair] at hl
    rcases hl with rfl|rfl <;> simp_all

theorem base_complete {a : Assignment} {B : List C} (h : RawSat a (baseRaw B)) : ∃ f : Rule 5, Legal f ∧ WinsOn B f := by
  classical
  let f : Rule 5 := fun i x y => Classical.choose (positive_of_row (row_of_base h i x y))
  have hf : ∀ i x y, f i x y≠x ∧ f i x y≠y ∧ a ⟨i,x,y,f i x y⟩=true := fun i x y => Classical.choose_spec (positive_of_row (row_of_base h i x y))
  refine ⟨f,fun i x y => ⟨(hf i x y).1,(hf i x y).2.1⟩,?_⟩
  intro w hw hB
  have hm : worldRaw w ∈ baseRaw B := by
    unfold baseRaw
    apply List.mem_append_right
    exact List.mem_map.mpr ⟨w,List.mem_filter.mpr ⟨world_mem w,by simp [B_of_proper hw,hB]⟩,rfl⟩
  obtain ⟨l,hl,he⟩ := h _ hm
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp hl
  exact ⟨i,unique_of_row (row_of_base h i _ _) (hf i _ _).2.2 he⟩

theorem base_iff (B : List C) : (∃ a, RawSat a (baseRaw B)) ↔ ∃ f : Rule 5, Legal f ∧ WinsOn B f := by
  constructor
  · rintro ⟨a,ha⟩; exact base_complete ha
  · rintro ⟨f,hl,hw⟩; exact ⟨assign f,base_sat f hl hw⟩

-- A list of alternative masks is safe only after its own UNSAT check.
-- Masks need not be feasible. They are necessary alternatives, not assumed facts.
def maskBits (m : Nat) : List (Fin 16) := (List.finRange 16).filter (fun k => m.testBit k.val)
def maskA (c : C) (k : Fin 16) : C := skip c ⟨k.val/4,by omega⟩
def maskB (c : C) (k : Fin 16) : C := skip c ⟨k.val%4,by omega⟩
def hitAt (f : Rule 5) (i : Vertex) (c : C) (k : Fin 16) : Prop := f i (maskA c k) (maskB c k)=c
def ContainsMask (ms : List Nat) (f : Rule 5) (i : Vertex) (c : C) : Prop := ∃ m∈ms, ∀ k∈maskBits m, hitAt f i c k
def hitVar (i : Vertex) (c : C) (k : Fin 16) : Atom := ⟨i,maskA c k,maskB c k,c⟩
def forbidMask (m : Nat) : RawClause := (maskBits m).map (fun k => (hitVar 0 0 k,false))
def maskRaw (ms : List Nat) : RawCNF := baseRaw [0] ++ ms.map forbidMask

theorem mask_central (ms : List Nat) (hu : (dimCNF (maskRaw ms)).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f) : ContainsMask ms f 0 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  apply no_raw_sat hu (assign f)
  apply raw_append
  · exact base_sat f hl (fun w hp _ => hw w hp)
  · apply raw_map
    intro m hm
    have hmiss : ¬∀ k∈maskBits m, hitAt f 0 0 k := fun h => hn ⟨m,hm,h⟩
    have hex : ∃ k∈maskBits m, ¬hitAt f 0 0 k := by
      apply Classical.byContradiction
      intro hn'
      apply hmiss
      intro k hk
      apply Classical.byContradiction
      intro hkn
      exact hn' ⟨k,hk,hkn⟩
    obtain ⟨k,hk,hkn⟩ := hex
    refine ⟨(hitVar 0 0 k,false),List.mem_map.mpr ⟨k,hk,rfl⟩,?_⟩
    unfold hitAt at hkn
    simp [hitVar,assign,hkn]

theorem mask_all (ms : List Nat) (hu : (dimCNF (maskRaw ms)).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f) (i : Vertex) (c : C) : ContainsMask ms f i c := by
  let g := colorTransport (zeroPerm c) (shift i f)
  obtain ⟨m,hm,hh⟩ := mask_central ms hu g (colorTransport_legal _ _ (shift_legal i f hl)) (colorTransport_wins _ _ (shift_wins i f hw))
  refine ⟨m,hm,?_⟩
  intro k hk
  have h := hh k hk
  change toZero c (f (0+i) (fromZero c (maskA 0 k)) (fromZero c (maskB 0 k)))=0 at h
  rw [show (0:Vertex)+i=i from Fin.zero_add i] at h
  simp only [maskA,maskB,from_zero_skip] at h
  have hh' := congrArg (fromZero c) h
  simpa [zero_left,from_zero_center,hitAt,maskA,maskB] using hh'

def cutOK (ms : List Nat) (b : Nat) : Bool := ms.all (fun m => (maskBits m).any (fun k => !(b.testBit k.val)))
def validCuts (ms bs : List Nat) : List Nat := bs.filter (cutOK ms)
def maskCut (i : Vertex) (c : C) (b : Nat) : RawClause := ((List.finRange 16).filter (fun k => !(b.testBit k.val))).map (fun k => (hitVar i c k,true))
def allCuts (ms bs : List Nat) (i : Vertex) (c : C) : RawCNF := (validCuts ms bs).map (maskCut i c)

theorem cuts_sat (ms bs : List Nat) (f : Rule 5) (i : Vertex) (c : C) (h : ContainsMask ms f i c) : RawSat (assign f) (allCuts ms bs i c) := by
  apply raw_map
  intro b hb
  obtain ⟨m,hm,hh⟩ := h
  have hok : cutOK ms b=true := (List.mem_filter.mp hb).2
  have hsome := List.all_eq_true.mp hok m hm
  obtain ⟨k,hk,hkb⟩ := List.any_eq_true.mp hsome
  refine ⟨(hitVar i c k,true),?_,?_⟩
  · exact List.mem_map.mpr ⟨k,by simp [hkb],rfl⟩
  · have hhit := hh k hk
    unfold hitAt at hhit
    simp [hitVar,assign,hhit]

def fullRaw (ms bs : List Nat) : RawCNF := baseRaw (List.finRange 5) ++ ((List.finRange 7).flatMap fun i => (List.finRange 5).flatMap (allCuts ms bs i))

theorem full_no_win (ms bs : List Nat) (hm : (dimCNF (maskRaw ms)).Unsat) (hf : (dimCNF (fullRaw ms bs)).Unsat) : ¬CanWin 5 := by
  rintro ⟨f,h⟩
  let g := normalize5 f
  have hl := normalize5_legal f
  have hw := normalize5_wins h
  apply no_raw_sat hf (assign g)
  apply raw_append
  · exact base_sat g hl (fun w hp _ => hw w hp)
  · apply raw_flatMap; intro i _; apply raw_flatMap; intro c _
    exact cuts_sat ms bs g i c (mask_all ms hm g hl hw i c)

theorem exact_from_five (h5 : ¬CanWin 5) : CanWin 4 ∧ ∀ q, 5≤q → ¬CanWin q := by
  refine ⟨win4,?_⟩; intro q hq hwin; exact h5 (monotone (by decide : 0<5) hq hwin)

#print axioms win4
#print axioms monotone
#print axioms normalize5_wins
#print axioms world_mem
#print axioms encode_inj
#print axioms base_iff
#print axioms mask_all
#print axioms full_no_win
#print axioms exact_from_five
end C7Core110
