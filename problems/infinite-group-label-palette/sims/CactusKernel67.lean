import CactusClosure2

namespace CactusKernel67
open CactusClosure2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000000

-- All data below are untrusted until the checks prove the exact semantic predicates.
def slot (a width i : Nat) : Nat := (a / 2^(width*i)) % 2^width
def color (i : Nat) : Color := if i=0 then .red else if i=1 then .green else .blue
def port (k : Nat) : Count :=
  if k=0 then zero else if k<4 then unit (color (k-1))
  else add (unit (color ((k-4)/3))) (unit (color ((k-4)%3)))
def allN (n : Nat) (f : Nat → Bool) : Bool := (List.range n).all f
def anyN (n : Nat) (f : Nat → Bool) : Bool := (List.range n).any f

theorem allN_sound {n : Nat} {f : Nat → Bool} (h : allN n f = true) {i : Nat} (hi : i<n) : f i=true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)
theorem anyN_sound {n : Nat} {f : Nat → Bool} (h : anyN n f=true) : ∃ i, i<n ∧ f i=true := by
  obtain ⟨i,hi,hf⟩ := List.any_eq_true.mp h
  exact ⟨i,List.mem_range.mp hi,hf⟩

def subsetMask (a b : Nat) : Bool := (a &&& b) == a
theorem subsetMask_sound {a b j : Nat} (h : subsetMask a b=true) (hj : a.testBit j=true) : b.testBit j=true := by
  have he : a &&& b=a := by simpa [subsetMask] using h
  have hb := congrArg (fun t : Nat => t.testBit j) he
  simpa [Nat.testBit_and,hj] using hb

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

theorem intersect_sound {a b : Nat} (h : a &&& b ≠ 0) : ∃ j, a.testBit j=true ∧ b.testBit j=true := by
  obtain ⟨j,hj⟩ := Nat.exists_testBit_of_ne_zero h
  exact ⟨j,by simpa [Nat.testBit_and] using hj⟩

theorem slot_testBit (a width i j : Nat) (hj : j<width) :
  (slot a width i).testBit j = a.testBit (width*i+j) := by
  simp [slot,Nat.testBit_mod_two_pow,Nat.testBit_div_two_pow,hj,Nat.add_comm]

theorem slot_bit_bound {a width i j : Nat} (h : (slot a width i).testBit j=true) : j<width := by
  simp [slot,Nat.testBit_mod_two_pow] at h
  exact h.1

structure Env where
  target : Nat → Target
  proj : Nat → Nat → Vec
  mask : Nat → Nat
  support : Nat → List Nat
  good : Nat → Nat
  revGood : Nat → Nat

-- Packed row dictionary IDs, 14 bits each. Supports need not be complete:
-- every candidate is intersected with the source mask before use.
def rowId (C i : Nat) : Nat := slot C 14 i
def row (D : Env) (C i : Nat) : Nat := D.mask (rowId C i)
def supp (D : Env) (C i : Nat) : List Nat := D.support (rowId C i)
def selected (D : Env) (C i n : Nat) : List Nat :=
  (supp D C i).filter (fun j => decide (j<n) && (row D C i).testBit j)

theorem selected_sound {D : Env} {C i n j : Nat} (h : j∈selected D C i n) :
  j<n ∧ (row D C i).testBit j=true := by
  simp [selected] at h
  exact h.2

def table (D : Env) (C : Nat) : Table := fun p v =>
  ∃ i j, i<182 ∧ j<54 ∧ D.target i=p ∧ D.proj i j=v ∧ (row D C i).testBit j=true

def rel (D : Env) (C : Nat) : Rel := fun x p y q =>
  ∃ i j, i<546 ∧ j<546 ∧ color (i/182)=x ∧ D.target (i%182)=p ∧
    color (j/182)=y ∧ D.target (j%182)=q ∧ (row D C i).testBit j=true

def slice (m y : Nat) : Nat := slot m 182 y

theorem slice_bit (m y q : Nat) (hq : q<182) :
  (slice m y).testBit q=m.testBit (y*182+q) := by
  rw [slice,slot_testBit _ _ _ _ hq,Nat.mul_comm 182 y]

theorem slice_bound {m y q : Nat} (h : (slice m y).testBit q=true) : q<182 := slot_bit_bound h

def goodMask (D : Env) (i : Nat) := D.good i % 2^182
def revMask (D : Env) (i : Nat) := D.revGood i % 2^182

def GoodOK (D : Env) : Prop :=
  (∀ i j, i<182 → j<182 → (goodMask D i).testBit j=true → Good (D.target i) (D.target j)) ∧
  (∀ i j, i<182 → j<182 → (revMask D i).testBit j=true → Good (D.target j) (D.target i))

def checkGoodRow (D : Env) (i : Nat) : Bool := allN 182 fun j =>
  (!(goodMask D i).testBit j || decide (Good (D.target i) (D.target j))) &&
  (!(revMask D i).testBit j || decide (Good (D.target j) (D.target i)))

theorem checkGood_sound (D : Env) (h : ∀ i, i<182 → checkGoodRow D i=true) : GoodOK D := by
  constructor
  · intro i j hi hj hb
    have H := allN_sound (h i hi) hj
    simp [checkGoodRow] at H -- checkGoodRow unfolds at application
    simpa [hb] using H.1
  · intro i j hi hj hb
    have H := allN_sound (h i hi) hj
    simp [checkGoodRow] at H
    simpa [hb] using H.2

-- Completeness masks are lower bounds on the actual feasible completions.
def feasMask (f k : Nat) : Nat := slot f 182 k

def completionCheck (D : Env) (h C q k : Nat) : Bool :=
  decide (tagAdd h (degree (port k)) = (D.target q).h) &&
  (selected D C q 54).any (fun j => decide (pAdd (D.target q).marker (D.proj q j)
    (project (D.target q).marker (port k)) = (D.target q).q))

theorem completionCheck_sound {D : Env} {h C q k : Nat} (hq : q<182)
    (H : completionCheck D h C q k=true) : complete h (table D C) (D.target q) (port k) := by
  simp [completionCheck] at H
  obtain ⟨j,hj,he⟩ := H.2
  obtain ⟨hj',hb⟩ := selected_sound hj
  exact ⟨H.1,D.proj q j,⟨q,j,hq,hj',rfl,rfl,hb⟩,by simpa using he⟩

def FeasOK (D : Env) (h C f : Nat) : Prop := ∀ k q, k<13 → q<182 →
  (feasMask f k).testBit q=true → complete h (table D C) (D.target q) (port k)

def checkFeas (D : Env) (h C f : Nat) : Bool := allN 13 fun k => allN 182 fun q =>
  !(feasMask f k).testBit q || completionCheck D h C q k

theorem checkFeas_sound {D : Env} {h C f : Nat} (H : checkFeas D h C f=true) : FeasOK D h C f := by
  intro k q hk hq hb
  have hh := allN_sound (allN_sound H hk) hq
  exact completionCheck_sound hq (by simpa [hb] using hh)

theorem port_single {x : Nat} (hx : x<3) : port (1+x)=unit (color x) := by
  have e : 1+x<4 := by omega
  simp [port,e,show 1+x≠0 by omega,show 1+x-1=x by omega]

theorem port_pair {x y : Nat} (hx : x<3) (hy : y<3) :
    port (4+3*x+y)=add (unit (color x)) (unit (color y)) := by
  have e : ¬4+3*x+y<4 := by omega
  simp [port,e,show 4+3*x+y≠0 by omega,show (4+3*x+y-4)/3=x by omega,
    show (4+3*x+y-4)%3=y by omega]

theorem good_bit_bound {D : Env} {i j : Nat} (h : (goodMask D i).testBit j=true) : j<182 := by
  exact slot_bit_bound (a:=D.good i) (width:=182) (i:=0) (by simpa [slot,goodMask] using h)

theorem rev_bit_bound {D : Env} {i j : Nat} (h : (revMask D i).testBit j=true) : j<182 := by
  exact slot_bit_bound (a:=D.revGood i) (width:=182) (i:=0) (by simpa [slot,revMask] using h)

-- A single finite bitset comparison implies literal relational composition.
def checkMulRow (D : Env) (A B C i : Nat) : Bool :=
  if row D C i=0 then true else
    subsetMask (row D C i) (unionMasks (row D B) (selected D A i 546))
def checkMul (D : Env) (A B C : Nat) : Bool := allN 546 (checkMulRow D A B C)

theorem checkMul_sound {D : Env} {A B C : Nat} (H : checkMul D A B C=true) :
    SubRel (rel D C) (compose (rel D A) (rel D B)) := by
  intro x p y q h
  obtain ⟨i,j,hi,hj,hx,hp,hy,hq,hb⟩ := h
  have hn : row D C i ≠ 0 := by intro e; simp [e] at hb
  have hc := allN_sound H hi
  simp only [checkMulRow,if_neg hn] at hc
  have hh := subsetMask_sound hc hb
  obtain ⟨k,hk,hkb⟩ := unionMasks_sound hh
  obtain ⟨hk',hab⟩ := selected_sound hk
  exact ⟨color (k/182),D.target (k%182),⟨i,k,hi,hk',hx,hp,rfl,rfl,hab⟩,
    ⟨k,j,hk',hj,rfl,rfl,hy,hq,hkb⟩⟩

-- Check a whole table row by covering its bits with checked one-hot
-- witnesses. The candidate support list is not trusted to be complete.
def checkTableRows (D : Env) (C : Nat) (f : Nat → Nat → Bool) : Bool :=
  allN 182 fun i => if row D C i=0 then true else
    subsetMask (row D C i) (unionMasks (fun j => 2^j)
      ((supp D C i).filter (fun j => decide (j<54) && f i j)))

theorem checkTableRows_sound {D : Env} {C : Nat} {f : Nat → Nat → Bool}
    (H : checkTableRows D C f=true) {i j : Nat} (hi : i<182)
    (hb : (row D C i).testBit j=true) : f i j=true := by
  have hn : row D C i ≠ 0 := by intro e; simp [e] at hb
  have hc := allN_sound H hi
  simp only [checkTableRows,if_neg hn] at hc
  have he := subsetMask_sound hc hb
  obtain ⟨k,hk,hb'⟩ := unionMasks_sound he
  have eq : k=j := by simpa [Nat.testBit_two_pow,eq_comm] using hb'
  subst k
  simp at hk
  exact hk.2.2

-- Local table closure checks. No discovery procedure is trusted.
def checkLeaf (D : Env) (C : Nat) : Bool := checkTableRows D C fun i j =>
  decide (D.proj i j = project (D.target i).marker zero)

theorem checkLeaf_sound {D : Env} {C : Nat} (H : checkLeaf D C=true) : SubTable (table D C) leaf := by
  intro p v hv
  obtain ⟨i,j,hi,hj,rfl,rfl,hb⟩ := hv
  have hh := checkTableRows_sound H hi hb
  simpa [leaf] using hh

def checkMerge (D : Env) (A B C : Nat) : Bool := checkTableRows D C fun i j =>
  (selected D A i 54).any (fun a =>
    (selected D B i 54).any (fun b => decide (D.proj i j=pAdd (D.target i).marker (D.proj i a) (D.proj i b))))

theorem checkMerge_sound {D : Env} {A B C : Nat} (H : checkMerge D A B C=true) :
    SubTable (table D C) (mergeTable (table D A) (table D B)) := by
  intro p v hv
  obtain ⟨i,j,hi,hj,rfl,rfl,hb⟩ := hv
  have hh := checkTableRows_sound H hi hb
  simp at hh
  obtain ⟨a,ha,b,hb',he⟩ := hh
  obtain ⟨ha',ha''⟩ := selected_sound ha
  obtain ⟨hb'',hb'''⟩ := selected_sound hb'
  exact ⟨D.proj i a,D.proj i b,⟨i,a,hi,ha',rfl,rfl,ha''⟩,
    ⟨i,b,hi,hb'',rfl,rfl,hb'''⟩,by simpa using he⟩

def checkBridge (D : Env) (f C : Nat) : Bool := checkTableRows D C fun i j =>
  anyN 3 (fun x =>
    decide (D.proj i j=project (D.target i).marker (unit (color x))) &&
    decide (goodMask D i &&& feasMask f (1+x) ≠ 0))

theorem checkBridge_sound {D : Env} {h A f C : Nat} (g : GoodOK D) (F : FeasOK D h A f)
    (H : checkBridge D f C=true) : SubTable (table D C) (bridgeTable h (table D A)) := by
  intro p v hv
  obtain ⟨i,j,hi,hj,rfl,rfl,hb⟩ := hv
  have hh := checkTableRows_sound H hi hb
  obtain ⟨x,hx,hx'⟩ := anyN_sound hh
  simp at hx'
  obtain ⟨q,hq,hq'⟩ := intersect_sound hx'.2
  have hqb := good_bit_bound hq
  have hc := F (1+x) q (by omega) hqb hq'
  rw [port_single hx] at hc
  exact ⟨color x,D.target q,g.1 i q hi hqb hq,hc,hx'.1⟩

def checkTransition (D : Env) (f C : Nat) : Bool := allN 546 fun i => allN 3 fun y =>
  subsetMask (slice (row D C i) y)
    (goodMask D (i%182) &&& feasMask f (4+3*(i/182)+y))

theorem checkTransition_sound {D : Env} {h A f C : Nat} (g : GoodOK D) (F : FeasOK D h A f)
    (H : checkTransition D f C=true) : SubRel (rel D C) (transition h (table D A)) := by
  intro x p y q hv
  obtain ⟨i,j,hi,hj,rfl,rfl,rfl,rfl,hb⟩ := hv
  have hi' : i/182<3 := by omega
  have hj' : j/182<3 := by omega
  have hi'' : i%182<182 := by omega
  have hj'' : j%182<182 := by omega
  have hbit : (slice (row D C i) (j/182)).testBit (j%182)=true := by
    rw [slice_bit _ _ _ hj'',show j/182*182+j%182=j by omega,hb]
  have hh := subsetMask_sound (allN_sound (allN_sound H hi) hj') hbit
  simp [Nat.testBit_and] at hh
  have hc := F (4+3*(i/182)+j/182) (j%182) (by omega) hj'' hh.2
  rw [port_pair hi' hj'] at hc
  exact ⟨g.1 _ _ hi'' hj'' hh.1,hc⟩

def checkClose (D : Env) (A C : Nat) : Bool := checkTableRows D C fun i j =>
  anyN 9 (fun k =>
    decide (D.proj i j = project (D.target i).marker (add (unit (color (k/3))) (unit (color (k%3))))) &&
    decide (slice (row D A (k/3*182+i)) (k%3) &&& revMask D i ≠ 0))

theorem checkClose_sound {D : Env} {A C : Nat} (g : GoodOK D) (H : checkClose D A C=true) :
    SubTable (table D C) (closeTable (rel D A)) := by
  intro p v hv
  obtain ⟨i,j,hi,hj,rfl,rfl,hb⟩ := hv
  have hh := checkTableRows_sound H hi hb
  obtain ⟨k,hk,hk'⟩ := anyN_sound hh
  simp at hk'
  obtain ⟨q,hq,hq'⟩ := intersect_sound hk'.2
  have hqb := rev_bit_bound hq'
  have hrel : rel D A (color (k/3)) (D.target i) (color (k%3)) (D.target q) := by
    refine ⟨k/3*182+i,k%3*182+q,by omega,by omega,?_,?_,?_,?_,?_⟩
    · congr 1; omega
    · congr 1; omega
    · congr 1; omega
    · congr 1; omega
    · rwa [slice_bit _ _ _ hqb] at hq
  exact ⟨color (k/3),color (k%3),D.target q,hrel,g.2 i q hi hqb hq',hk'.1⟩

theorem accept_sound {D : Env} {h A f : Nat} (F : FeasOK D h A f)
    (H : feasMask f 0 ≠ 0) : accepting h (table D A) := by
  obtain ⟨q,hq⟩ := Nat.exists_testBit_of_ne_zero H
  have hqb : q<182 := slot_bit_bound hq
  exact ⟨D.target q,by simpa [port] using F 0 q (by decide) hqb hq⟩

#print axioms checkMul_sound
#print axioms checkMerge_sound
#print axioms checkBridge_sound
#print axioms checkTransition_sound
#print axioms checkClose_sound

structure RootState where
  h : Nat
  s : Nat
  code : Nat
  feas : Nat
structure BlockState where
  h : Nat
  s : Nat
  code : Nat
structure Catalog where
  D : Env
  r : Nat → RootState
  b : Nat → BlockState
  t : Nat → Nat
  w : Nat → Nat
  leafIndex : Nat
  bridgeChoice : Nat → Nat
  sumChoice : Nat → Nat → Nat
  transChoice : Nat → Nat
  pairChoice : Nat → Nat → Nat
  extendChoice : Nat → Nat → Nat
  closeChoice : Nat → Nat

def leafCheck (C : Catalog) : Bool :=
  let i := C.leafIndex
  decide (i<31) && decide ((C.r i).h=0) && decide ((C.r i).s=0) && checkLeaf C.D (C.r i).code
def rootCheck (C : Catalog) (i : Nat) : Bool :=
  let R := C.r i
  checkFeas C.D R.h R.code R.feas && (R.s != 2 || feasMask R.feas 0 != 0)
def bridgeCheck (C : Catalog) (i : Nat) : Bool :=
  let j := C.bridgeChoice i
  let B := C.b j
  decide (j<4) && decide (B.h=1) && decide (B.s=min 2 ((C.r i).s+1)) &&
    checkBridge C.D (C.r i).feas B.code
def sumCheck (C : Catalog) (i j : Nat) : Bool :=
  let R := C.r i; let B := C.b j
  let k := C.sumChoice i j; let H := C.r k
  decide (k<31) && decide (H.h=tagAdd R.h B.h) && decide (H.s=min 2 (R.s+B.s)) &&
    checkMerge C.D R.code B.code H.code
def transCheck (C : Catalog) (i : Nat) : Bool :=
  let j := C.transChoice i
  decide (j<17) && checkTransition C.D (C.r i).feas (C.t j)
def pairCheck (C : Catalog) (i j : Nat) : Bool :=
  let k := C.pairChoice i j
  decide (k<221) && checkMul C.D (C.t i) (C.t j) (C.w k)
def extendCheck (C : Catalog) (i j : Nat) : Bool :=
  let k := C.extendChoice i j
  decide (k<221) && checkMul C.D (C.w i) (C.t j) (C.w k)
def closeCheck (C : Catalog) (i : Nat) : Bool :=
  let j := C.closeChoice i; let B := C.b j
  decide (j<4) && decide (B.h=2) && decide (B.s=2) && checkClose C.D (C.w i) B.code

structure Checks (C : Catalog) : Prop where
  good : ∀ i, i<182 → checkGoodRow C.D i=true
  leaf : leafCheck C=true
  root : ∀ i, i<31 → rootCheck C i=true
  bridge : ∀ i, i<31 → bridgeCheck C i=true
  sum : ∀ i j, i<31 → j<4 → sumCheck C i j=true
  trans : ∀ i, i<31 → transCheck C i=true
  pair : ∀ i j, i<17 → j<17 → pairCheck C i j=true
  extend : ∀ i j, i<221 → j<17 → extendCheck C i j=true
  close : ∀ i, i<221 → closeCheck C i=true

def rootTable (C : Catalog) (h s : Nat) (F : Table) : Prop :=
  ∃ i, i<31 ∧ (C.r i).h=h ∧ (C.r i).s=s ∧ F=table C.D (C.r i).code
def blockTable (C : Catalog) (h s : Nat) (F : Table) : Prop :=
  ∃ i, i<4 ∧ (C.b i).h=h ∧ (C.b i).s=s ∧ F=table C.D (C.b i).code
def transRel (C : Catalog) (A : Rel) : Prop := ∃ i, i<17 ∧ A=rel C.D (C.t i)
def walkRel (C : Catalog) (A : Rel) : Prop := ∃ i, i<221 ∧ A=rel C.D (C.w i)

theorem rootFeas (C : Catalog) (H : Checks C) (i : Nat) (hi : i<31) :
    FeasOK C.D (C.r i).h (C.r i).code (C.r i).feas := by
  have hh := H.root i hi
  simp [rootCheck] at hh
  exact checkFeas_sound hh.1

def concreteCertificate (C : Catalog) (H : Checks C) : Certificate where
  R := rootTable C
  B := blockTable C
  T := transRel C
  W := walkRel C
  leafCovered := by
    have hh := H.leaf
    simp [leafCheck] at hh
    obtain ⟨⟨⟨hi,hd⟩,hs⟩,hc⟩ := hh
    exact ⟨_,⟨C.leafIndex,hi,hd,hs,rfl⟩,checkLeaf_sound hc⟩
  rootAccepts := by
    intro h F hh
    obtain ⟨i,hi,hd,hs,rfl⟩ := hh
    have hr := H.root i hi
    simp [rootCheck,hs] at hr
    rw [← hd]
    exact accept_sound (rootFeas C H i hi) hr.2
  bridgeCovered := by
    intro h s F hh
    obtain ⟨i,hi,hd,hs,rfl⟩ := hh
    have hc := H.bridge i hi
    simp [bridgeCheck] at hc
    obtain ⟨⟨⟨hj,hb⟩,hbs⟩,hc⟩ := hc
    refine ⟨_,⟨C.bridgeChoice i,hj,hb,by simpa [hs] using hbs,rfl⟩,?_⟩
    rw [← hd]
    exact checkBridge_sound (checkGood_sound C.D H.good) (rootFeas C H i hi) hc
  sumCovered := by
    intro h s e t F G hf hg
    obtain ⟨i,hi,hd,hs,rfl⟩ := hf
    obtain ⟨j,hj,he,ht,rfl⟩ := hg
    have hh := H.sum i j hi hj
    simp [sumCheck] at hh
    obtain ⟨⟨⟨hk,hh⟩,hsize⟩,hc⟩ := hh
    exact ⟨_,⟨C.sumChoice i j,hk,by simpa [hd,he] using hh,by simpa [hs,ht] using hsize,rfl⟩,checkMerge_sound hc⟩
  transitionCovered := by
    intro h s F hf
    obtain ⟨i,hi,hd,hs,rfl⟩ := hf
    have hh := H.trans i hi
    simp [transCheck] at hh
    refine ⟨_,⟨C.transChoice i,hh.1,rfl⟩,?_⟩
    rw [← hd]
    exact checkTransition_sound (checkGood_sound C.D H.good) (rootFeas C H i hi) hh.2
  pairCovered := by
    intro A B ha hb
    obtain ⟨i,hi,rfl⟩ := ha
    obtain ⟨j,hj,rfl⟩ := hb
    have hh := H.pair i j hi hj
    simp [pairCheck] at hh
    exact ⟨_,⟨C.pairChoice i j,hh.1,rfl⟩,checkMul_sound hh.2⟩
  extendCovered := by
    intro A B ha hb
    obtain ⟨i,hi,rfl⟩ := ha
    obtain ⟨j,hj,rfl⟩ := hb
    have hh := H.extend i j hi hj
    simp [extendCheck] at hh
    exact ⟨_,⟨C.extendChoice i j,hh.1,rfl⟩,checkMul_sound hh.2⟩
  closeCovered := by
    intro A ha
    obtain ⟨i,hi,rfl⟩ := ha
    have hh := H.close i hi
    simp [closeCheck] at hh
    obtain ⟨⟨⟨hj,hd⟩,hs⟩,hc⟩ := hh
    exact ⟨_,⟨C.closeChoice i,hj,hd,hs,rfl⟩,checkClose_sound (checkGood_sound C.D H.good) hc⟩

-- Split closed kernel checks into independently compiled blocks. The range
-- lemma combines proofs without re-running the closed computation.
def RangeOK (f : Nat → Bool) (start n : Nat) : Prop :=
  ∀ i, start≤i → i<start+n → f i=true

theorem checkedRange {f : Nat → Bool} {a n : Nat}
    (h : allN n (fun i => f (a+i))=true) : RangeOK f a n := by
  intro i hi hj
  have hn : i-a<n := by omega
  have hh := allN_sound h hn
  rwa [show a+(i-a)=i by omega] at hh

theorem rangeJoin {f : Nat → Bool} {a b c : Nat}
    (h1 : RangeOK f a b) (h2 : RangeOK f (a+b) c) : RangeOK f a (b+c) := by
  intro i hi hj
  by_cases hh : i<a+b
  · exact h1 i hi hh
  · exact h2 i (by omega) (by omega)

#print axioms concreteCertificate
end CactusKernel67
