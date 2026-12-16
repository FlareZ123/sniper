import C5Core97
import C5MaskData97
import Std.Sat.CNF.Dimacs
import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

namespace C5Full97
open C5Review97 Std.Sat Std.Tactic.BVDecide
set_option maxHeartbeats 2000000

-- All transport lemmas concern arbitrary local functions, not symmetric strategies.
structure ColorPerm where
  forward : Fin 5 → Fin 5
  backward : Fin 5 → Fin 5
  left : ∀ a, backward (forward a) = a
  right : ∀ a, forward (backward a) = a

theorem ColorPerm.inj (p : ColorPerm) {a b : Fin 5} (h : p.forward a = p.forward b) : a=b := by
  have := congrArg p.backward h
  simpa [p.left] using this

theorem ColorPerm.binj (p : ColorPerm) {a b : Fin 5} (h : p.backward a = p.backward b) : a=b := by
  have := congrArg p.forward h
  simpa [p.right] using this

def colorTransport (p : ColorPerm) (f : Rule 5) : Rule 5 :=
  fun i a b => p.forward (f i (p.backward a) (p.backward b))

theorem colorTransport_wins (p : ColorPerm) (f : Rule 5) (h : Wins f) : Wins (colorTransport p f) := by
  intro w hw
  let w' : World 5 := fun i => p.backward (w i)
  have h' : Proper w' := by
    intro i he; exact hw i (p.binj he)
  obtain ⟨i,hi⟩ := h w' h'
  refine ⟨i,?_⟩
  change f i (p.backward (w (prev i))) (p.backward (w (next i))) = p.backward (w i) at hi
  simp [colorTransport,hi,p.right]

theorem colorTransport_legal (p : ColorPerm) (f : Rule 5) (h : Legal f) : Legal (colorTransport p f) := by
  intro i a b
  constructor
  · intro he
    apply (h i (p.backward a) (p.backward b)).1
    have := congrArg p.backward he
    simpa [colorTransport,p.left] using this
  · intro he
    apply (h i (p.backward a) (p.backward b)).2
    have := congrArg p.backward he
    simpa [colorTransport,p.left] using this

def shift (v : Vertex) (f : Rule 5) : Rule 5 := fun i a b => f (i+v) a b

theorem shift_legal (v : Vertex) (f : Rule 5) (h : Legal f) : Legal (shift v f) := by
  intro i a b; exact h (i+v) a b

private theorem shift_next : ∀ i v : Vertex, next (i-v) = next i-v := by decide
private theorem shift_prev : ∀ i v : Vertex, prev (i-v) = prev i-v := by decide
private theorem shift_cancel : ∀ i v : Vertex, i-v+v=i := by decide

theorem shift_wins (v : Vertex) (f : Rule 5) (h : Wins f) : Wins (shift v f) := by
  intro w hw
  let w' : World 5 := fun i => w (i-v)
  have hp : Proper w' := by
    intro i he
    change w (i-v) = w (next i-v) at he
    rw [← shift_next] at he
    exact hw (i-v) he
  obtain ⟨i,hi⟩ := h w' hp
  refine ⟨i-v,?_⟩
  change f i (w (prev i-v)) (w (next i-v)) = w (i-v) at hi
  simpa [shift,shift_cancel,shift_prev,shift_next] using hi

def skip (c : Fin 5) (j : Fin 4) : Fin 5 :=
  if j.val < c.val then ⟨j.val, by omega⟩ else ⟨j.val+1, by omega⟩

def toZero (c a : Fin 5) : Fin 5 :=
  if a=c then 0 else if h : a.val<c.val then ⟨a.val+1, by have := c.isLt; omega⟩ else a

def fromZero (c a : Fin 5) : Fin 5 :=
  if h : a.val=0 then c else skip c ⟨a.val-1, by omega⟩

private theorem zero_left : ∀ c a : Fin 5, fromZero c (toZero c a)=a := by decide
private theorem zero_right : ∀ c a : Fin 5, toZero c (fromZero c a)=a := by decide

def zeroPerm (c : Fin 5) : ColorPerm := ⟨toZero c,fromZero c,zero_left c,zero_right c⟩

private theorem zero_center : ∀ c : Fin 5, toZero c c=0 := by decide
private theorem from_zero_center : ∀ c : Fin 5, fromZero c 0=c := by decide
private theorem zero_skip : ∀ c : Fin 5, ∀ j : Fin 4, toZero c (skip c j)=skip 0 j := by decide
private theorem from_zero_skip : ∀ c : Fin 5, ∀ j : Fin 4, fromZero c (skip 0 j)=skip c j := by decide
private theorem skip_ne : ∀ c : Fin 5, ∀ j : Fin 4, skip c j ≠ c := by decide

def swapC (a b x : Fin 5) : Fin 5 := if x=a then b else if x=b then a else x
private theorem swap_inv : ∀ a b x : Fin 5, swapC a b (swapC a b x)=x := by decide

def tripleForward (a b c x : Fin 5) : Fin 5 :=
  let s := swapC a 0
  let t := swapC (s b) 1
  let u := swapC (t (s c)) 2
  u (t (s x))

def tripleBackward (a b c x : Fin 5) : Fin 5 :=
  let s := swapC a 0
  let t := swapC (s b) 1
  let u := swapC (t (s c)) 2
  s (t (u x))

private theorem triple_left (a b c x : Fin 5) : tripleBackward a b c (tripleForward a b c x)=x := by
  simp [tripleBackward,tripleForward,swap_inv]
private theorem triple_right (a b c x : Fin 5) : tripleForward a b c (tripleBackward a b c x)=x := by
  simp [tripleBackward,tripleForward,swap_inv]

def triplePerm (a b c : Fin 5) : ColorPerm := ⟨tripleForward a b c,tripleBackward a b c,triple_left a b c,triple_right a b c⟩

private theorem triple_targets : ∀ a b c : Fin 5, a≠b → a≠c → b≠c →
  tripleForward a b c a=0 ∧ tripleForward a b c b=1 ∧ tripleForward a b c c=2 := by decide

-- All 25 ordered neighbor observations, encoded by a single Fin 25.
def obsA (r : Fin 25) : Fin 5 := ⟨r.val/5, by omega⟩
def obsB (r : Fin 25) : Fin 5 := ⟨r.val%5, by omega⟩
def obsIndex (a b : Fin 5) : Fin 25 := ⟨a.val*5+b.val, by omega⟩
private theorem obs_inv : ∀ a b : Fin 5, obsA (obsIndex a b)=a ∧ obsB (obsIndex a b)=b := by decide
private theorem obs_inv' : ∀ r : Fin 25, obsIndex (obsA r) (obsB r)=r := by decide

def colorList (f : Rule 5) (i : Vertex) : List (Fin 5) :=
  (List.finRange 25).map (fun r => f i (obsA r) (obsB r))

def colorCount (f : Rule 5) (i : Vertex) (c : Fin 5) : Nat := (colorList f i).count c

private theorem fin5cases (a : Fin 5) : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by
  have h := a.isLt
  have hh : a.val=0 ∨ a.val=1 ∨ a.val=2 ∨ a.val=3 ∨ a.val=4 := by omega
  rcases hh with hh|hh|hh|hh|hh <;> first | exact Or.inl (Fin.ext hh) | exact Or.inr (Or.inl (Fin.ext hh)) | exact Or.inr (Or.inr (Or.inl (Fin.ext hh))) | exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext hh)))) | exact Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext hh))))

private theorem count_partition (l : List (Fin 5)) :
  l.count 0+l.count 1+l.count 2+l.count 3+l.count 4=l.length := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    rcases fin5cases a with h|h|h|h|h <;> subst a <;> simp <;> omega

theorem color_count_partition (f : Rule 5) (i : Vertex) :
  colorCount f i 0+colorCount f i 1+colorCount f i 2+colorCount f i 3+colorCount f i 4=25 := by
  simpa [colorCount,colorList] using count_partition (colorList f i)

def obsBack (p : ColorPerm) (r : Fin 25) : Fin 25 := obsIndex (p.backward (obsA r)) (p.backward (obsB r))

def obsForward (p : ColorPerm) (r : Fin 25) : Fin 25 := obsIndex (p.forward (obsA r)) (p.forward (obsB r))

private theorem obsback_inv (p : ColorPerm) (r : Fin 25) : obsForward p (obsBack p r)=r := by
  simp [obsForward,obsBack,obs_inv,p.right,obs_inv']
private theorem obsforward_inv (p : ColorPerm) (r : Fin 25) : obsBack p (obsForward p r)=r := by
  simp [obsForward,obsBack,obs_inv,p.left,obs_inv']

private theorem obsback_perm (p : ColorPerm) : ((List.finRange 25).map (obsBack p)).Perm (List.finRange 25) := by
  apply (List.perm_ext_iff_of_nodup ?_ (List.nodup_finRange _)).mpr
  · intro r; simp only [List.mem_map,List.mem_finRange,true_and,iff_true]
    exact ⟨obsForward p r,obsforward_inv p r⟩
  · rw [List.Nodup,List.pairwise_map]
    apply (List.nodup_finRange 25).imp
    intro a b hn he
    apply hn
    have := congrArg (obsForward p) he
    simpa [obsback_inv] using this

theorem count_colorTransport (p : ColorPerm) (f : Rule 5) (i : Vertex) (c : Fin 5) :
    colorCount (colorTransport p f) i (p.forward c)=colorCount f i c := by
  simp only [colorCount,colorList,List.count_eq_countP,List.countP_map,Function.comp_def,colorTransport]
  have h : ∀ r : Fin 25, (p.forward (f i (p.backward (obsA r)) (p.backward (obsB r))) == p.forward c) = (f i (obsA (obsBack p r)) (obsB (obsBack p r)) == c) := by
    intro r
    rw [Bool.eq_iff_iff]
    simp only [obsBack,obs_inv,beq_iff_eq]
    exact ⟨p.inj,congrArg p.forward⟩
  rw [show (fun r : Fin 25 => p.forward (f i (p.backward (obsA r)) (p.backward (obsB r))) == p.forward c) = (fun r => f i (obsA (obsBack p r)) (obsB (obsBack p r)) == c) from funext h]
  change List.countP ((fun r => f i (obsA r) (obsB r) == c) ∘ obsBack p) _ = _
  rw [← List.countP_map]
  exact (obsback_perm p).countP_eq _

theorem count_shift (v i : Vertex) (f : Rule 5) (c : Fin 5) : colorCount (shift v f) i c = colorCount f (i+v) c := rfl

-- The masks are merely supplied candidates, not an asserted classification.
-- The first LRAT check proves that every winning rule contains one of them.
def maskBits (m : Nat) : List (Fin 16) := (List.finRange 16).filter (fun k => m.testBit k.val)
def minMasks : List Nat := rawMin.filter (fun m => decide (4 ≤ (maskBits m).length))
def cutOK (b : Nat) : Bool := minMasks.all (fun m => (maskBits m).any (fun k => !(b.testBit k.val)))
def badMasks : List Nat := rawBad.filter cutOK

def maskA (c : Fin 5) (k : Fin 16) : Fin 5 := skip c ⟨k.val/4,by omega⟩
def maskB (c : Fin 5) (k : Fin 16) : Fin 5 := skip c ⟨k.val%4,by omega⟩
def hitAt (f : Rule 5) (i : Vertex) (c : Fin 5) (k : Fin 16) : Prop := f i (maskA c k) (maskB c k)=c

def ContainsMask (f : Rule 5) (i : Vertex) (c : Fin 5) : Prop := ∃ m ∈ minMasks, ∀ k ∈ maskBits m, hitAt f i c k

private theorem maskIndex_inj : ∀ c : Fin 5, ∀ k l : Fin 16,
  obsIndex (maskA c k) (maskB c k)=obsIndex (maskA c l) (maskB c l) → k=l := by decide

theorem contains_implies_cut {f : Rule 5} {i : Vertex} {c : Fin 5} (h : ContainsMask f i c) {b : Nat} (hb : b∈badMasks) :
    ∃ k : Fin 16, b.testBit k.val=false ∧ hitAt f i c k := by
  obtain ⟨m,hm,hh⟩ := h
  have hok : cutOK b = true := (List.mem_filter.mp hb).2
  have hsome : (maskBits m).any (fun k => !(b.testBit k.val)) = true := (List.all_eq_true.mp hok) m hm
  obtain ⟨k,hk,hkb⟩ := List.any_eq_true.mp hsome
  exact ⟨k,by simpa using hkb,hh k hk⟩

theorem contains_count {f : Rule 5} {i : Vertex} {c : Fin 5} (h : ContainsMask f i c) : 4 ≤ colorCount f i c := by
  obtain ⟨m,hm,hh⟩ := h
  have hm4 : 4 ≤ (maskBits m).length := of_decide_eq_true (List.mem_filter.mp hm).2
  let rs := (maskBits m).map (fun k => obsIndex (maskA c k) (maskB c k))
  have hn : rs.Nodup := by
    unfold rs
    rw [List.Nodup,List.pairwise_map]
    apply ((List.nodup_finRange 16).filter _).imp
    intro a b hn he
    exact hn (maskIndex_inj c a b he)
  have hsub : rs ⊆ (List.finRange 25).filter (fun r => f i (obsA r) (obsB r) == c) := by
    intro r hr
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hr
    simp [obs_inv,hitAt] at hh ⊢
    exact hh k hk
  have hlen := hn.length_le_of_subset hsub
  rw [colorCount,colorList,List.count_eq_countP,List.countP_map,List.countP_eq_length_filter]
  exact Nat.le_trans hm4 (by simpa [rs,Function.comp_def] using hlen)


inductive V where
  | guess (i a b c : Fin 5)
  | counter (group : Fin 26) (j : Fin 76) (k : Fin 15)
  deriving DecidableEq

-- Separate bounded digits make this relabeling globally injective.
def encode : V → Nat
  | .guess i a b c => ((i.val*5+a.val)*5+b.val)*5+c.val
  | .counter g j k => 625+(g.val*76+j.val)*15+k.val

theorem encode_inj {x y : V} (h : encode x=encode y) : x=y := by
  cases x <;> cases y <;> simp only [encode] at h
  · rename_i i a b c i' a' b' c'
    have hi : i.val=i'.val := by omega
    have ha : a.val=a'.val := by omega
    have hb : b.val=b'.val := by omega
    have hc : c.val=c'.val := by omega
    rw [Fin.ext hi,Fin.ext ha,Fin.ext hb,Fin.ext hc]
  · omega
  · omega
  · rename_i g j k g' j' k'
    have hg : g.val=g'.val := by omega
    have hj : j.val=j'.val := by omega
    have hk : k.val=k'.val := by omega
    rw [Fin.ext hg,Fin.ext hj,Fin.ext hk]

abbrev RawClause := List (V × Bool)
abbrev RawCNF := List RawClause

def RawClauseSat (a : V → Bool) (c : RawClause) : Prop := ∃ x ∈ c, a x.1=x.2
def RawSat (a : V → Bool) (cs : RawCNF) : Prop := ∀ c ∈ cs, RawClauseSat a c

def mkCNF (cs : RawCNF) : CNF V := ⟨(cs.map CNF.Clause.ofLiterals).toArray⟩
def dimCNF (cs : RawCNF) : CNF Nat := (mkCNF cs).relabel encode

theorem raw_to_sat {a : V → Bool} {cs : RawCNF} (h : RawSat a cs) : (mkCNF cs).Sat a := by
  apply CNF.sat_of_all_mem_sat
  intro c hc
  simp [mkCNF,CNF.Internal.mem_iff] at hc
  obtain ⟨d,hd,rfl⟩ := hc
  simpa [CNF.Clause.sat_iff_exists_mem_eq,RawClauseSat,Membership.mem] using h d hd

theorem no_raw_sat {cs : RawCNF} (h : (dimCNF cs).Unsat) (a : V → Bool) : ¬RawSat a cs := by
  have hu : (mkCNF cs).Unsat := (CNF.unsat_relabel_iff (fun _ _ h => encode_inj h)).mp h
  intro hs
  exact CNF.unsat_iff_not_sat.mp hu a (raw_to_sat hs)

private theorem raw_append {a : V → Bool} {x y : RawCNF} (hx : RawSat a x) (hy : RawSat a y) : RawSat a (x++y) := by
  intro c hc
  rcases List.mem_append.mp hc with h|h
  · exact hx c h
  · exact hy c h
private theorem raw_flatMap {a : V → Bool} {xs : List α} {g : α → RawCNF} (h : ∀ x∈xs, RawSat a (g x)) : RawSat a (xs.flatMap g) := by
  intro c hc
  obtain ⟨x,hx,hc⟩ := List.mem_flatMap.mp hc
  exact h x hx c hc
private theorem raw_map {a : V → Bool} {xs : List α} {g : α → RawClause} (h : ∀ x∈xs, RawClauseSat a (g x)) : RawSat a (xs.map g) := by
  intro c hc
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hc
  exact h x hx
private theorem raw_single {a : V → Bool} {c : RawClause} (h : RawClauseSat a c) : RawSat a [c] := by
  intro d hd
  simpa [List.mem_singleton.mp hd] using h

private theorem unitSat {a : V → Bool} {v : V} {b : Bool} (h : a v=b) : RawClauseSat a [(v,b)] := ⟨(v,b),by simp,h⟩

-- All world and row clauses are generated here, directly from the game.
def allWorlds : List (World 5) :=
  (List.finRange 5).flatMap fun a => (List.finRange 5).flatMap fun b =>
  (List.finRange 5).flatMap fun c => (List.finRange 5).flatMap fun d =>
  (List.finRange 5).map fun e => mkWorld a b c d e

def properB (w : World 5) : Bool := (List.finRange 5).all (fun i => w i != w (next i))
private theorem proper_of_B {w : World 5} (h : properB w=true) : Proper w := by
  intro i
  have hh := List.all_eq_true.mp h i (List.mem_finRange i)
  simpa using hh

def rowRaw (i : Vertex) (r : Fin 25) : RawCNF :=
  let a := obsA r
  let b := obsB r
  [(List.finRange 5).map (fun c => (V.guess i a b c,true))] ++
  [[(V.guess i a b a,false)],[(V.guess i a b b,false)]] ++
  (List.finRange 5).flatMap (fun c => ((List.finRange 5).filter (fun d => c.val<d.val)).map
    (fun d => [(V.guess i a b c,false),(V.guess i a b d,false)]))

def worldRaw (w : World 5) : RawClause := (List.finRange 5).map (fun i => (V.guess i (w (prev i)) (w (next i)) (w i),true))
def baseRaw (colors : List (Fin 5)) : RawCNF :=
  ((List.finRange 5).flatMap fun i => (List.finRange 25).flatMap (rowRaw i)) ++
  ((allWorlds.filter (fun w => properB w && colors.contains (w 0))).map worldRaw)

def Agrees (a : V → Bool) (f : Rule 5) : Prop := ∀ i x y c, a (.guess i x y c)=decide (f i x y=c)

private theorem rowRaw_sat (a : V → Bool) (f : Rule 5) (ha : Agrees a f) (hf : Legal f) (i : Vertex) (r : Fin 25) : RawSat a (rowRaw i r) := by
  unfold rowRaw
  unfold Agrees at ha
  apply raw_append
  · apply raw_append
    · apply raw_single
      refine ⟨(V.guess i (obsA r) (obsB r) (f i (obsA r) (obsB r)),true),?_,?_⟩
      · exact List.mem_map.mpr ⟨_,List.mem_finRange _,rfl⟩
      · simp [ha]
    · intro c hc
      simp at hc
      rcases hc with rfl|rfl
      · exact unitSat (by simp [ha,(hf i (obsA r) (obsB r)).1])
      · exact unitSat (by simp [ha,(hf i (obsA r) (obsB r)).2])
  · apply raw_flatMap
    intro c _
    apply raw_map
    intro d hd
    have hcd : c≠d := by
      have hh := (List.mem_filter.mp hd).2
      intro he; subst d; simp at hh
    by_cases h : f i (obsA r) (obsB r)=c
    · refine ⟨(V.guess i (obsA r) (obsB r) d,false),by simp,?_⟩
      have hn : f i (obsA r) (obsB r)≠d := fun he => hcd (h.symm.trans he)
      simp [ha,hn]
    · exact ⟨(V.guess i (obsA r) (obsB r) c,false),by simp,by simp [ha,h]⟩

private theorem worldRaw_sat (a : V → Bool) (f : Rule 5) (ha : Agrees a f) (hf : Wins f) (w : World 5) (hw : Proper w) : RawClauseSat a (worldRaw w) := by
  obtain ⟨i,hi⟩ := hf w hw
  unfold Agrees at ha
  refine ⟨(V.guess i (w (prev i)) (w (next i)) (w i),true),?_,by simp [ha,hi]⟩
  exact List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩

theorem baseRaw_sat (a : V → Bool) (f : Rule 5) (ha : Agrees a f) (hl : Legal f) (hw : Wins f) (colors : List (Fin 5)) : RawSat a (baseRaw colors) := by
  unfold baseRaw
  apply raw_append
  · apply raw_flatMap
    intro i _
    apply raw_flatMap
    intro r _
    exact rowRaw_sat a f ha hl i r
  · apply raw_map
    intro w hh
    have hp : properB w=true := by
      have hh' := (List.mem_filter.mp hh).2
      simp only [Bool.and_eq_true] at hh'
      exact hh'.1
    exact worldRaw_sat a f ha hw w (proper_of_B hp)

def hitVar (i : Vertex) (c : Fin 5) (k : Fin 16) : V := .guess i (maskA c k) (maskB c k) c

def forbidMask (m : Nat) : RawClause := (maskBits m).map (fun k => (hitVar 0 0 k,false))
def maskRaw : RawCNF := baseRaw [0] ++ minMasks.map forbidMask

def justGuess (f : Rule 5) : V → Bool
  | .guess i a b c => decide (f i a b=c)
  | .counter _ _ _ => false

theorem mask_central (hu : (dimCNF maskRaw).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f) : ContainsMask f 0 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  apply no_raw_sat hu (justGuess f)
  apply raw_append
  · exact baseRaw_sat (justGuess f) f (fun _ _ _ _ => rfl) hl hw [0]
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
    simp [hitVar,justGuess,hitAt] at hkn ⊢
    exact hkn

theorem mask_all (hu : (dimCNF maskRaw).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f) (i : Vertex) (c : Fin 5) : ContainsMask f i c := by
  let g := colorTransport (zeroPerm c) (shift i f)
  obtain ⟨m,hm,hh⟩ := mask_central hu g (colorTransport_legal _ _ (shift_legal i f hl)) (colorTransport_wins _ _ (shift_wins i f hw))
  refine ⟨m,hm,?_⟩
  intro k hk
  have h := hh k hk
  change toZero c (f (0+i) (fromZero c (maskA 0 k)) (fromZero c (maskB 0 k))) = 0 at h
  rw [show (0:Vertex)+i=i from Fin.zero_add i] at h
  simp only [maskA,maskB,from_zero_skip] at h
  have hh' := congrArg (fromZero c) h
  simpa [zero_left,from_zero_center,hitAt,maskA,maskB] using hh'

def maskCut (i : Vertex) (c : Fin 5) (b : Nat) : RawClause :=
  ((List.finRange 16).filter (fun k => !(b.testBit k.val))).map (fun k => (hitVar i c k,true))

def allCuts (i : Vertex) (c : Fin 5) : RawCNF := badMasks.map (maskCut i c)

theorem cuts_sat (a : V → Bool) (f : Rule 5) (ha : Agrees a f) (i : Vertex) (c : Fin 5) (h : ContainsMask f i c) : RawSat a (allCuts i c) := by
  apply raw_map
  intro b hb
  obtain ⟨k,hkb,hk⟩ := contains_implies_cut h hb
  refine ⟨(hitVar i c k,true),?_,?_⟩
  · apply List.mem_map.mpr
    exact ⟨k,by simp [hkb],rfl⟩
  · unfold Agrees at ha
    simp [hitVar,ha,hitAt] at hk ⊢
    exact hk


-- Cardinality clauses generated with exact prefix semantics. Illegal guesses
-- are included in these 25-bit row lists, but the row formula forces them false.
def countVars (i : Vertex) (c : Fin 5) : List V :=
  (List.finRange 25).map (fun r => V.guess i (obsA r) (obsB r) c)
def profileGroup (i : Vertex) (c : Fin 5) : Fin 26 := ⟨i.val*5+c.val, by omega⟩
def budgetGroup : Fin 26 := 25
def inputVars (g : Fin 26) : List V :=
  if h : g.val<25 then countVars ⟨g.val/5,by omega⟩ ⟨g.val%5,by omega⟩
  else countVars 0 0 ++ countVars 0 1 ++ countVars 0 2

private theorem input_profile : ∀ i c : Fin 5, inputVars (profileGroup i c)=countVars i c := by decide
private theorem input_budget : inputVars budgetGroup = countVars 0 0 ++ countVars 0 1 ++ countVars 0 2 := rfl
private theorem input_bound : ∀ g : Fin 26, (inputVars g).length ≤ 75 := by decide
private theorem input_profile_length (i c : Fin 5) : (inputVars (profileGroup i c)).length=25 := by simp [input_profile,countVars]
private theorem input_budget_length : (inputVars budgetGroup).length=75 := by decide

def counterV (g : Fin 26) (j k : Nat) : V := .counter g (Fin.ofNat 76 j) (Fin.ofNat 15 k)
def strategyAssign (f : Rule 5) : V → Bool
  | .guess i a b c => decide (f i a b=c)
  | .counter g j k => decide (k.val ≤ ((inputVars g).take j.val).countP (justGuess f))

private theorem agrees_strategy (f : Rule 5) : Agrees (strategyAssign f) f := fun _ _ _ _ => rfl

private theorem eval_counter (f : Rule 5) (g : Fin 26) (j k : Nat) (hj : j<76) (hk : k<15) :
  strategyAssign f (counterV g j k)=decide (k≤((inputVars g).take j).countP (justGuess f)) := by
  simp [strategyAssign,counterV,Fin.ofNat,Nat.mod_eq_of_lt hj,Nat.mod_eq_of_lt hk]

private theorem countVars_guess (f : Rule 5) (i c : Fin 5) (v : V) (hv : v∈countVars i c) : strategyAssign f v=justGuess f v := by
  obtain ⟨r,_,rfl⟩ := List.mem_map.mp hv
  rfl

private theorem input_guess (f : Rule 5) (g : Fin 26) (v : V) (hv : v∈inputVars g) : strategyAssign f v=justGuess f v := by
  unfold inputVars at hv
  split at hv
  · exact countVars_guess f _ _ v hv
  · simp only [List.mem_append] at hv
    rcases hv with (hv|hv)|hv
    · exact countVars_guess f _ _ v hv
    · exact countVars_guess f _ _ v hv
    · exact countVars_guess f _ _ v hv

private theorem countVars_count (f : Rule 5) (i c : Fin 5) : (countVars i c).countP (justGuess f)=colorCount f i c := by
  simp only [countVars,colorCount,colorList,List.count_eq_countP,List.countP_map,Function.comp_def,justGuess]
  congr 1

private theorem eval_profile (f : Rule 5) (i c : Fin 5) (k : Nat) (hk : k<15) :
  strategyAssign f (counterV (profileGroup i c) 25 k)=decide (k≤colorCount f i c) := by
  rw [eval_counter f _ _ _ (by decide) hk,input_profile]
  have hlen : (countVars i c).length=25 := by simp [countVars]
  rw [← hlen,List.take_length,countVars_count]

private theorem eval_budget (f : Rule 5) :
  strategyAssign f (counterV budgetGroup 75 14)=decide (14≤colorCount f 0 0+colorCount f 0 1+colorCount f 0 2) := by
  rw [eval_counter f _ _ _ (by decide) (by decide),← input_budget_length,List.take_length,input_budget]
  simp [List.countP_append,countVars_count,Nat.add_assoc]

def gateRaw (x u v t : V) : RawCNF :=
  [[(u,false),(t,true)],[(x,false),(v,false),(t,true)],[(t,false),(u,true),(x,true)],[(t,false),(u,true),(v,true)]]

private theorem rawClause_cons (a : V → Bool) (x : V × Bool) (xs : RawClause) :
  RawClauseSat a (x::xs) ↔ a x.1=x.2 ∨ RawClauseSat a xs := by
  constructor
  · rintro ⟨y,hy,he⟩
    rcases List.mem_cons.mp hy with rfl|hy
    · exact Or.inl he
    · exact Or.inr ⟨y,hy,he⟩
  · rintro (he|⟨y,hy,he⟩)
    · exact ⟨x,by simp,he⟩
    · exact ⟨y,List.mem_cons_of_mem _ hy,he⟩
private theorem rawSat_cons (a : V → Bool) (x : RawClause) (xs : RawCNF) :
  RawSat a (x::xs) ↔ RawClauseSat a x ∧ RawSat a xs := by
  constructor
  · intro h
    exact ⟨h x (by simp),fun y hy => h y (List.mem_cons_of_mem _ hy)⟩
  · rintro ⟨hx,ht⟩ y hy
    rcases List.mem_cons.mp hy with rfl|hy
    · exact hx
    · exact ht y hy
private theorem rawClause_nil (a : V → Bool) : ¬RawClauseSat a [] := by simp [RawClauseSat]
private theorem rawSat_nil (a : V → Bool) : RawSat a [] := by simp [RawSat]

private theorem gate_sat (a : V → Bool) (x u v t : V) (h : a t=(a u || (a x && a v))) : RawSat a (gateRaw x u v t) := by
  simp only [gateRaw,rawSat_cons,rawClause_cons,rawClause_nil,rawSat_nil,or_false,and_true]
  cases hx:a x <;> cases hu:a u <;> cases hv:a v <;> simp_all

def inputAt (g : Fin 26) (j : Nat) : V := (inputVars g).getD j (.guess 0 0 0 0)
def counterRaw (g : Fin 26) (cap : Fin 15) : RawCNF :=
  let n := (inputVars g).length
  ((List.range (n+1)).map (fun j => [(counterV g j 0,true)])) ++
  ((List.range cap.val).map (fun k => [(counterV g 0 (k+1),false)])) ++
  ((List.range n).flatMap (fun j => (List.range cap.val).flatMap (fun k =>
    gateRaw (inputAt g j) (counterV g j (k+1)) (counterV g j k) (counterV g (j+1) (k+1)))))

private theorem count_prefix_step (f : Rule 5) (g : Fin 26) (j : Nat) (hj : j < (inputVars g).length) :
  ((inputVars g).take (j+1)).countP (justGuess f) = ((inputVars g).take j).countP (justGuess f) + (if justGuess f (inputAt g j) then 1 else 0) := by
  rw [List.take_succ_eq_append_getElem hj,List.countP_append]
  unfold inputAt
  rw [← List.getElem_eq_getD (h:=hj) (V.guess 0 0 0 0)]
  simp

private theorem gate_correct (f : Rule 5) (g : Fin 26) (j k : Nat) (hj : j<(inputVars g).length) (hk : k<14) :
  strategyAssign f (counterV g (j+1) (k+1)) =
  (strategyAssign f (counterV g j (k+1)) || (strategyAssign f (inputAt g j) && strategyAssign f (counterV g j k))) := by
  have hn := input_bound g
  rw [eval_counter f _ _ _ (by omega) (by omega),eval_counter f _ _ _ (by omega) (by omega),eval_counter f _ _ _ (by omega) (by omega),count_prefix_step f g j hj]
  have hm : inputAt g j ∈ inputVars g := by
    unfold inputAt
    rw [← List.getElem_eq_getD (h:=hj) (V.guess 0 0 0 0)]
    exact List.getElem_mem _
  rw [input_guess f g _ hm]
  cases hx:justGuess f (inputAt g j)
  · simp
  · simp
    omega

theorem counterRaw_sat (f : Rule 5) (g : Fin 26) (cap : Fin 15) : RawSat (strategyAssign f) (counterRaw g cap) := by
  unfold counterRaw
  have hn := input_bound g
  apply raw_append
  · apply raw_append
    · apply raw_map
      intro j hj
      have hj' := List.mem_range.mp hj
      apply unitSat
      rw [eval_counter f _ _ _ (by omega) (by decide)]
      simp
    · apply raw_map
      intro k hk
      have hk' := List.mem_range.mp hk
      apply unitSat
      rw [eval_counter f _ _ _ (by decide) (by omega)]
      simp
  · apply raw_flatMap
    intro j hj
    apply raw_flatMap
    intro k hk
    apply gate_sat
    exact gate_correct f g j k (List.mem_range.mp hj) (by have := List.mem_range.mp hk; omega)

-- Stage two forbids a triple of counts totaling at most thirteen.
def budgetRaw : RawCNF := baseRaw [0,1,2] ++
  ([0,1,2].flatMap (allCuts 0)) ++ counterRaw budgetGroup 14 ++ [[(counterV budgetGroup 75 14,false)]]

theorem budget_central (hm : (dimCNF maskRaw).Unsat) (hb : (dimCNF budgetRaw).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f) :
  14≤colorCount f 0 0+colorCount f 0 1+colorCount f 0 2 := by
  apply Classical.byContradiction
  intro hn
  apply no_raw_sat hb (strategyAssign f)
  unfold budgetRaw
  apply raw_append
  · apply raw_append
    · apply raw_append
      · exact baseRaw_sat _ f (agrees_strategy f) hl hw _
      · apply raw_flatMap
        intro c _
        exact cuts_sat _ f (agrees_strategy f) 0 c (mask_all hm f hl hw 0 c)
    · exact counterRaw_sat f _ _
  · apply raw_single
    apply unitSat
    rw [eval_budget]
    simp [hn]

theorem budget_all (hm : (dimCNF maskRaw).Unsat) (hb : (dimCNF budgetRaw).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f) (i : Vertex) (a b c : Fin 5)
    (hab : a≠b) (hac : a≠c) (hbc : b≠c) : 14≤colorCount f i a+colorCount f i b+colorCount f i c := by
  let p := triplePerm a b c
  let g := colorTransport p (shift i f)
  have h := budget_central hm hb g (colorTransport_legal _ _ (shift_legal i f hl)) (colorTransport_wins _ _ (shift_wins i f hw))
  obtain ⟨ha,hb',hc⟩ := triple_targets a b c hab hac hbc
  change p.forward a=0 at ha
  change p.forward b=1 at hb'
  change p.forward c=2 at hc
  have ha' := count_colorTransport p (shift i f) 0 a
  have hb'' := count_colorTransport p (shift i f) 0 b
  have hc' := count_colorTransport p (shift i f) 0 c
  rw [ha,count_shift,Fin.zero_add] at ha'
  rw [hb',count_shift,Fin.zero_add] at hb''
  rw [hc,count_shift,Fin.zero_add] at hc'
  change 14≤colorCount (colorTransport p (shift i f)) 0 0+colorCount (colorTransport p (shift i f)) 0 1+colorCount (colorTransport p (shift i f)) 0 2 at h
  rw [ha',hb'',hc'] at h
  exact h


-- The profile consequence does not presume uniformity of any vertex table.
private theorem abstract_profiles (a : Fin 5 → Nat) (hl : ∀ c,4≤a c)
    (hs : a 0+a 1+a 2+a 3+a 4=25)
    (ht : ∀ c d e : Fin 5, c≠d → c≠e → d≠e → 14≤a c+a d+a e) :
    (∀ c,a c≤6) ∧ (∀ c d : Fin 5,c≠d → 5≤a c∨5≤a d) := by
  have h := profile_constraints (a 0) (a 1) (a 2) (a 3) (a 4)
    (hl 0) (hl 1) (hl 2) (hl 3) (hl 4) hs
    (ht 0 1 2 (by decide) (by decide) (by decide))
    (ht 0 1 3 (by decide) (by decide) (by decide))
    (ht 0 1 4 (by decide) (by decide) (by decide))
    (ht 0 2 3 (by decide) (by decide) (by decide))
    (ht 0 2 4 (by decide) (by decide) (by decide))
    (ht 0 3 4 (by decide) (by decide) (by decide))
    (ht 1 2 3 (by decide) (by decide) (by decide))
    (ht 1 2 4 (by decide) (by decide) (by decide))
    (ht 1 3 4 (by decide) (by decide) (by decide))
    (ht 2 3 4 (by decide) (by decide) (by decide))
  rcases h with ⟨h0,h1,h2,h3,h4,h01,h02,h03,h04,h12,h13,h14,h23,h24,h34⟩
  constructor
  · intro c
    rcases fin5cases c with h|h|h|h|h <;> subst c <;> assumption
  · intro c d hcd
    rcases fin5cases c with h|h|h|h|h <;> subst c <;>
      rcases fin5cases d with h|h|h|h|h <;> subst d <;>
      first | contradiction | assumption | exact Or.symm (by assumption)

-- The only global symmetry normalization in the last formula.
def swapPerm (a b : Fin 5) : ColorPerm := ⟨swapC a b,swapC a b,swap_inv a b,swap_inv a b⟩
private theorem swap1_fixes0 : ∀ c : Fin 5,c≠0 → swapC c 1 0=0 := by decide
private theorem swap1_hits : ∀ c : Fin 5,swapC c 1 c=1 := by decide
private theorem swap2_fixes01 : ∀ c : Fin 5,c≠0 → c≠1 → swapC c 2 0=0 ∧ swapC c 2 1=1 := by decide
private theorem swap2_hits : ∀ c : Fin 5,swapC c 2 c=2 := by decide

theorem normalized_exists (f : Rule 5) (hl : Legal f) (hw : Wins f) :
  ∃ g : Rule 5, Legal g ∧ Wins g ∧ g 0 0 0=1 ∧ g 0 0 1=2 := by
  let c := f 0 0 0
  let p := swapPerm c 1
  let g := colorTransport p f
  have hc : c≠0 := (hl 0 0 0).1
  have hg0 : g 0 0 0=1 := by
    change swapC c 1 (f 0 (swapC c 1 0) (swapC c 1 0))=1
    rw [swap1_fixes0 c hc]
    exact swap1_hits c
  have hgl : Legal g := colorTransport_legal p f hl
  have hgw : Wins g := colorTransport_wins p f hw
  let d := g 0 0 1
  let q := swapPerm d 2
  obtain ⟨hd0,hd1⟩ := hgl 0 0 1
  change d≠0 at hd0
  change d≠1 at hd1
  obtain ⟨h0,h1⟩ := swap2_fixes01 d hd0 hd1
  refine ⟨colorTransport q g,colorTransport_legal q g hgl,colorTransport_wins q g hgw,?_,?_⟩
  · change swapC d 2 (g 0 (swapC d 2 0) (swapC d 2 0))=1
    rw [h0,hg0,h1]
  · change swapC d 2 (g 0 (swapC d 2 0) (swapC d 2 1))=2
    rw [h0,h1]
    exact swap2_hits d

def profileVar (i : Vertex) (c : Fin 5) (k : Nat) : V := counterV (profileGroup i c) 25 k

def oneProfileRaw (i : Vertex) (c : Fin 5) : RawCNF := allCuts i c ++ counterRaw (profileGroup i c) 7 ++ [[(profileVar i c 4,true)],[(profileVar i c 7,false)]]
def pairProfilesRaw (i : Vertex) : RawCNF := (List.finRange 5).flatMap (fun c => ((List.finRange 5).filter (fun d => c.val<d.val)).map (fun d => [(profileVar i c 5,true),(profileVar i d 5,true)]))
def allProfileRaw : RawCNF := baseRaw (List.finRange 5) ++
  ((List.finRange 5).flatMap fun i => (List.finRange 5).flatMap (oneProfileRaw i)) ++
  ((List.finRange 5).flatMap pairProfilesRaw) ++ [[(.guess 0 0 0 1,true)],[(.guess 0 0 1 2,true)]]

theorem profileRaw_sat (hm : (dimCNF maskRaw).Unsat) (hb : (dimCNF budgetRaw).Unsat) (f : Rule 5) (hl : Legal f) (hw : Wins f)
    (hn0 : f 0 0 0=1) (hn1 : f 0 0 1=2) : RawSat (strategyAssign f) allProfileRaw := by
  have hlo : ∀ i c,4≤colorCount f i c := fun i c => contains_count (mask_all hm f hl hw i c)
  have hp (i : Vertex) := abstract_profiles (colorCount f i) (hlo i) (color_count_partition f i) (budget_all hm hb f hl hw i)
  unfold allProfileRaw
  apply raw_append
  · apply raw_append
    · apply raw_append
      · exact baseRaw_sat _ f (agrees_strategy f) hl hw _
      · apply raw_flatMap
        intro i _
        apply raw_flatMap
        intro c _
        unfold oneProfileRaw
        apply raw_append
        · apply raw_append
          · exact cuts_sat _ f (agrees_strategy f) i c (mask_all hm f hl hw i c)
          · exact counterRaw_sat f _ _
        · intro cl hcl
          simp at hcl
          rcases hcl with rfl|rfl
          · apply unitSat
            unfold profileVar
            rw [eval_profile f i c 4 (by decide)]
            simp [hlo i c]
          · apply unitSat
            unfold profileVar
            rw [eval_profile f i c 7 (by decide)]
            have hn : ¬7≤colorCount f i c := by have := (hp i).1 c; omega
            simp [hn]
    · apply raw_flatMap
      intro i _
      unfold pairProfilesRaw
      apply raw_flatMap
      intro c _
      apply raw_map
      intro d hd
      have hcd : c≠d := by
        have hh := (List.mem_filter.mp hd).2
        intro he; subst d; simp at hh
      rcases (hp i).2 c d hcd with hc|hd'
      · refine ⟨(profileVar i c 5,true),by simp,?_⟩
        change strategyAssign f (profileVar i c 5)=true
        unfold profileVar
        rw [eval_profile f i c 5 (by decide)]
        simp [hc]
      · refine ⟨(profileVar i d 5,true),by simp,?_⟩
        change strategyAssign f (profileVar i d 5)=true
        unfold profileVar
        rw [eval_profile f i d 5 (by decide)]
        simp [hd']
  · intro cl hcl
    simp at hcl
    rcases hcl with rfl|rfl
    · exact unitSat (by simp [strategyAssign,hn0])
    · exact unitSat (by simp [strategyAssign,hn1])

-- A complete checked bridge from the three generated CNFs to the precise
-- unrestricted game. No facts about the mask data are axiomatized.
theorem noFive (hm : (dimCNF maskRaw).Unsat) (hb : (dimCNF budgetRaw).Unsat) (hp : (dimCNF allProfileRaw).Unsat) : ¬CanWin 5 := by
  rintro ⟨f,hf⟩
  obtain ⟨g,hl,hw,h0,h1⟩ := normalized_exists (normalize5 f) (normalize5_legal f) (normalize5_wins hf)
  exact no_raw_sat hp (strategyAssign g) (profileRaw_sat hm hb g hl hw h0 h1)

theorem exactC5_from_LRAT (m b p : Array LRAT.IntAction)
    (hm : LRAT.check m (dimCNF maskRaw)) (hb : LRAT.check b (dimCNF budgetRaw)) (hp : LRAT.check p (dimCNF allProfileRaw)) :
    CanWin 4 ∧ ∀ q, 5≤q → ¬CanWin q :=
  exact_from_five (noFive (LRAT.check_sound _ _ hm) (LRAT.check_sound _ _ hb) (LRAT.check_sound _ _ hp))

-- Generate DIMACS from the exact formulas used by the formal theorem, and
-- check LRAT proofs directly on those formula objects (no DIMACS reparser).
def formulas : List (String × CNF Nat) := [("mask",dimCNF maskRaw),("budget",dimCNF budgetRaw),("profile",dimCNF allProfileRaw)]
def run (args : List String) : IO Unit := do
  if args = ["generate"] then
    for (name,cnf) in formulas do
      IO.FS.writeFile s!"formal97_{name}.cnf" cnf.dimacs
      IO.println s!"{name}: {cnf.clauses.size} clauses; {cnf.numLiterals} variables"
  else if args = ["check"] then
    for (name,cnf) in formulas do
      let p ← LRAT.loadLRATProof s!"formal97_{name}.lrat"
      unless LRAT.check p cnf do throw (IO.userError s!"{name}: LRAT rejected")
      IO.println s!"{name}: LRAT accepted; {p.size} proof actions"
  else throw (IO.userError "usage: C5Full97 generate|check")

#print axioms colorTransport_wins
#print axioms shift_wins
#print axioms count_colorTransport
#print axioms contains_implies_cut
#print axioms contains_count
#print axioms encode_inj
#print axioms raw_to_sat
#print axioms mask_all
#print axioms counterRaw_sat
#print axioms budget_all
#print axioms normalized_exists
#print axioms profileRaw_sat
#print axioms noFive
#print axioms exactC5_from_LRAT
end C5Full97

def main (args : List String) : IO Unit := C5Full97.run args
