import CactusKernel67

namespace CactusPacked67
open CactusClosure2 CactusKernel67
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000000

-- The three colour planes put every 182-bit target slice in its own slot.
-- The operation is deliberately defined by disjoint bitwise shifts.
def packRows (width : Nat) : List Nat → Nat
  | [] => 0
  | r::rs => (r % 2^width) ||| (packRows width rs <<< width)

theorem packRows_bit (width : Nat) (rs : List Nat) (i j : Nat)
    (hi : i<rs.length) (hj : j<width) :
    (packRows width rs).testBit (width*i+j) = rs[i].testBit j := by
  induction rs generalizing i with
  | nil => simp at hi
  | cons r rs ih =>
    cases i with
    | zero =>
      simp [packRows,Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft,hj,show ¬width≤j by omega]
    | succ i =>
      have hn : i<rs.length := by simpa using hi
      have hw : width≤width*(i+1)+j := by rw [Nat.mul_add]; omega
      have hs : width*(i+1)+j-width=width*i+j := by rw [Nat.mul_add]; omega
      simp only [packRows,Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft]
      simp [show ¬width*(i+1)+j<width by omega,hw,hs,ih i hn,List.getElem_cons_succ]

-- A factor mask is a lower bound on root feasibility. Enlarge each sparse
-- transition to the common factorized transition allowed by every source.
structure Factor where
  masks : Nat → Nat
  repeated : Nat → Nat

structure Planes where
  plane : Nat → Nat
  hood : Nat → Nat

structure PEnv where
  D : Env
  hood : Nat → Nat → Nat

def selectedId (E : PEnv) (id x : Nat) : List Nat :=
  (E.D.support id).filter (fun k => decide (k<546) && decide (k/182=x) && (E.D.mask id).testBit k)

def hoodCheck (E : PEnv) (id : Nat) : Bool := allN 3 fun x =>
  if E.hood id x % 2^182=0 then true else
    subsetMask (E.hood id x % 2^182)
      (unionMasks (fun k => goodMask E.D (k%182)) (selectedId E id x))

def HoodOK (E : PEnv) : Prop := ∀ id x q, id<2^14 → x<3 → q<182 →
  (E.hood id x).testBit q=true →
  ∃ k, k<546 ∧ k/182=x ∧ (E.D.mask id).testBit k=true ∧
    (goodMask E.D (k%182)).testBit q=true

theorem hoodCheck_sound (E : PEnv) (H : ∀ id, id<2^14 → hoodCheck E id=true) : HoodOK E := by
  intro id x q hi hx hq hb
  have hbit : (E.hood id x % 2^182).testBit q=true := by
    rw [Nat.testBit_mod_two_pow]; simp [hq,hb]
  have hn : E.hood id x % 2^182 ≠ 0 := by intro e; simp [e] at hbit
  have hc := allN_sound (H id hi) hx
  simp only [hoodCheck,if_neg hn] at hc
  have he := subsetMask_sound hc hbit
  obtain ⟨k,hk,hb'⟩ := unionMasks_sound he
  simp [selectedId] at hk
  exact ⟨k,hk.2.1.1,hk.2.1.2,hk.2.2,hb'⟩

def packCheck (E : PEnv) (C : Nat) (P : Planes) : Bool := allN 3 fun y =>
  (P.plane y == packRows 182 ((List.range 546).map (fun i => slice (row E.D C i) y))) &&
  (P.hood y == packRows 182 ((List.range 546).map (fun i => E.hood (rowId C i) y)))

def PackOK (E : PEnv) (C : Nat) (P : Planes) : Prop :=
  ∀ y i q, y<3 → i<546 → q<182 →
    (P.plane y).testBit (182*i+q) = (row E.D C i).testBit (y*182+q) ∧
    (P.hood y).testBit (182*i+q) = (E.hood (rowId C i) y).testBit q

theorem packCheck_sound {E : PEnv} {C : Nat} {P : Planes} (H : packCheck E C P=true) : PackOK E C P := by
  intro y i q hy hi hq
  have he := allN_sound H hy
  simp [packCheck] at he
  constructor
  · rw [he.1,packRows_bit 182 _ i q (by simpa using hi) hq]
    simp [slice_bit _ _ _ hq]
  · rw [he.2,packRows_bit 182 _ i q (by simpa using hi) hq]
    simp

def factorCheck (F : Factor) : Bool := allN 9 fun k =>
  F.repeated k == packRows 182 (List.replicate 546 (F.masks k))

def FactorOK (F : Factor) : Prop := ∀ k i q, k<9 → i<546 → q<182 →
  (F.repeated k).testBit (182*i+q) = (F.masks k).testBit q

theorem factorCheck_sound {F : Factor} (H : factorCheck F=true) : FactorOK F := by
  intro k i q hk hi hq
  have he : F.repeated k = packRows 182 (List.replicate 546 (F.masks k)) :=
    Nat.beq_eq.mp (allN_sound H hk)
  rw [he,packRows_bit 182 _ i q (by simpa using hi) hq,List.getElem_replicate]

def factoredRel (D : Env) (F : Factor) : Rel := fun x p y q =>
  ∃ i j, i<546 ∧ j<546 ∧ color (i/182)=x ∧ D.target (i%182)=p ∧
    color (j/182)=y ∧ D.target (j%182)=q ∧
    (goodMask D (i%182)).testBit (j%182)=true ∧
    (F.masks (3*(i/182)+j/182)).testBit (j%182)=true

def sparseFactorCheck (D : Env) (C : Nat) (F : Factor) : Bool := allN 546 fun i => allN 3 fun y =>
  subsetMask (slice (row D C i) y) (goodMask D (i%182) &&& F.masks (3*(i/182)+y))

theorem sparseFactor_sound {D : Env} {C : Nat} {F : Factor} (H : sparseFactorCheck D C F=true) :
    SubRel (rel D C) (factoredRel D F) := by
  intro x p y q hh
  obtain ⟨i,j,hi,hj,hx,hp,hy,hq,hb⟩ := hh
  have hj' : j%182<182 := by omega
  have hbit : (slice (row D C i) (j/182)).testBit (j%182)=true := by
    rw [slice_bit _ _ _ hj',show j/182*182+j%182=j by omega,hb]
  have h := subsetMask_sound (allN_sound (allN_sound H hi) (show j/182<3 by omega)) hbit
  simp [Nat.testBit_and] at h
  exact ⟨i,j,hi,hj,hx,hp,hy,hq,h.1,h.2⟩

def factorFeasCheck (F : Factor) (f : Nat) : Bool := allN 9 fun k =>
  subsetMask (F.masks k % 2^182) (feasMask f (4+k))

theorem factorFeas_sound {D : Env} {h C f : Nat} {F : Factor}
    (g : GoodOK D) (fc : FeasOK D h C f) (H : factorFeasCheck F f=true) :
    SubRel (factoredRel D F) (transition h (table D C)) := by
  intro x p y q hh
  obtain ⟨i,j,hi,hj,rfl,rfl,rfl,rfl,hg,hf⟩ := hh
  have hx : i/182<3 := by omega
  have hy : j/182<3 := by omega
  have hp : i%182<182 := by omega
  have hq : j%182<182 := by omega
  have hb : (F.masks (3*(i/182)+j/182) % 2^182).testBit (j%182)=true := by
    rw [Nat.testBit_mod_two_pow]; simp [hq,hf]
  have he := subsetMask_sound (allN_sound H (show 3*(i/182)+j/182<9 by omega)) hb
  have hc := fc (4+ (3*(i/182)+j/182)) (j%182) (by omega) hq he
  rw [show 4+(3*(i/182)+j/182)=4+3*(i/182)+j/182 by omega,port_pair hx hy] at hc
  exact ⟨g.1 _ _ hp hq hg,hc⟩

-- Three intersections and two unions per destination colour, no per-edge
-- search in the finite multiplication check. The soundness proof extracts
-- an actual intermediate literal node from the neighbourhood certificate.
def fastMulCheck (A C : Planes) (B : Factor) : Bool := allN 3 fun y =>
  subsetMask (C.plane y) ((A.hood 0 &&& B.repeated y) |||
    (A.hood 1 &&& B.repeated (3+y)) ||| (A.hood 2 &&& B.repeated (6+y)))

theorem fastMul_sound {E : PEnv} {a c : Nat} {A C : Planes} {B : Factor}
    (ho : HoodOK E) (ha : PackOK E a A) (hc : PackOK E c C) (hb : FactorOK B)
    (H : fastMulCheck A C B=true) :
    SubRel (rel E.D c) (compose (rel E.D a) (factoredRel E.D B)) := by
  intro x p y q hh
  obtain ⟨i,j,hi,hj,hx,hp,hy,hq,hbit⟩ := hh
  have jy : j/182<3 := by omega
  have jq : j%182<182 := by omega
  have hC : (C.plane (j/182)).testBit (182*i+j%182)=true := by
    rw [(hc (j/182) i (j%182) jy hi jq).1,show j/182*182+j%182=j by omega,hbit]
  have he := subsetMask_sound (allN_sound H jy) hC
  simp [Nat.testBit_or,Nat.testBit_and] at he
  have hE : ∃ z, z<3 ∧ (A.hood z).testBit (182*i+j%182)=true ∧
      (B.repeated (3*z+j/182)).testBit (182*i+j%182)=true := by
    rcases he with (h0|h1)|h2
    · exact ⟨0,by decide,h0.1,by simpa using h0.2⟩
    · exact ⟨1,by decide,h1.1,by simpa using h1.2⟩
    · exact ⟨2,by decide,h2.1,by simpa using h2.2⟩
  obtain ⟨z,hz,hA,hB⟩ := hE
  rw [(ha z i (j%182) hz hi jq).2] at hA
  have idBound : rowId a i<2^14 := Nat.mod_lt _ (by decide)
  obtain ⟨k,hk,hkz,hak,hkg⟩ := ho (rowId a i) z (j%182) idBound hz jq hA
  rw [hb (3*z+j/182) i (j%182) (by omega) hi jq,← hkz] at hB
  exact ⟨color (k/182),E.D.target (k%182),⟨i,k,hi,hk,hx,hp,rfl,rfl,hak⟩,
    ⟨k,j,hk,hj,rfl,rfl,hy,hq,hkg,hB⟩⟩

#print axioms packRows_bit
#print axioms hoodCheck_sound
#print axioms fastMul_sound

structure FastCatalog where
  C : Catalog
  E : PEnv
  sameEnv : E.D=C.D
  tPlanes : Nat → Planes
  wPlanes : Nat → Planes
  factors : Nat → Factor

def fastTransCheck (F : FastCatalog) (i : Nat) : Bool :=
  let j := F.C.transChoice i
  decide (j<17) && factorFeasCheck (F.factors j) (F.C.r i).feas

def fastPairCheck (F : FastCatalog) (i j : Nat) : Bool :=
  let k := F.C.pairChoice i j
  decide (k<221) && fastMulCheck (F.tPlanes i) (F.wPlanes k) (F.factors j)

def fastExtendCheck (F : FastCatalog) (i j : Nat) : Bool :=
  let k := F.C.extendChoice i j
  decide (k<221) && fastMulCheck (F.wPlanes i) (F.wPlanes k) (F.factors j)

structure FastChecks (F : FastCatalog) : Prop where
  good : ∀ i, i<182 → checkGoodRow F.C.D i=true
  leaf : leafCheck F.C=true
  root : ∀ i, i<31 → rootCheck F.C i=true
  bridge : ∀ i, i<31 → bridgeCheck F.C i=true
  sum : ∀ i j, i<31 → j<4 → sumCheck F.C i j=true
  close : ∀ i, i<221 → closeCheck F.C i=true
  hood : ∀ i, i<2^14 → hoodCheck F.E i=true
  factor : ∀ i, i<17 → factorCheck (F.factors i)=true
  packT : ∀ i, i<17 → packCheck F.E (F.C.t i) (F.tPlanes i)=true
  packW : ∀ i, i<221 → packCheck F.E (F.C.w i) (F.wPlanes i)=true
  sparseT : ∀ i, i<17 → sparseFactorCheck F.C.D (F.C.t i) (F.factors i)=true
  trans : ∀ i, i<31 → fastTransCheck F i=true
  pair : ∀ i j, i<17 → j<17 → fastPairCheck F i j=true
  extend : ∀ i j, i<221 → j<17 → fastExtendCheck F i j=true

def fastTransRel (F : FastCatalog) (A : Rel) : Prop :=
  ∃ i, i<17 ∧ A=factoredRel F.C.D (F.factors i)

theorem fastRootFeas (F : FastCatalog) (H : FastChecks F) (i : Nat) (hi : i<31) :
    FeasOK F.C.D (F.C.r i).h (F.C.r i).code (F.C.r i).feas := by
  have hh := H.root i hi
  simp [rootCheck] at hh
  exact checkFeas_sound hh.1

theorem composeLeft_mono {A A' B : Rel} (h : SubRel A A') : SubRel (compose A B) (compose A' B) := by
  intro x p y q H
  obtain ⟨c,t,ha,hb⟩ := H
  exact ⟨c,t,h _ _ _ _ ha,hb⟩

def fastCertificate (F : FastCatalog) (H : FastChecks F) : Certificate where
  R := rootTable F.C
  B := blockTable F.C
  T := fastTransRel F
  W := walkRel F.C
  leafCovered := by
    have hh := H.leaf
    simp [leafCheck] at hh
    obtain ⟨⟨⟨hi,hd⟩,hs⟩,hc⟩ := hh
    exact ⟨_,⟨F.C.leafIndex,hi,hd,hs,rfl⟩,checkLeaf_sound hc⟩
  rootAccepts := by
    intro h A hh
    obtain ⟨i,hi,hd,hs,rfl⟩ := hh
    have hr := H.root i hi
    simp [rootCheck,hs] at hr
    rw [← hd]
    exact accept_sound (fastRootFeas F H i hi) hr.2
  bridgeCovered := by
    intro h s A hh
    obtain ⟨i,hi,hd,hs,rfl⟩ := hh
    have hc := H.bridge i hi
    simp [bridgeCheck] at hc
    obtain ⟨⟨⟨hj,hb⟩,hbs⟩,hc⟩ := hc
    refine ⟨_,⟨F.C.bridgeChoice i,hj,hb,by simpa [hs] using hbs,rfl⟩,?_⟩
    rw [← hd]
    exact checkBridge_sound (checkGood_sound F.C.D H.good) (fastRootFeas F H i hi) hc
  sumCovered := by
    intro h s e t A B hf hg
    obtain ⟨i,hi,hd,hs,rfl⟩ := hf
    obtain ⟨j,hj,he,ht,rfl⟩ := hg
    have hh := H.sum i j hi hj
    simp [sumCheck] at hh
    obtain ⟨⟨⟨hk,hh⟩,hsize⟩,hc⟩ := hh
    exact ⟨_,⟨F.C.sumChoice i j,hk,by simpa [hd,he] using hh,by simpa [hs,ht] using hsize,rfl⟩,checkMerge_sound hc⟩
  transitionCovered := by
    intro h s A hf
    obtain ⟨i,hi,hd,hs,rfl⟩ := hf
    have hh := H.trans i hi
    simp [fastTransCheck] at hh
    refine ⟨_,⟨F.C.transChoice i,hh.1,rfl⟩,?_⟩
    rw [← hd]
    exact factorFeas_sound (checkGood_sound F.C.D H.good) (fastRootFeas F H i hi) hh.2
  pairCovered := by
    intro A B ha hb
    obtain ⟨i,hi,rfl⟩ := ha
    obtain ⟨j,hj,rfl⟩ := hb
    have hh := H.pair i j hi hj
    simp [fastPairCheck] at hh
    refine ⟨_,⟨F.C.pairChoice i j,hh.1,rfl⟩,?_⟩
    have he := fastMul_sound (hoodCheck_sound F.E H.hood) (packCheck_sound (H.packT i hi))
      (packCheck_sound (H.packW _ hh.1)) (factorCheck_sound (H.factor j hj)) hh.2
    rw [F.sameEnv] at he
    exact fun x p y q hv => composeLeft_mono (sparseFactor_sound (H.sparseT i hi)) x p y q (he x p y q hv)
  extendCovered := by
    intro A B ha hb
    obtain ⟨i,hi,rfl⟩ := ha
    obtain ⟨j,hj,rfl⟩ := hb
    have hh := H.extend i j hi hj
    simp [fastExtendCheck] at hh
    refine ⟨_,⟨F.C.extendChoice i j,hh.1,rfl⟩,?_⟩
    have he := fastMul_sound (hoodCheck_sound F.E H.hood) (packCheck_sound (H.packW i hi))
      (packCheck_sound (H.packW _ hh.1)) (factorCheck_sound (H.factor j hj)) hh.2
    rw [F.sameEnv] at he
    exact he
  closeCovered := by
    intro A ha
    obtain ⟨i,hi,rfl⟩ := ha
    have hh := H.close i hi
    simp [closeCheck] at hh
    obtain ⟨⟨⟨hj,hd⟩,hs⟩,hc⟩ := hh
    exact ⟨_,⟨F.C.closeChoice i,hj,hd,hs,rfl⟩,checkClose_sound (checkGood_sound F.C.D H.good) hc⟩

#print axioms fastCertificate
end CactusPacked67
