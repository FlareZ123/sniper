import DiminutionAgent3

/-! Formal converse of McNamara--Steingrimsson Lemma 9.3.
    Uses the complete DiminutionAgent3 connectivity theorem, rather than a
    sufficient occurrence graph as a surrogate for the original interval. -/
namespace SeparableConverse37
open Diminution

set_option maxRecDepth 2000

/-- Value complementation at the relational-pattern level. -/
def flip (p : Pat) : Pat := ⟨p.n, fun i j => p.lt j i⟩
@[simp] theorem flip_n (p : Pat) : (flip p).n = p.n := rfl
@[simp] theorem flip_flip (p : Pat) : flip (flip p) = p := by cases p; rfl

def slice (p : Pat) (a l : Nat) : Pat := ⟨l, fun i j => p.lt (a+i) (a+j)⟩
@[simp] theorem slice_n (p : Pat) (a l : Nat) : (slice p a l).n = l := rfl
@[simp] theorem slice_zero (p : Pat) : slice p 0 p.n = p := by cases p; simp [slice]
@[simp] theorem slice_flip (p : Pat) (a l : Nat) : slice (flip p) a l = flip (slice p a l) := rfl
@[simp] theorem slice_front (p : Pat) (k a l : Nat) : slice (front p k) a l = slice p a l := rfl
@[simp] theorem slice_tail (p : Pat) (k a l : Nat) : slice (tail p k) a l = slice p (k+a) l := by
  simp [slice, tail, Nat.add_assoc]

/-- Nontrivial direct-sum cut and absence thereof. -/
def Decomp (p : Pat) : Prop := ∃ k, 0 < k ∧ k < p.n ∧ Cut p k
def Indecomp (p : Pat) : Prop := ∀ k, 0 < k → k < p.n → ¬ Cut p k

/-- The standard recursive definition of separability: singletons (and the
    harmless empty word), direct sums, and skew sums. -/
inductive RecSep : Pat → Prop
  | small {p : Pat} : p.n ≤ 1 → RecSep p
  | sum {p : Pat} {k : Nat} : 0 < k → k < p.n → Cut p k →
      RecSep (front p k) → RecSep (tail p k) → RecSep p
  | skew {p : Pat} {k : Nat} : 0 < k → k < p.n → Cut (flip p) k →
      RecSep (front p k) → RecSep (tail p k) → RecSep p

/-- Equivalent form suited for induction after removing an extreme block. -/
def AllSlices (p : Pat) : Prop := ∀ a l, a+l ≤ p.n → 2 ≤ l →
  Decomp (slice p a l) ∨ Decomp (flip (slice p a l))

theorem slice_straddle_cut {p : Pat} {k a l : Nat} (hc : Cut p k)
    (ha : a < k) (_hb : k < a+l) (hn : a+l ≤ p.n) : Cut (slice p a l) (k-a) := by
  intro i j hi hj hjn
  change j < l at hjn
  exact hc (a+i) (a+j) (by omega) (by omega) (by omega)

theorem allSlices_flip {p : Pat} (h : AllSlices p) : AllSlices (flip p) := by
  intro a l hn hl
  rw [slice_flip, flip_flip]
  exact (h a l hn hl).symm

theorem allSlices_front {p : Pat} {k : Nat} (h : AllSlices p) (hk : k ≤ p.n) : AllSlices (front p k) := by
  intro a l hn hl
  rw [slice_front]
  simp only [prefix_n] at hn
  exact h a l (by omega) hl

theorem allSlices_tail {p : Pat} {k : Nat} (h : AllSlices p) (hk : k ≤ p.n) : AllSlices (tail p k) := by
  intro a l hn hl
  rw [slice_tail]
  simp only [tail_n] at hn
  exact h (k+a) l (by omega) hl

theorem recSep_allSlices {p : Pat} (h : RecSep p) : AllSlices p := by
  induction h with
  | small hsmall => intro a l hn hl; omega
  | @sum p k hk0 hkn hc _ _ ihL ihR =>
    intro a l hn hl
    by_cases hL : a+l ≤ k
    · simpa only [slice_front] using ihL a l hL hl
    by_cases hR : k ≤ a
    · have h := ihR (a-k) l (by simp only [tail_n]; omega) hl
      rw [slice_tail] at h
      have he : k+(a-k) = a := by omega
      rwa [he] at h
    · left
      exact ⟨k-a,by omega,by simp only [slice_n]; omega,
        slice_straddle_cut hc (by omega) (by omega) hn⟩
  | @skew p k hk0 hkn hc _ _ ihL ihR =>
    intro a l hn hl
    by_cases hL : a+l ≤ k
    · simpa only [slice_front] using ihL a l hL hl
    by_cases hR : k ≤ a
    · have h := ihR (a-k) l (by simp only [tail_n]; omega) hl
      rw [slice_tail] at h
      have he : k+(a-k) = a := by omega
      rwa [he] at h
    · right
      rw [← slice_flip]
      exact ⟨k-a,by omega,by simp only [slice_n]; omega,
        slice_straddle_cut hc (by omega) (by omega) hn⟩

theorem root_cut {p : Pat} (h : AllSlices p) (hn : 2 ≤ p.n) : Decomp p ∨ Decomp (flip p) := by
  simpa only [slice_zero] using h 0 p.n (by omega) hn

theorem allSlices_recSep (p : Pat) (h : AllSlices p) : RecSep p := by
  generalize hn : p.n = n
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    by_cases hs : p.n ≤ 1
    · exact RecSep.small hs
    · rcases root_cut h (by omega) with ⟨k,hk,hkn,hc⟩ | ⟨k,hk,hkn,hc⟩
      · exact RecSep.sum hk hkn hc
          (ih k (by omega) (front p k) (allSlices_front h (by omega)) rfl)
          (ih (p.n-k) (by omega) (tail p k) (allSlices_tail h (by omega)) rfl)
      · simp only [flip_n] at hkn
        exact RecSep.skew hk hkn hc
          (ih k (by omega) (front p k) (allSlices_front h (by omega)) rfl)
          (ih (p.n-k) (by omega) (tail p k) (allSlices_tail h (by omega)) rfl)

theorem recSep_iff_allSlices (p : Pat) : RecSep p ↔ AllSlices p :=
  ⟨recSep_allSlices, allSlices_recSep p⟩

/-- The pattern graph is unchanged by reversing every value comparison. -/
def flipEmb {p q : Pat} (e : Emb p q) : Emb (flip p) (flip q) where
  f := e.f
  bound := e.bound
  strict := e.strict
  rel := fun i j hi hj => e.rel j i hj hi

theorem flipVertex {p q x : Pat} (h : Vertex p q x) : Vertex (flip p) (flip q) (flip x) :=
  ⟨h.1,h.2.1,h.2.2.1.elim (fun e => ⟨flipEmb e⟩),h.2.2.2.elim (fun e => ⟨flipEmb e⟩)⟩

theorem flipLink {p q x y : Pat} (h : Link p q x y) : Link (flip p) (flip q) (flip x) (flip y) := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge (flipVertex hx) (flipVertex hy) (flipEmb e)
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

theorem connected_flip {p q : Pat} (h : Connected p q) : Connected (flip p) (flip q) := by
  intro x y hx hy
  have hxx : Vertex p q (flip x) := by simpa only [flip_flip] using flipVertex hx
  have hyy : Vertex p q (flip y) := by simpa only [flip_flip] using flipVertex hy
  simpa only [flip_flip] using flipLink (h (flip x) (flip y) hxx hyy)

theorem connected_flip_iff (p q : Pat) : Connected (flip p) (flip q) ↔ Connected p q := by
  exact ⟨fun h => by simpa only [flip_flip] using connected_flip h, connected_flip⟩

/-- Find a least witness of a natural-number predicate without any decidability assumption. -/
theorem least_witness {P : Nat → Prop} (h : ∃ n, P n) : ∃ n, P n ∧ ∀ m, m<n → ¬ P m := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases he : ∃ m, m<n ∧ P m
    · obtain ⟨m,hm,hpm⟩ := he
      exact ih m hm hpm
    · exact ⟨n,hn,fun m hm hpm => he ⟨m,hm,hpm⟩⟩

theorem first_exists {p : Pat} (h : Decomp p) : ∃ a, First p a := by
  obtain ⟨a,ha,hmin⟩ := least_witness h
  exact ⟨a,ha.1,ha.2.1,ha.2.2,fun k hk hka hc => hmin k hka ⟨hk,by omega,hc⟩⟩

theorem last_exists {p : Pat} (h : Decomp p) : ∃ z, Last p z := by
  have he : ∃ z, 0<z ∧ z<p.n ∧ Cut p (p.n-z) := by
    obtain ⟨k,hk,hkn,hc⟩ := h
    refine ⟨p.n-k,by omega,by omega,?_⟩
    have he : p.n-(p.n-k)=k := by omega
    rwa [he]
  obtain ⟨z,hz,hmin⟩ := least_witness he
  refine ⟨z,hz.1,hz.2.1,hz.2.2,?_⟩
  intro k hk hkn hc
  apply hmin (p.n-k) (by omega)
  refine ⟨by omega,by omega,?_⟩
  have he : p.n-(p.n-k)=k := by omega
  rwa [he]


/-- Equality of standardized patterns, independent of irrelevant out-of-range data. -/
def PatternEq (p q : Pat) : Prop := p.n = q.n ∧
  ∀ i j, i < p.n → j < p.n → (p.lt i j ↔ q.lt i j)

theorem patternEq_symm {p q : Pat} (h : PatternEq p q) : PatternEq q p := by
  have hn := h.1
  refine ⟨hn.symm,?_⟩
  intro i j hi hj
  exact (h.2 i j (by omega) (by omega)).symm

theorem patternEq_trans {p q t : Pat} (h : PatternEq p q) (g : PatternEq q t) : PatternEq p t := by
  have hn := h.1
  refine ⟨hn.trans g.1,?_⟩
  intro i j hi hj
  exact (h.2 i j hi hj).trans (g.2 i j (by omega) (by omega))

theorem patternEq_flip {p q : Pat} (h : PatternEq p q) : PatternEq (flip p) (flip q) :=
  ⟨h.1,fun i j hi hj => h.2 j i hj hi⟩

theorem cut_of_patternEq {p q : Pat} (h : PatternEq p q) {k : Nat} (hc : Cut p k) : Cut q k := by
  intro i j hi hj hjn
  have hn := h.1
  have hcut := hc i j hi hj (by omega)
  exact ⟨(h.2 i j (by omega) (by omega)).1 hcut.1,
    fun hji => hcut.2 ((h.2 j i (by omega) (by omega)).2 hji)⟩

theorem indecomp_of_patternEq {p q : Pat} (h : PatternEq p q) (hi : Indecomp p) : Indecomp q := by
  intro k hk hkn hc
  exact hi k hk (by have hn := h.1; omega) (cut_of_patternEq (patternEq_symm h) hc)

/-- A position interval has consecutive value ranks precisely when no outside
    value is interleaved with its inside values. Here we use the stronger-looking
    but equivalent uniform-side formulation for distinct words. -/
def Homogeneous (q : Pat) (a l : Nat) : Prop :=
  ∀ j, j < q.n → (j < a ∨ a+l ≤ j) →
    (∀ i, a ≤ i → i < a+l → q.lt j i ∧ ¬ q.lt i j) ∨
    (∀ i, a ≤ i → i < a+l → q.lt i j ∧ ¬ q.lt j i)

def PlusDouble (q : Pat) (a r : Nat) : Prop :=
  PatternEq (slice q a r) (slice q (a+r) r) ∧
  Indecomp (slice q a r) ∧ Cut (slice q a (2*r)) r

def SignedDouble (q : Pat) (a r : Nat) : Prop :=
  PlusDouble q a r ∨ PlusDouble (flip q) a r

/-- The selected copy is the second of the two consecutive equal copies. -/
def keepPos (s r i : Nat) : Nat := if i<s then i else i+r

def deleteBlock (q : Pat) (s r : Nat) : Pat :=
  ⟨q.n-r,fun i j => q.lt (keepPos s r i) (keepPos s r j)⟩
@[simp] theorem deleteBlock_n (q : Pat) (s r : Nat) : (deleteBlock q s r).n = q.n-r := rfl
@[simp] theorem deleteBlock_flip (q : Pat) (s r : Nat) : deleteBlock (flip q) s r = flip (deleteBlock q s r) := rfl

def Witness (p q : Pat) (r : Nat) : Prop := ∃ a,
  a+2*r ≤ q.n ∧ Homogeneous q a (2*r) ∧ SignedDouble q a r ∧
  PatternEq p (deleteBlock q (a+r) r)

theorem homogeneous_flip {q : Pat} {a l : Nat} (h : Homogeneous q a l) : Homogeneous (flip q) a l := by
  intro j hj hout
  exact (h j hj hout).symm

theorem witness_flip {p q : Pat} {r : Nat} (h : Witness p q r) : Witness (flip p) (flip q) r := by
  obtain ⟨a,ha,hh,hd,he⟩ := h
  refine ⟨a,ha,homogeneous_flip hh,?_,?_⟩
  · unfold SignedDouble at hd ⊢
    rw [flip_flip]
    exact hd.symm
  · rw [deleteBlock_flip]
    exact patternEq_flip he

/-- Restrict an occurrence known to be contained in a position interval. -/
def restrictEmb {p q : Pat} (e : Emb p q) (a l : Nat)
    (ha : ∀ i, i<p.n → a ≤ e.f i) (hb : ∀ i, i<p.n → e.f i<a+l) : Emb p (slice q a l) where
  f := fun i => e.f i-a
  bound := fun i hi => by have h := hb i hi; have h0 := ha i hi; change e.f i-a<l; omega
  strict := fun i j hij hj => by
    have h1 := ha i (by omega)
    have h2 := e.strict i j hij hj
    omega
  rel := fun i j hi hj => by
    have h1 := ha i hi
    have h2 := ha j hj
    have hi' : a+(e.f i-a)=e.f i := by omega
    have hj' : a+(e.f j-a)=e.f j := by omega
    change p.lt i j ↔ q.lt (a+(e.f i-a)) (a+(e.f j-a))
    rw [hi',hj']
    exact e.rel i j hi hj

theorem unused_in_slice {p q : Pat} (e : Emb p q) (a l : Nat)
    (ha : ∀ i, i<p.n → a ≤ e.f i) (hb : ∀ i, i<p.n → e.f i<a+l)
    (hl : p.n<l) (hn : a+l≤q.n) : ∃ j, a≤j ∧ j<a+l ∧ Unused e j := by
  let f := restrictEmb e a l ha hb
  obtain ⟨j,hj⟩ := unused_exists f hl
  refine ⟨a+j,by omega,by have h := hj.1; change j<l at h; omega,?_,?_⟩
  · have h := hj.1; change j<l at h; omega
  · intro i hi he
    apply hj.2 i hi
    change e.f i-a=j
    omega

theorem equal_length_emb {p q : Pat} (e : Emb p q) (hn : p.n=q.n) : PatternEq p q := by
  classical
  have cover : ∀ j, j<q.n → ∃ i, i<p.n ∧ e.f i=j := by
    intro j hj
    apply Classical.byContradiction
    intro he
    have hu : Unused e j := ⟨hj,fun i hi h => he ⟨i,hi,h⟩⟩
    have hlen := (factor e j hu).length_le
    change p.n≤q.n-1 at hlen
    omega
  refine ⟨hn,?_⟩
  intro i j hi hj
  have hi' := (e.cover_initial q.n cover i (by omega)).2
  have hj' := (e.cover_initial q.n cover j (by omega)).2
  simpa only [hi',hj'] using e.rel i j hi hj

/-- No occurrence of a sum-indecomposable pattern can straddle a sum cut. -/
theorem confined {p q : Pat} (e : Emb p q) (hp : Indecomp p) {c : Nat} (hc : Cut q c) :
    (∀ i, i<p.n → e.f i<c) ∨ (∀ i, i<p.n → c≤e.f i) := by
  obtain ⟨k,hk⟩ := split_exists e c
  by_cases h0 : k=0
  · right
    intro i hi
    have h := hk.2 i hi
    omega
  by_cases hn : k=p.n
  · left
    intro i hi
    exact (hk.2 i hi).2 (by omega)
  · exfalso
    exact hp k (by omega) (by have h := hk.1; omega) (pullback_cut e hc hk)

/-- A disconnected pair of occurrence components on opposite sides of a sum
    cut forces the two sides to be exactly two copies of the bottom. -/
theorem exceptional_sides {p q : Pat} {c : Nat} (_hc0 : 0<c) (hcn : c<q.n)
    (hr : p.n+3≤q.n) {e f : Emb p q}
    (he : ∀ i, i<p.n → e.f i<c) (hf : ∀ i, i<p.n → c≤f.f i)
    (hd : ¬ OccConnected e f) :
    c=p.n ∧ q.n=2*p.n ∧ PatternEq p (slice q 0 c) ∧ PatternEq p (slice q c (q.n-c)) := by
  let el := restrictEmb e 0 c (by omega) (by simpa only [Nat.zero_add] using he)
  let fr := restrictEmb f c (q.n-c) hf (by intro i hi; have h := f.bound i hi; omega)
  have hl := el.length_le
  have hr' := fr.length_le
  change p.n≤c at hl
  change p.n≤q.n-c at hr'
  have hle : c≤p.n := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨j,_,hj,hj'⟩ := unused_in_slice e 0 c (by omega)
      (by simpa only [Nat.zero_add] using he) (by omega) (by omega)
    apply hd (shared_unused hr hj' ⟨hj'.1,?_⟩)
    intro i hi h
    have h' := hf i hi
    omega
  have hre : q.n-c≤p.n := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨j,hj,_,hj'⟩ := unused_in_slice f c (q.n-c) hf
      (by intro i hi; have h := f.bound i hi; omega) (by omega) (by omega)
    apply hd (shared_unused hr ⟨hj'.1,?_⟩ hj')
    intro i hi h
    have h' := he i hi
    omega
  exact ⟨by omega,by omega,equal_length_emb el (by change p.n=c; omega),
    equal_length_emb fr (by change p.n=q.n-c; omega)⟩

theorem exceptional_cut {p q : Pat} (hp : Indecomp p) {c : Nat}
    (hc0 : 0<c) (hcn : c<q.n) (hc : Cut q c) (hr : p.n+3≤q.n)
    (hd : ¬ Connected p q) :
    c=p.n ∧ q.n=2*p.n ∧ PatternEq p (slice q 0 c) ∧ PatternEq p (slice q c (q.n-c)) := by
  classical
  have he : ∃ e f : Emb p q, ¬ OccConnected e f := by
    apply Classical.byContradiction
    intro hn
    apply hd
    apply connected_of_occ hr
    intro e f
    apply Classical.byContradiction
    intro h
    exact hn ⟨e,f,h⟩
  obtain ⟨e,f,hef⟩ := he
  rcases confined e hp hc with hel | her <;> rcases confined f hp hc with hfl | hfr
  · exfalso
    apply hef (shared_unused hr (j := c) ⟨hcn,?_⟩ ⟨hcn,?_⟩)
    · intro i hi h; have h' := hel i hi; omega
    · intro i hi h; have h' := hfl i hi; omega
  · exact exceptional_sides hc0 hcn hr hel hfr hef
  · exact exceptional_sides hc0 hcn hr hfl her (fun h => hef (occ_symm h))
  · exfalso
    apply hef (shared_unused hr (j := 0) ⟨by omega,?_⟩ ⟨by omega,?_⟩)
    · intro i hi h; have h' := her i hi; omega
    · intro i hi h; have h' := hfr i hi; omega

/-- Base case of the actual separable induction, with a literal deletion witness. -/
theorem indecomp_witness {p q : Pat} {r c : Nat} (hp : Indecomp p) (hc0 : 0<c)
    (hcn : c<q.n) (hc : Cut q c) (hr : 3≤r) (hn : q.n=p.n+r)
    (hd : ¬ Connected p q) : Witness p q r := by
  obtain ⟨he,hq,hl,hr'⟩ := exceptional_cut hp hc0 hcn hc (by omega) hd
  have hpr : p.n=r := by omega
  have hcr : c=r := by omega
  have hqr : q.n=2*r := by omega
  have htail : q.n-c=r := by omega
  rw [hcr] at hl hr'
  have htail' : q.n-r=r := by omega
  rw [htail'] at hr'
  refine ⟨0,by omega,?_,Or.inl ?_,?_⟩
  · intro j hj hout; omega
  · refine ⟨?_,indecomp_of_patternEq hl hp,?_⟩
    · simpa only [Nat.zero_add] using patternEq_trans (patternEq_symm hl) hr'
    · have hslice : slice q 0 (2*r)=q := by rw [← hqr,slice_zero]
      rw [hslice,← hcr]
      exact hc
  · refine ⟨by simp only [deleteBlock_n]; omega,?_⟩
    intro i j hi hj
    have hir : i<r := by omega
    have hjr : j<r := by omega
    simpa [deleteBlock,keepPos,slice,hir,hjr] using hl.2 i j hi hj


@[simp] theorem flip_tail (p : Pat) (k : Nat) : flip (tail p k) = tail (flip p) k := rfl
@[simp] theorem flip_front (p : Pat) (k : Nat) : flip (front p k) = front (flip p) k := rfl

theorem signedDouble_tail {q : Pat} {k a r : Nat} (h : SignedDouble (tail q k) a r) :
    SignedDouble q (k+a) r := by
  simpa only [SignedDouble,PlusDouble,flip_tail,slice_tail,Nat.add_assoc] using h

theorem signedDouble_front {q : Pat} {k a r : Nat} (h : SignedDouble (front q k) a r) :
    SignedDouble q a r := by
  simpa only [SignedDouble,PlusDouble,flip_front,slice_front] using h

/-- Reinserting a common sum-prefix preserves value contiguity. -/
theorem homogeneous_tail {q : Pat} {k a l : Nat} (hc : Cut q k)
    (ha : a+l≤q.n-k) (h : Homogeneous (tail q k) a l) : Homogeneous q (k+a) l := by
  intro j hj hout
  by_cases hjk : j<k
  · left
    intro i hi hin
    exact hc j i hjk (by omega) (by omega)
  · have hj' : k+(j-k)=j := by omega
    have hout' : j-k<a ∨ a+l≤j-k := by omega
    rcases h (j-k) (by simp only [tail_n]; omega) hout' with hL | hR
    · left
      intro i hi hin
      have hi' : k+(i-k)=i := by omega
      have h' := hL (i-k) (by omega) (by omega)
      change q.lt (k+(j-k)) (k+(i-k)) ∧ ¬q.lt (k+(i-k)) (k+(j-k)) at h'
      simpa only [hi',hj'] using h'
    · right
      intro i hi hin
      have hi' : k+(i-k)=i := by omega
      have h' := hR (i-k) (by omega) (by omega)
      change q.lt (k+(i-k)) (k+(j-k)) ∧ ¬q.lt (k+(j-k)) (k+(i-k)) at h'
      simpa only [hi',hj'] using h'

/-- Reinserting a common sum-suffix preserves value contiguity. -/
theorem homogeneous_front {q : Pat} {k a l : Nat} (hc : Cut q k)
    (ha : a+l≤k) (h : Homogeneous (front q k) a l) : Homogeneous q a l := by
  intro j hj hout
  by_cases hjk : j<k
  · exact h j hjk hout
  · right
    intro i hi hin
    exact hc i j (by omega) (by omega) hj

theorem keepPos_ge (s r i : Nat) : i≤keepPos s r i := by
  unfold keepPos; split <;> omega

theorem keepPos_bound {s r i n : Nat} (hi : i<n-r) : keepPos s r i<n := by
  unfold keepPos; split <;> omega

theorem keepPos_shift (k s r i : Nat) : keepPos (k+s) r (k+i)=k+keepPos s r i := by
  by_cases hi : i<s
  · have h : k+i<k+s := by omega
    simp [keepPos,hi,h]
  · have h : ¬k+i<k+s := by omega
    simp [keepPos,hi,h,Nat.add_assoc]

theorem keepPos_unshift {k s r i : Nat} (hi : k≤i) :
    keepPos (k+s) r i=k+keepPos s r (i-k) := by
  calc
    keepPos (k+s) r i = keepPos (k+s) r (k+(i-k)) := by rw [Nat.add_sub_of_le hi]
    _ = k+keepPos s r (i-k) := keepPos_shift k s r (i-k)

/-- Exact deletion after adding a matched initial block. -/
theorem deletion_tail_lift {p q : Pat} {k s r : Nat}
    (hkp : k≤p.n) (_hkq : k≤q.n) (hp : Cut p k) (hq : Cut q k)
    (hm : Match p q k k) (hn : q.n=p.n+r)
    (he : PatternEq (tail p k) (deleteBlock (tail q k) s r)) :
    PatternEq p (deleteBlock q (k+s) r) := by
  refine ⟨by simp only [deleteBlock_n]; omega,?_⟩
  intro i j hi hj
  change p.lt i j ↔ q.lt (keepPos (k+s) r i) (keepPos (k+s) r j)
  have bi : keepPos (k+s) r i<q.n := keepPos_bound (by omega)
  have bj : keepPos (k+s) r j<q.n := keepPos_bound (by omega)
  by_cases hik : i<k
  · have hi' : keepPos (k+s) r i=i := by simp [keepPos,show i<k+s by omega]
    rw [hi']
    by_cases hjk : j<k
    · have hj' : keepPos (k+s) r j=j := by simp [keepPos,show j<k+s by omega]
      rw [hj']
      exact hm.2 i j hik hjk
    · exact iff_of_true (hp i j hik (by omega) hj).1
        (hq i (keepPos (k+s) r j) hik (by have h := keepPos_ge (k+s) r j; omega) bj).1
  · by_cases hjk : j<k
    · have hj' : keepPos (k+s) r j=j := by simp [keepPos,show j<k+s by omega]
      rw [hj']
      exact iff_of_false (hp j i hjk (by omega) hi).2
        (hq j (keepPos (k+s) r i) hjk (by have h := keepPos_ge (k+s) r i; omega) bi).2
    · have hi' : k+(i-k)=i := by omega
      have hj' : k+(j-k)=j := by omega
      have h := he.2 (i-k) (j-k) (by simp only [tail_n]; omega) (by simp only [tail_n]; omega)
      change p.lt (k+(i-k)) (k+(j-k)) ↔
        q.lt (k+keepPos s r (i-k)) (k+keepPos s r (j-k)) at h
      rw [keepPos_unshift (by omega : k≤i),keepPos_unshift (by omega : k≤j)]
      simpa only [hi',hj'] using h

/-- Exact deletion after adding a matched terminal block. -/
theorem deletion_front_lift {p q : Pat} {z s r : Nat}
    (hzp : z≤p.n) (hzq : z≤q.n) (hp : Cut p (p.n-z)) (hq : Cut q (q.n-z))
    (hm : LastMatch p q z z) (hn : q.n=p.n+r) (hs : s+r≤q.n-z)
    (he : PatternEq (front p (p.n-z)) (deleteBlock (front q (q.n-z)) s r)) :
    PatternEq p (deleteBlock q s r) := by
  refine ⟨by simp only [deleteBlock_n]; omega,?_⟩
  intro i j hi hj
  change p.lt i j ↔ q.lt (keepPos s r i) (keepPos s r j)
  have bi : keepPos s r i<q.n := keepPos_bound (by omega)
  have bj : keepPos s r j<q.n := keepPos_bound (by omega)
  by_cases hik : i<p.n-z
  · have hil : keepPos s r i<q.n-z := keepPos_bound (by omega)
    by_cases hjk : j<p.n-z
    · exact he.2 i j hik hjk
    · have hj' : keepPos s r j=j+r := by simp [keepPos,show ¬j<s by omega]
      rw [hj'] at bj ⊢
      exact iff_of_true (hp i j hik (by omega) hj).1
        (hq (keepPos s r i) (j+r) hil (by omega) bj).1
  · have hi' : keepPos s r i=i+r := by simp [keepPos,show ¬i<s by omega]
    rw [hi'] at bi ⊢
    by_cases hjk : j<p.n-z
    · have hjl : keepPos s r j<q.n-z := keepPos_bound (by omega)
      exact iff_of_false (hp j i hjk (by omega) hi).2
        (hq (keepPos s r j) (i+r) hjl (by omega) bi).2
    · have hj' : keepPos s r j=j+r := by simp [keepPos,show ¬j<s by omega]
      rw [hj']
      have h := hm.2 (i-(p.n-z)) (j-(p.n-z)) (by omega) (by omega)
      have hpi : p.n-z+(i-(p.n-z))=i := by omega
      have hpj : p.n-z+(j-(p.n-z))=j := by omega
      have hqi : q.n-z+(i-(p.n-z))=i+r := by omega
      have hqj : q.n-z+(j-(p.n-z))=j+r := by omega
      simpa only [hpi,hpj,hqi,hqj] using h

theorem witness_tail_lift {p q : Pat} {k r : Nat}
    (hkp : k≤p.n) (hkq : k≤q.n) (hp : Cut p k) (hq : Cut q k)
    (hm : Match p q k k) (hn : q.n=p.n+r)
    (h : Witness (tail p k) (tail q k) r) : Witness p q r := by
  obtain ⟨a,ha,hh,hd,he⟩ := h
  simp only [tail_n] at ha
  refine ⟨k+a,by omega,homogeneous_tail hq ha hh,signedDouble_tail hd,?_⟩
  rw [Nat.add_assoc]
  exact deletion_tail_lift hkp hkq hp hq hm hn he

theorem witness_front_lift {p q : Pat} {z r : Nat}
    (hzp : z≤p.n) (hzq : z≤q.n) (hp : Cut p (p.n-z)) (hq : Cut q (q.n-z))
    (hm : LastMatch p q z z) (hn : q.n=p.n+r)
    (h : Witness (front p (p.n-z)) (front q (q.n-z)) r) : Witness p q r := by
  obtain ⟨a,ha,hh,hd,he⟩ := h
  simp only [prefix_n] at ha
  exact ⟨a,by omega,homogeneous_front hq ha hh,signedDouble_front hd,
    deletion_front_lift hzp hzq hp hq hm hn (by omega) he⟩

/-- One step of the induction when the upper permutation has a sum root. -/
theorem sum_step {p q : Pat} {r : Nat} (hq : Decomp q) (hs : AllSlices q)
    (hr : 3≤r) (hn : q.n=p.n+r) (hd : ¬ Connected p q)
    (ih : ∀ p' q' : Pat, q'.n<q.n → AllSlices q' → q'.n=p'.n+r →
      ¬Connected p' q' → Witness p' q' r) : Witness p q r := by
  classical
  by_cases hp : Decomp p
  · obtain ⟨a,ha⟩ := first_exists hp
    obtain ⟨b,hb⟩ := first_exists hq
    obtain ⟨z,hz⟩ := last_exists hp
    obtain ⟨w,hw⟩ := last_exists hq
    rcases diminution_forward ha hb hz hw (by omega) hd with ⟨hm,hd'⟩ | ⟨hm,hd'⟩
    · have he := hm.1
      subst b
      have hap := ha.2.1
      have haq := hb.2.1
      have ha0 := ha.1
      have h := ih (tail p a) (tail q a) (by simp only [tail_n]; omega)
        (allSlices_tail hs (by omega)) (by simp only [tail_n]; omega) hd'
      exact witness_tail_lift (by omega) (by omega) ha.2.2.1 hb.2.2.1 hm hn h
    · have he := hm.1
      subst w
      have hzp := hz.2.1
      have hzq := hw.2.1
      have hz0 := hz.1
      have h := ih (front p (p.n-z)) (front q (q.n-z)) (by simp only [prefix_n]; omega)
        (allSlices_front hs (by omega)) (by simp only [prefix_n]; omega) hd'
      exact witness_front_lift (by omega) (by omega) hz.2.2.1 hw.2.2.1 hm hn h
  · have hp' : Indecomp p := fun k hk hkn hc => hp ⟨k,hk,hkn,hc⟩
    obtain ⟨c,hc0,hcn,hc⟩ := hq
    exact indecomp_witness hp' hc0 hcn hc hr hn hd

/-- Full converse by strong induction on upper length. The bottom need not be
    separately assumed separable; actual disconnection supplies containment. -/
theorem converse_allSlices (p q : Pat) (r : Nat) (hr : 3≤r) (hn : q.n=p.n+r)
    (hs : AllSlices q) (hd : ¬Connected p q) : Witness p q r := by
  generalize he : q.n=n
  induction n using Nat.strongRecOn generalizing p q with
  | ind n ih =>
    rcases root_cut hs (by omega) with hq | hq
    · apply sum_step hq hs hr hn hd
      intro p' q' hlt hs' hn' hd'
      exact ih q'.n (by omega) p' q' hn' hs' hd' rfl
    · have hd' : ¬Connected (flip p) (flip q) := fun h => hd ((connected_flip_iff p q).1 h)
      have h := sum_step (p := flip p) (q := flip q) hq (allSlices_flip hs) hr hn hd' (by
        intro p' q' hlt hs' hn' hd''
        change q'.n<q.n at hlt
        exact ih q'.n (by omega) p' q' hn' hs' hd'' rfl)
      simpa only [flip_flip] using witness_flip h

/-- Recursive separability is the usual classical sum/skew construction. -/
theorem converse (p q : Pat) (r : Nat) (hr : 3≤r) (hn : q.n=p.n+r)
    (hs : RecSep q) (hd : ¬Connected p q) : Witness p q r :=
  converse_allSlices p q r hr hn (recSep_allSlices hs) hd

/-- Original permutation-word statement: for a disconnected open interval of
    rank at least three, the upper word contains a consecutive-position,
    consecutive-value-rank double of an indecomposable block in one orientation,
    whose second-copy deletion gives the lower pattern. -/
theorem word_converse (p q : Word) (hr : p.n+3≤q.n) (hs : RecSep q.pat)
    (hd : ¬WordConnected p q) : Witness p.pat q.pat (q.n-p.n) := by
  apply converse p.pat q.pat (q.n-p.n)
  · omega
  · change q.n=p.n+(q.n-p.n); omega
  · exact hs
  · exact fun h => hd ((word_connected_iff p q).2 h)

/-- The deletion map is exactly the increasing enumeration of all positions
    outside the deleted half-open interval. -/
theorem keepPos_strict (s r : Nat) {i j : Nat} (h : i<j) : keepPos s r i<keepPos s r j := by
  unfold keepPos; split <;> split <;> omega

theorem keepPos_outside (s r i : Nat) : keepPos s r i<s ∨ s+r≤keepPos s r i := by
  unfold keepPos; split <;> omega

theorem keepPos_range {s r n j : Nat} (hs : s+r≤n) :
    (∃ i, i<n-r ∧ keepPos s r i=j) ↔ (j<n ∧ (j<s ∨ s+r≤j)) := by
  constructor
  · intro ⟨i,hi,he⟩
    rw [← he]
    exact ⟨keepPos_bound hi,keepPos_outside s r i⟩
  · intro ⟨hj,hout⟩
    rcases hout with h | h
    · exact ⟨j,by omega,by simp [keepPos,h]⟩
    · refine ⟨j-r,by omega,?_⟩
      have hn : ¬ j-r<s := by omega
      simp [keepPos,hn,Nat.sub_add_cancel (by omega : r≤j)]

/-- Actual word deletion, not merely an abstract equal-length relation. -/
def eraseWord (q : Word) (s r : Nat) : Word where
  n := q.n-r
  value := fun i => q.value (keepPos s r i)
  distinct := fun i j hi hj he => by
    have h := q.distinct _ _ (keepPos_bound hi) (keepPos_bound hj) he
    apply Classical.byContradiction
    intro hn
    rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
    · have h' := keepPos_strict s r hlt; omega
    · have h' := keepPos_strict s r hgt; omega

@[simp] theorem eraseWord_pat (q : Word) (s r : Nat) :
    (eraseWord q s r).pat=deleteBlock q.pat s r := rfl

/-- The conventional consecutive-value-rank condition in a distinct word:
    no outside letter has a value strictly between two letters inside. -/
def NoBetween (q : Word) (a l : Nat) : Prop :=
  ∀ j, j<q.n → (j<a ∨ a+l≤j) → ∀ i k, a≤i → i<a+l → a≤k → k<a+l →
    ¬ (q.value i<q.value j ∧ q.value j<q.value k)

theorem homogeneous_noBetween {q : Word} {a l : Nat} (h : Homogeneous q.pat a l) : NoBetween q a l := by
  intro j hj hout i k hi hil hk hkl hbetween
  rcases h j hj hout with hL | hR
  · exact (hL i hi hil).2 hbetween.1
  · exact (hR k hk hkl).2 hbetween.2

theorem noBetween_homogeneous {q : Word} {a l : Nat} (hl : 0<l) (ha : a+l≤q.n)
    (h : NoBetween q a l) : Homogeneous q.pat a l := by
  intro j hj hout
  have hja : j≠a := by omega
  have hv : q.value j≠q.value a := fun he => hja (q.distinct j a hj (by omega) he)
  rcases Int.lt_or_gt_of_ne hv with hlt | hgt
  · left
    intro i hi hin
    have hji : j≠i := by omega
    have hv' : q.value j≠q.value i := fun he => hji (q.distinct j i hj (by omega) he)
    have hp : q.value j<q.value i := by
      rcases Int.lt_or_gt_of_ne hv' with hh | hh
      · exact hh
      · exact False.elim (h j hj hout i a hi hin (by omega) (by omega) ⟨hh,hlt⟩)
    exact ⟨hp,by change ¬q.value i<q.value j; omega⟩
  · right
    intro i hi hin
    have hij : i≠j := by omega
    have hv' : q.value i≠q.value j := fun he => hij (q.distinct i j (by omega) hj he)
    have hp : q.value i<q.value j := by
      rcases Int.lt_or_gt_of_ne hv' with hh | hh
      · exact hh
      · exact False.elim (h j hj hout a i (by omega) (by omega) hi hin ⟨hgt,hh⟩)
    exact ⟨hp,by change ¬q.value j<q.value i; omega⟩

theorem homogeneous_iff_noBetween {q : Word} {a l : Nat} (hl : 0<l) (ha : a+l≤q.n) :
    Homogeneous q.pat a l ↔ NoBetween q a l :=
  ⟨homogeneous_noBetween,noBetween_homogeneous hl ha⟩

theorem plusDouble_second_indecomp {q : Pat} {a r : Nat} (h : PlusDouble q a r) :
    Indecomp (slice q (a+r) r) := indecomp_of_patternEq h.1 h.2.1

theorem signedDouble_eq {q : Pat} {a r : Nat} (h : SignedDouble q a r) :
    PatternEq (slice q a r) (slice q (a+r) r) := by
  rcases h with hp | hm
  · exact hp.1
  · have h' := patternEq_flip hm.1
    rw [slice_flip,slice_flip,flip_flip,flip_flip] at h'
    exact h'

/-- Equal adjacent copies inside a value interval may be deleted on either
    side, with the same standardized result. -/
theorem delete_either {q : Pat} {a r : Nat} (ha : a+2*r≤q.n)
    (hh : Homogeneous q a (2*r)) (he : PatternEq (slice q a r) (slice q (a+r) r)) :
    PatternEq (deleteBlock q a r) (deleteBlock q (a+r) r) := by
  refine ⟨rfl,?_⟩
  intro i j hi hj
  change i<q.n-r at hi
  change j<q.n-r at hj
  change q.lt (keepPos a r i) (keepPos a r j) ↔
    q.lt (keepPos (a+r) r i) (keepPos (a+r) r j)
  have insideMap : ∀ k, a≤k → k<a+r → keepPos a r k=k+r ∧ keepPos (a+r) r k=k := by
    intro k hk hkr
    simp [keepPos,show ¬k<a by omega,hkr]
  have outsideMap : ∀ k, k<q.n-r → (k<a ∨ a+r≤k) →
      keepPos a r k=keepPos (a+r) r k ∧ keepPos a r k<q.n ∧
      (keepPos a r k<a ∨ a+2*r≤keepPos a r k) := by
    intro k hk hout
    rcases hout with hl | hr
    · simp [keepPos,hl,show k<a+r by omega]
      omega
    · simp [keepPos,show ¬k<a by omega,show ¬k<a+r by omega]
      omega
  by_cases hiI : a≤i ∧ i<a+r
  · obtain ⟨hil,hir⟩ := hiI
    obtain ⟨hie1,hie2⟩ := insideMap i hil hir
    rw [hie1,hie2]
    by_cases hjI : a≤j ∧ j<a+r
    · obtain ⟨hjl,hjr⟩ := hjI
      obtain ⟨hje1,hje2⟩ := insideMap j hjl hjr
      rw [hje1,hje2]
      have h := he.2 (i-a) (j-a) (by simp only [slice_n]; omega) (by simp only [slice_n]; omega)
      change q.lt (a+(i-a)) (a+(j-a)) ↔ q.lt (a+r+(i-a)) (a+r+(j-a)) at h
      have h1 : a+(i-a)=i := by omega
      have h2 : a+(j-a)=j := by omega
      have h3 : a+r+(i-a)=i+r := by omega
      have h4 : a+r+(j-a)=j+r := by omega
      simpa only [h1,h2,h3,h4] using h.symm
    · obtain ⟨hje,hjb,hjo⟩ := outsideMap j hj (by omega)
      rw [← hje]
      rcases hh (keepPos a r j) hjb hjo with hL | hR
      · exact iff_of_false (hL (i+r) (by omega) (by omega)).2 (hL i (by omega) (by omega)).2
      · exact iff_of_true (hR (i+r) (by omega) (by omega)).1 (hR i (by omega) (by omega)).1
  · obtain ⟨hie,hib,hio⟩ := outsideMap i hi (by omega)
    rw [← hie]
    by_cases hjI : a≤j ∧ j<a+r
    · obtain ⟨hjl,hjr⟩ := hjI
      obtain ⟨hje1,hje2⟩ := insideMap j hjl hjr
      rw [hje1,hje2]
      rcases hh (keepPos a r i) hib hio with hL | hR
      · exact iff_of_true (hL (j+r) (by omega) (by omega)).1 (hL j (by omega) (by omega)).1
      · exact iff_of_false (hR (j+r) (by omega) (by omega)).2 (hR j (by omega) (by omega)).2
    · obtain ⟨hje,_,_⟩ := outsideMap j hj (by omega)
      rw [hje]

/-- Fully expanded original statement on distinct integer words: the witness
    is a literal position interval with consecutive value ranks, and deleting
    EITHER copy as an actual word gives the original lower pattern. -/
theorem word_converse_both (p q : Word) (hr : p.n+3≤q.n) (hs : RecSep q.pat)
    (hd : ¬WordConnected p q) :
    let r := q.n-p.n
    ∃ a, a+2*r≤q.n ∧ NoBetween q a (2*r) ∧ SignedDouble q.pat a r ∧
      PatternEq p.pat (eraseWord q a r).pat ∧ PatternEq p.pat (eraseWord q (a+r) r).pat := by
  obtain ⟨a,ha,hh,hdup,he⟩ := word_converse p q hr hs hd
  refine ⟨a,ha,homogeneous_noBetween hh,hdup,?_,?_⟩
  · rw [eraseWord_pat]
    exact patternEq_trans he (patternEq_symm (delete_either ha hh (signedDouble_eq hdup)))
  · simpa only [eraseWord_pat] using he

#print axioms recSep_iff_allSlices
#print axioms exceptional_cut
#print axioms converse
#print axioms word_converse
#print axioms homogeneous_iff_noBetween
#print axioms keepPos_range
#print axioms word_converse_both

end SeparableConverse37
