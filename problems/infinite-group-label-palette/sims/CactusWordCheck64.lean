import CactusWord64

namespace CactusWordCheck64
open CactusClosure2 CactusWord64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000000

-- All numbers, masks and indices in generated data are untrusted.
def allN (n : Nat) (f : Nat → Bool) : Bool := (List.range n).all f
def anyN (n : Nat) (f : Nat → Bool) : Bool := (List.range n).any f

theorem allN_sound {n : Nat} {f : Nat → Bool} (h : allN n f = true) {i : Nat} (hi : i<n) : f i=true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)
theorem anyN_sound {n : Nat} {f : Nat → Bool} (h : anyN n f=true) : ∃ i, i<n ∧ f i=true := by
  obtain ⟨i,hi,hf⟩ := List.any_eq_true.mp h
  exact ⟨i,List.mem_range.mp hi,hf⟩

def slot (a width i : Nat) : Nat := (a / 2^(width*i)) % 2^width
def trim (n a : Nat) := a % 2^n

theorem slot_bound {a w i j : Nat} (h : (slot a w i).testBit j=true) : j<w := by
  simp [slot,Nat.testBit_mod_two_pow] at h
  exact h.1

theorem trim_bound {n a j : Nat} (h : (trim n a).testBit j=true) : j<n ∧ a.testBit j=true := by
  simpa [trim,Nat.testBit_mod_two_pow] using h

def subsetMask (a b : Nat) : Bool := (a &&& b) == a

theorem subsetMask_sound {a b j : Nat} (h : subsetMask a b=true) (hj : a.testBit j=true) : b.testBit j=true := by
  have he : a &&& b=a := by simpa [subsetMask] using h
  have hb := congrArg (fun t : Nat => t.testBit j) he
  simpa [Nat.testBit_and,hj] using hb

theorem intersect_sound {a b : Nat} (h : a &&& b ≠ 0) : ∃ j, a.testBit j=true ∧ b.testBit j=true := by
  obtain ⟨j,hj⟩ := Nat.exists_testBit_of_ne_zero h
  exact ⟨j,by simpa [Nat.testBit_and] using hj⟩

def unionMasks (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | k::ks => f k ||| unionMasks f ks

theorem unionMasks_sound {f : Nat → Nat} {ks : List Nat} {j : Nat}
    (h : (unionMasks f ks).testBit j=true) : ∃ k, k∈ks ∧ (f k).testBit j=true := by
  induction ks with
  | nil => simp [unionMasks] at h
  | cons k ks ih =>
    simp [unionMasks,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with hk|hh
    · exact ⟨k,by simp,hk⟩
    · obtain ⟨t,ht,ht'⟩ := ih hh
      exact ⟨t,by simp [ht],ht'⟩

def color (i : Nat) : Color := if i=0 then .red else if i=1 then .green else .blue

theorem color_ne {a b : Nat} (ha : a<3) (hb : b<3) (h : a≠b) : color a ≠ color b := by
  have Ha : a=0 ∨ a=1 ∨ a=2 := by omega
  have Hb : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases Ha with rfl|rfl|rfl <;> rcases Hb with rfl|rfl|rfl <;> simp [color] at h ⊢

structure Env where
  n : Nat
  target : Nat → Target
  values : Nat → List Vec
  adj : Nat → Nat
  fac : Nat → Nat → Nat

def GoodOK (D : Env) : Prop := ∀ p q, p<D.n → q<D.n → (D.adj p).testBit q=true →
  Good (D.target p) (D.target q) ∧ Good (D.target q) (D.target p)

def checkGood (D : Env) (p : Nat) : Bool := allN D.n fun q =>
  !(D.adj p).testBit q || (decide (Good (D.target p) (D.target q)) && decide (Good (D.target q) (D.target p)))

theorem checkGood_sound (D : Env) (H : ∀ p, p<D.n → checkGood D p=true) : GoodOK D := by
  intro p q hp hq hb
  have h := allN_sound (H p hp) hq
  simpa [checkGood,hb] using h

-- A factorized transition: target compatibility and a mask of allowed
-- destination states for the ordered pair of port colors.
def rel (D : Env) (t : Nat) : Rel := fun x p y q =>
  ∃ a b i j, a<3 ∧ b<3 ∧ i<D.n ∧ j<D.n ∧ color a=x ∧ color b=y ∧
    D.target i=p ∧ D.target j=q ∧ (D.adj i).testBit j=true ∧ (D.fac t (3*a+b)).testBit j=true

-- Nine target masks indexed by the remembered first color and current color.
def mset (D : Env) (S : Nat) : MemorySet := fun x u =>
  ∃ a b p, a<3 ∧ b<3 ∧ p<D.n ∧ color a=x ∧ color b=u.1 ∧ D.target p=u.2 ∧
    (slot S D.n (3*a+b)).testBit p=true

-- A binary lookup tree of lower reverse-neighborhood masks. The search tree
-- need not be sorted for soundness: an absent key always returns zero.
inductive HoodTree where
  | empty
  | node (key value : Nat) (left right : HoodTree)

def query : HoodTree → Nat → Nat
  | .empty, _ => 0
  | .node k v l r, m => if m=k then v else if m<k then query l m else query r m

def HoodEntryOK (D : Env) (m out : Nat) : Prop := ∀ p, p<D.n → out.testBit p=true →
  ∃ q, q<D.n ∧ m.testBit q=true ∧ (D.adj p).testBit q=true

def checkHoodEntry (D : Env) (m out : Nat) : Bool := allN D.n fun p =>
  !out.testBit p || (trim D.n m &&& D.adj p != 0)

theorem checkHoodEntry_sound (D : Env) (m out : Nat) (H : checkHoodEntry D m out=true) : HoodEntryOK D m out := by
  intro p hp hb
  have h := allN_sound H hp
  have hn : trim D.n m &&& D.adj p ≠ 0 := by simpa [hb] using h
  obtain ⟨q,hq,ha⟩ := intersect_sound hn
  obtain ⟨hlt,hm⟩ := trim_bound hq
  exact ⟨q,hlt,hm,ha⟩

inductive HoodOK (D : Env) : HoodTree → Prop where
  | empty : HoodOK D .empty
  | node {k v l r} : HoodEntryOK D k v → HoodOK D l → HoodOK D r → HoodOK D (.node k v l r)

def checkHoodTree (D : Env) : HoodTree → Bool
  | .empty => true
  | .node k v l r => checkHoodEntry D k v && checkHoodTree D l && checkHoodTree D r

theorem checkHoodTree_sound (D : Env) (H : HoodTree) (h : checkHoodTree D H=true) : HoodOK D H := by
  induction H with
  | empty => exact .empty
  | node k v l r hl hr =>
    simp only [checkHoodTree,Bool.and_eq_true] at h
    exact .node (checkHoodEntry_sound D k v h.1.1) (hl h.1.2) (hr h.2)

theorem query_sound (D : Env) (H : HoodTree) (hH : HoodOK D H) (m : Nat) : HoodEntryOK D m (query H m) := by
  induction hH with
  | empty => intro p hp hb; simp [query] at hb
  | @node k v l r hk _ _ hl hr =>
    simp only [query]
    split
    · rename_i h; subst m; exact hk
    · split
      · exact hl
      · exact hr

def preRow (D : Env) (H : HoodTree) (t B a b : Nat) : Nat :=
  unionMasks (fun c => query H (slot B D.n (3*a+c) &&& D.fac t (3*b+c))) [0,1,2]

def preCheck (D : Env) (H : HoodTree) (t A B : Nat) : Bool := allN 9 fun k =>
  let out := slot A D.n k
  if out=0 then true else subsetMask out (preRow D H t B (k/3) (k%3))

theorem preCheck_sound (D : Env) (H : HoodTree) (hH : HoodOK D H) (t A B : Nat)
    (h : preCheck D H t A B=true) : InPre (rel D t) (mset D A) (mset D B) := by
  intro a u hu
  obtain ⟨i,j,p,hi,hj,hp,ha,hb,hq,hbit⟩ := hu
  have hk : 3*i+j<9 := by omega
  have hd : (3*i+j)/3=i := by omega
  have hm : (3*i+j)%3=j := by omega
  have hc := allN_sound h hk
  change (if slot A D.n (3*i+j)=0 then true else subsetMask (slot A D.n (3*i+j)) (preRow D H t B ((3*i+j)/3) ((3*i+j)%3)))=true at hc
  have hn : slot A D.n (3*i+j)≠0 := by intro he; simp [he] at hbit
  rw [if_neg hn,hd,hm] at hc
  obtain ⟨c,hc',hquery⟩ := unionMasks_sound (subsetMask_sound hc hbit)
  have hclt : c<3 := by simp at hc'; omega
  obtain ⟨q,hqlt,hands,hadj⟩ := query_sound D H hH _ p hp hquery
  have hparts : (slot B D.n (3*i+c)).testBit q=true ∧ (D.fac t (3*j+c)).testBit q=true := by
    simpa [Nat.testBit_and] using hands
  refine ⟨(color c,D.target q),?_,?_⟩
  · exact ⟨j,c,p,q,hj,hclt,hp,hqlt,hb,rfl,hq,rfl,hadj,hparts.2⟩
  · exact ⟨i,c,q,hi,hclt,hqlt,ha,rfl,rfl,hparts.1⟩

def terminalCheck (D : Env) (p : Nat) (v : Vec) (S : Nat) : Bool := allN 9 fun k =>
  let a := k/3; let b := k%3
  if a≠b ∧ v=project (D.target p).marker (add (unit (color a)) (unit (color b))) then
    subsetMask (slot S D.n k) (D.adj p)
  else slot S D.n k == 0

theorem terminalCheck_sound (D : Env) (g : GoodOK D) (p : Nat) (hp : p<D.n) (v : Vec) (S : Nat)
    (h : terminalCheck D p v S=true) : ∀ a b q, mset D S a (b,q) →
      a≠b ∧ Good q (D.target p) ∧ v=project (D.target p).marker (add (unit a) (unit b)) := by
  intro a b q hb
  obtain ⟨i,j,k,hi,hj,hk,ha,hb,hq,hbit⟩ := hb
  have hlt : 3*i+j<9 := by omega
  have hd : (3*i+j)/3=i := by omega
  have hm : (3*i+j)%3=j := by omega
  have hc := allN_sound h hlt
  change (if (3*i+j)/3≠(3*i+j)%3 ∧ v=project (D.target p).marker (add (unit (color ((3*i+j)/3))) (unit (color ((3*i+j)%3)))) then subsetMask (slot S D.n (3*i+j)) (D.adj p) else slot S D.n (3*i+j)==0)=true at hc
  rw [hd,hm] at hc
  split at hc
  · rename_i H
    exact ⟨by simpa [ha,hb] using color_ne hi hj H.1,by simpa [hq] using (g p k hp hk (subsetMask_sound hc hbit)).2,by simpa [ha,hb] using H.2⟩
  · have he : slot S D.n (3*i+j)=0 := by simpa using hc
    simp [he] at hbit

def startCheck (D : Env) (p S : Nat) : Bool := anyN 3 fun i => (slot S D.n (3*i+i)).testBit p

theorem startCheck_sound (D : Env) (p : Nat) (hp : p<D.n) (S : Nat) (h : startCheck D p S=true) :
    ∃ a : Color, mset D S a (a,D.target p) := by
  obtain ⟨i,hi,hb⟩ := anyN_sound h
  exact ⟨color i,i,i,p,hi,hi,hp,rfl,rfl,rfl,hb⟩

structure AutData where
  p : Nat
  v : Vec
  terminal : Nat
  size : Nat
  family : Nat → Nat
  aux : Nat → Nat
  pair : Nat → Nat → Nat
  next : Nat → Nat → Nat

def checkPair (D : Env) (H : HoodTree) (A : AutData) (t u : Nat) : Bool :=
  let i := A.pair t u
  decide (i<A.size) && preCheck D H t (A.family i) (A.aux u)

def checkNext (D : Env) (H : HoodTree) (A : AutData) (t i : Nat) : Bool :=
  let j := A.next t i
  decide (j<A.size) && preCheck D H t (A.family j) (A.family i)

structure AutChecks (D : Env) (H : HoodTree) (nt : Nat) (A : AutData) : Prop where
  pbound : A.p<D.n
  finalOK : terminalCheck D A.p A.v A.terminal=true
  startOK : ∀ i, i<A.size → startCheck D A.p (A.family i)=true
  auxOK : ∀ t, t<nt → preCheck D H t (A.aux t) A.terminal=true
  pairOK : ∀ t u, t<nt → u<nt → checkPair D H A t u=true
  nextOK : ∀ t i, t<nt → i<A.size → checkNext D H A t i=true

def backward (D : Env) (H : HoodTree) (g : GoodOK D) (hH : HoodOK D H) (nt : Nat) (A : AutData)
    (h : AutChecks D H nt A) : BackwardCertificate (rel D) nt (D.target A.p) A.v where
  terminal := mset D A.terminal
  family := fun S => ∃ i, i<A.size ∧ S=mset D (A.family i)
  finalOK := terminalCheck_sound D g A.p h.pbound A.v _ h.finalOK
  acceptOK := by
    rintro S ⟨i,hi,rfl⟩
    exact startCheck_sound D A.p h.pbound _ (h.startOK i hi)
  pairOK := by
    intro t u ht hu
    have H := h.pairOK t u ht hu
    simp only [checkPair,Bool.and_eq_true,decide_eq_true_eq] at H
    exact ⟨mset D (A.family (A.pair t u)),mset D (A.aux u),⟨A.pair t u,H.1,rfl⟩,
      preCheck_sound D _ hH _ _ _ H.2,preCheck_sound D _ hH _ _ _ (h.auxOK u hu)⟩
  extendOK := by
    rintro t S ht ⟨i,hi,rfl⟩
    have H := h.nextOK t i ht hi
    simp only [checkNext,Bool.and_eq_true,decide_eq_true_eq] at H
    exact ⟨mset D (A.family (A.next t i)),⟨A.next t i,H.1,rfl⟩,preCheck_sound D _ hH _ _ _ H.2⟩

-- Root tables use dictionaries of literal projected values rather than
-- unbounded target sets. All existential witnesses are checked in Lean.
abbrev Tab := Nat → Nat

def row (D : Env) (F : Tab) (p : Nat) : List Vec := D.values (F p)

def table (D : Env) (F : Tab) : Table := fun p v => ∃ i, i<D.n ∧ D.target i=p ∧ v∈row D F i

def leafCheck (D : Env) (F : Tab) : Bool := allN D.n fun p =>
  (row D F p).all fun v => decide (v=project (D.target p).marker zero)

theorem leafCheck_sound (D : Env) (F : Tab) (h : leafCheck D F=true) : SubTable (table D F) leaf := by
  rintro p v ⟨i,hi,rfl,hv⟩
  change v=project (D.target i).marker zero
  exact of_decide_eq_true (List.all_eq_true.mp (allN_sound h hi) v hv)

def mergeCheck (D : Env) (F G H : Tab) : Bool := allN D.n fun p =>
  (row D H p).all fun v => (row D F p).any fun a => (row D G p).any fun b =>
    decide (v=pAdd (D.target p).marker a b)

theorem mergeCheck_sound (D : Env) (F G H : Tab) (h : mergeCheck D F G H=true) :
    SubTable (table D H) (mergeTable (table D F) (table D G)) := by
  rintro p v ⟨i,hi,rfl,hv⟩
  obtain ⟨a,ha,hh⟩ := List.any_eq_true.mp (List.all_eq_true.mp (allN_sound h hi) v hv)
  obtain ⟨b,hb,hv⟩ := List.any_eq_true.mp hh
  exact ⟨a,b,⟨i,hi,rfl,ha⟩,⟨i,hi,rfl,hb⟩,of_decide_eq_true hv⟩

def completeCheck (D : Env) (h : Nat) (F : Tab) (p : Nat) (ports : Count) : Bool :=
  decide (tagAdd h (degree ports)=(D.target p).h) &&
    (row D F p).any fun v => decide (pAdd (D.target p).marker v (project (D.target p).marker ports)=(D.target p).q)

theorem completeCheck_sound (D : Env) (h : Nat) (F : Tab) (p : Nat) (hp : p<D.n) (ports : Count)
    (H : completeCheck D h F p ports=true) : complete h (table D F) (D.target p) ports := by
  simp only [completeCheck,Bool.and_eq_true,decide_eq_true_eq] at H
  obtain ⟨v,hv,he⟩ := List.any_eq_true.mp H.2
  exact ⟨H.1,v,⟨p,hp,rfl,hv⟩,of_decide_eq_true he⟩

def feasCheck (D : Env) (h : Nat) (F : Tab) (ports : Count) (mask : Nat) : Bool := allN D.n fun p =>
  !mask.testBit p || completeCheck D h F p ports

theorem feasCheck_sound (D : Env) (h : Nat) (F : Tab) (ports : Count) (mask : Nat)
    (H : feasCheck D h F ports mask=true) (p : Nat) (hp : p<D.n) (hb : mask.testBit p=true) :
    complete h (table D F) (D.target p) ports := by
  apply completeCheck_sound D h F p hp ports
  simpa [hb] using allN_sound H hp

def transitionCheck (D : Env) (h : Nat) (F : Tab) (t : Nat) : Bool := allN 9 fun k =>
  feasCheck D h F (add (unit (color (k/3))) (unit (color (k%3)))) (D.fac t k)

theorem transitionCheck_sound (D : Env) (g : GoodOK D) (h : Nat) (F : Tab) (t : Nat)
    (H : transitionCheck D h F t=true) : SubRel (rel D t) (transition h (table D F)) := by
  rintro x p y q ⟨a,b,i,j,ha,hb,hi,hj,rfl,rfl,rfl,rfl,hgood,hfac⟩
  have hlt : 3*a+b<9 := by omega
  have hd : (3*a+b)/3=a := by omega
  have hm : (3*a+b)%3=b := by omega
  have H' := allN_sound H hlt
  change feasCheck D h F (add (unit (color ((3*a+b)/3))) (unit (color ((3*a+b)%3)))) (D.fac t (3*a+b))=true at H'
  rw [hd,hm] at H'
  exact ⟨(g i j hi hj hgood).1,feasCheck_sound D h F _ _ H' j hj hfac⟩

def bridgeCheck (D : Env) (G : Tab) (single : Nat → Nat) : Bool := allN D.n fun p =>
  (row D G p).all fun v => anyN 3 fun x =>
    decide (v=project (D.target p).marker (unit (color x))) && (trim D.n (single x) &&& D.adj p !=0)

theorem bridgeCheck_sound (D : Env) (g : GoodOK D) (h : Nat) (F G : Tab) (single : Nat → Nat)
    (hs : ∀ x, x<3 → feasCheck D h F (unit (color x)) (single x)=true)
    (H : bridgeCheck D G single=true) : SubTable (table D G) (bridgeTable h (table D F)) := by
  rintro p v ⟨i,hi,rfl,hv⟩
  obtain ⟨x,hx,h⟩ := anyN_sound (List.all_eq_true.mp (allN_sound H hi) v hv)
  simp only [Bool.and_eq_true,decide_eq_true_eq,bne_iff_ne] at h
  obtain ⟨q,hq,ha⟩ := intersect_sound h.2
  obtain ⟨hq',hs'⟩ := trim_bound hq
  exact ⟨color x,D.target q,(g i q hi hq' ha).1,feasCheck_sound D _ F _ _ (hs x hx) q hq' hs',h.1⟩

def acceptCheck (D : Env) (h : Nat) (F : Tab) : Bool := anyN D.n fun p => completeCheck D h F p zero

theorem acceptCheck_sound (D : Env) (h : Nat) (F : Tab) (H : acceptCheck D h F=true) : accepting h (table D F) := by
  obtain ⟨p,hp,hc⟩ := anyN_sound H
  exact ⟨D.target p,completeCheck_sound D h F p hp zero hc⟩

structure RootData where
  h : Nat
  s : Nat
  tab : Tab
  single : Nat → Nat
  trans : Nat
  bridge : Nat

structure RootCatalog where
  nr : Nat
  nt : Nat
  root : Nat → RootData
  merge : Nat → Nat → Nat
  leaf : Nat
  cycle : Nat

def Rsem (D : Env) (C : RootCatalog) (h s : Nat) (F : Table) : Prop :=
  ∃ i, i<C.nr ∧ (C.root i).h=h ∧ (C.root i).s=s ∧ F=table D (C.root i).tab

def checkLeafRoot (D : Env) (C : RootCatalog) : Bool :=
  let r := C.root C.leaf
  decide (C.leaf<C.nr ∧ r.h=0 ∧ r.s=0) && leafCheck D r.tab

def checkAcceptRoot (D : Env) (C : RootCatalog) (i : Nat) : Bool :=
  let r := C.root i
  if r.s=2 then acceptCheck D r.h r.tab else true

def checkBridgeRoot (D : Env) (C : RootCatalog) (i : Nat) : Bool :=
  let r := C.root i; let b := C.root r.bridge
  decide (r.bridge<C.nr ∧ b.h=1 ∧ b.s=min 2 (r.s+1)) &&
  allN 3 (fun x => feasCheck D r.h r.tab (unit (color x)) (r.single x)) &&
  bridgeCheck D b.tab r.single

def checkMergeRoot (D : Env) (C : RootCatalog) (i j : Nat) : Bool :=
  let a := C.root i; let b := C.root j; let k := C.merge i j; let c := C.root k
  decide (k<C.nr ∧ c.h=tagAdd a.h b.h ∧ c.s=min 2 (a.s+b.s)) && mergeCheck D a.tab b.tab c.tab

def checkTransRoot (D : Env) (C : RootCatalog) (i : Nat) : Bool :=
  let r := C.root i
  decide (r.trans<C.nt) && transitionCheck D r.h r.tab r.trans

structure RootChecks (D : Env) (C : RootCatalog) : Prop where
  leafOK : checkLeafRoot D C=true
  acceptOK : ∀ i, i<C.nr → checkAcceptRoot D C i=true
  bridgeOK : ∀ i, i<C.nr → checkBridgeRoot D C i=true
  mergeOK : ∀ i j, i<C.nr → j<C.nr → checkMergeRoot D C i j=true
  transOK : ∀ i, i<C.nr → checkTransRoot D C i=true

structure VerifiedAut (D : Env) (H : HoodTree) (nt : Nat) where
  data : AutData
  check : AutChecks D H nt data

def cycleCheck (D : Env) (C : RootCatalog) (H : HoodTree) (A : List (VerifiedAut D H C.nt)) : Bool :=
  let r := C.root C.cycle
  decide (C.cycle<C.nr ∧ r.h=2 ∧ r.s=2) && allN D.n fun p =>
    (row D r.tab p).all fun v => A.any fun a => decide (a.data.p=p ∧ a.data.v=v)

theorem cycleCheck_sound (D : Env) (C : RootCatalog) (H : HoodTree) (g : GoodOK D) (hH : HoodOK D H)
    (A : List (VerifiedAut D H C.nt)) (h : cycleCheck D C H A=true) :
    ∃ F, Rsem D C 2 2 F ∧ ∀ ts : List Nat, 2≤ts.length → (∀ t∈ts,t<C.nt) → SubTable F (closeTable (wordRel (rel D) ts)) := by
  simp only [cycleCheck,Bool.and_eq_true,decide_eq_true_eq] at h
  refine ⟨table D (C.root C.cycle).tab,⟨C.cycle,h.1.1,h.1.2.1,h.1.2.2,rfl⟩,?_⟩
  rintro ts hlen hts p v ⟨i,hi,rfl,hv⟩
  obtain ⟨a,ha,hm⟩ := List.any_eq_true.mp (List.all_eq_true.mp (allN_sound h.2 hi) v hv)
  have he : a.data.p=i ∧ a.data.v=v := of_decide_eq_true hm
  have hc := close_of_backward (rel D) C.nt (D.target a.data.p) a.data.v (backward D H g hH C.nt a.data a.check) ts hlen hts
  simpa [he.1,he.2] using hc

def certificate (D : Env) (C : RootCatalog) (H : HoodTree) (g : GoodOK D) (hH : HoodOK D H)
    (h : RootChecks D C) (A : List (VerifiedAut D H C.nt)) (hc : cycleCheck D C H A=true) : WordCertificate where
  R := Rsem D C
  nt := C.nt
  T := rel D
  leafCovered := by
    have H := h.leafOK
    simp only [checkLeafRoot,Bool.and_eq_true,decide_eq_true_eq] at H
    exact ⟨table D (C.root C.leaf).tab,⟨C.leaf,H.1.1,H.1.2.1,H.1.2.2,rfl⟩,leafCheck_sound D _ H.2⟩
  rootAccepts := by
    rintro a F ⟨i,hi,rfl,hs,rfl⟩
    have H := h.acceptOK i hi
    simp [checkAcceptRoot,hs] at H
    exact acceptCheck_sound D _ _ H
  bridgeCovered := by
    rintro a s F ⟨i,hi,rfl,rfl,rfl⟩
    have H := h.bridgeOK i hi
    simp only [checkBridgeRoot,Bool.and_eq_true,decide_eq_true_eq] at H
    exact ⟨table D (C.root (C.root i).bridge).tab,⟨(C.root i).bridge,H.1.1.1,H.1.1.2.1,H.1.1.2.2,rfl⟩,
      bridgeCheck_sound D g _ _ _ _ (fun x hx => allN_sound H.1.2 hx) H.2⟩
  mergeCovered := by
    rintro a s b t F G ⟨i,hi,rfl,rfl,rfl⟩ ⟨j,hj,rfl,rfl,rfl⟩
    have H := h.mergeOK i j hi hj
    simp only [checkMergeRoot,Bool.and_eq_true,decide_eq_true_eq] at H
    exact ⟨table D (C.root (C.merge i j)).tab,⟨C.merge i j,H.1.1,H.1.2.1,H.1.2.2,rfl⟩,mergeCheck_sound D _ _ _ H.2⟩
  transitionCovered := by
    rintro a s F ⟨i,hi,rfl,rfl,rfl⟩
    have H := h.transOK i hi
    simp only [checkTransRoot,Bool.and_eq_true,decide_eq_true_eq] at H
    exact ⟨(C.root i).trans,H.1,transitionCheck_sound D g _ _ _ H.2⟩
  universalClose := cycleCheck_sound D C H g hH A hc

-- Shard arbitrary bounded universal Boolean checks; no native_decide needed.
def RangeOK (f : Nat → Bool) (start n : Nat) : Prop := ∀ i, start≤i → i<start+n → f i=true

theorem checkedRange {f : Nat → Bool} {a n : Nat}
    (h : allN n (fun i => f (a+i))=true) : RangeOK f a n := by
  intro i hi hj
  have hlt : i-a<n := by omega
  have he : a+(i-a)=i := by omega
  simpa [he] using allN_sound h hlt

theorem rangeJoin {f : Nat → Bool} {a b c : Nat}
    (h : RangeOK f a b) (g : RangeOK f (a+b) c) : RangeOK f a (b+c) := by
  intro i hi hj
  by_cases he : i<a+b
  · exact h i hi he
  · exact g i (by omega) (by omega)

#print axioms preCheck_sound
#print axioms backward
#print axioms certificate
end CactusWordCheck64
