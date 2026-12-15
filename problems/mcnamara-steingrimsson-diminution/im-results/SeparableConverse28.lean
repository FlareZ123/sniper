import DiminutionAgent3

/-! Independent extension of the relational/word certificate for Q9.1.
Theorem: the converse of Lemma 9.3 for separable permutation intervals.
No external axioms or finite enumerations. -/
namespace Separable28
open Diminution

def Opp (p : Pat) : Pat := ⟨p.n, fun i j => p.lt j i⟩
@[simp] theorem opp_n (p : Pat) : (Opp p).n = p.n := rfl
@[simp] theorem opp_opp (p : Pat) : Opp (Opp p) = p := by cases p; rfl
@[simp] theorem opp_front (p : Pat) (c : Nat) : Opp (front p c) = front (Opp p) c := rfl
@[simp] theorem opp_tail (p : Pat) (c : Nat) : Opp (tail p c) = tail (Opp p) c := rfl

def oppEmb {p q : Pat} (e : Emb p q) : Emb (Opp p) (Opp q) where
  f := e.f
  bound := e.bound
  strict := e.strict
  rel := fun i j hi hj => e.rel j i hj hi

theorem opp_vertex {p q x : Pat} (h : Vertex p q x) : Vertex (Opp p) (Opp q) (Opp x) := by
  obtain ⟨a,b,⟨e⟩,⟨f⟩⟩ := h
  exact ⟨a,b,⟨oppEmb e⟩,⟨oppEmb f⟩⟩

theorem opp_link {p q x y : Pat} (h : Link p q x y) : Link (Opp p) (Opp q) (Opp x) (Opp y) := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge (opp_vertex hx) (opp_vertex hy) (oppEmb e)
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

theorem opp_connected {p q : Pat} (h : Connected p q) : Connected (Opp p) (Opp q) := by
  intro x y hx hy
  have h1 := opp_vertex hx
  have h2 := opp_vertex hy
  simp only [opp_opp] at h1 h2
  simpa only [opp_opp] using opp_link (h _ _ h1 h2)

theorem opp_disconnected {p q : Pat} (h : ¬ Connected p q) : ¬ Connected (Opp p) (Opp q) := by
  intro hc
  apply h
  simpa only [opp_opp] using opp_connected hc

def Indec (p : Pat) : Prop := ∀ c, 0 < c → c < p.n → ¬ Cut p c

def LeftOf {p q : Pat} (e : Emb p q) (c : Nat) : Prop := ∀ i, i < p.n → e.f i < c

def RightOf {p q : Pat} (e : Emb p q) (c : Nat) : Prop := ∀ i, i < p.n → c ≤ e.f i

def leftRestrict {p q : Pat} (e : Emb p q) (c : Nat) (h : LeftOf e c) : Emb p (front q c) where
  f := e.f
  bound := h
  strict := e.strict
  rel := e.rel

def rightRestrict {p q : Pat} (e : Emb p q) (c : Nat) (h : RightOf e c) : Emb p (tail q c) where
  f := fun i => e.f i-c
  bound := fun i hi => by
    change e.f i-c < q.n-c
    have hb := e.bound i hi
    have hc := h i hi
    omega
  strict := fun i j hij hj => by
    have hi := h i (by omega)
    have hlt := e.strict i j hij hj
    omega
  rel := fun i j hi hj => by
    have hi' := h i hi
    have hj' := h j hj
    change p.lt i j ↔ q.lt (c+(e.f i-c)) (c+(e.f j-c))
    rw [show c+(e.f i-c)=e.f i by omega, show c+(e.f j-c)=e.f j by omega]
    exact e.rel i j hi hj

def frontIn (p : Pat) (c : Nat) (hc : c ≤ p.n) : Emb (front p c) p where
  f := id
  bound := fun i hi => by change i < c at hi; exact Nat.lt_of_lt_of_le hi hc
  strict := fun _ _ h _ => h
  rel := fun _ _ _ _ => Iff.rfl

def tailIn (p : Pat) (c : Nat) : Emb (tail p c) p where
  f := fun i => c+i
  bound := fun i hi => by change i < p.n-c at hi; omega
  strict := fun _ _ h _ => by omega
  rel := fun _ _ _ _ => Iff.rfl

theorem confinement {p q : Pat} {c : Nat} (h : Indec p) (cut : Cut q c) (e : Emb p q) :
    LeftOf e c ∨ RightOf e c := by
  obtain ⟨k,hk⟩ := split_exists e c
  have hcut := pullback_cut e cut hk
  by_cases hz : k=0
  · right
    intro i hi
    have hh := hk.2 i hi
    omega
  · have heq : k=p.n := by
      by_cases hlt : k<p.n
      · exact False.elim (h k (by omega) hlt hcut)
      · have := hk.1
        omega
    left
    intro i hi
    apply (hk.2 i hi).2
    omega

theorem left_unused {p q : Pat} {e : Emb p q} {c j : Nat} (h : LeftOf e c)
    (hc : c ≤ j) (hj : j < q.n) : Unused e j :=
  ⟨hj, fun i hi => by have := h i hi; omega⟩

theorem right_unused {p q : Pat} {e : Emb p q} {c j : Nat} (h : RightOf e c)
    (hj : j < c) (hcn : c ≤ q.n) : Unused e j :=
  ⟨by omega, fun i hi => by have := h i hi; omega⟩

theorem exists_left_right {p q : Pat} {c : Nat} (h0 : 0<c) (hcn : c<q.n)
    (h : Indec p) (cut : Cut q c) (hr : p.n+3 ≤ q.n) (hd : ¬ Connected p q) :
    (∃ e : Emb p q, LeftOf e c) ∧ (∃ e : Emb p q, RightOf e c) := by
  classical
  constructor
  · apply Classical.byContradiction
    intro hn
    apply hd (connected_of_occ hr ?_)
    intro e f
    have he : RightOf e c := (confinement h cut e).resolve_left (fun hl => hn ⟨e,hl⟩)
    have hf : RightOf f c := (confinement h cut f).resolve_left (fun hl => hn ⟨f,hl⟩)
    exact shared_unused hr (right_unused he h0 (by omega)) (right_unused hf h0 (by omega))
  · apply Classical.byContradiction
    intro hn
    apply hd (connected_of_occ hr ?_)
    intro e f
    have he : LeftOf e c := (confinement h cut e).resolve_right (fun hl => hn ⟨e,hl⟩)
    have hf : LeftOf f c := (confinement h cut f).resolve_right (fun hl => hn ⟨f,hl⟩)
    exact shared_unused hr (left_unused he (Nat.le_refl c) hcn) (left_unused hf (Nat.le_refl c) hcn)

theorem full_left {p q : Pat} {c : Nat} (_h0 : 0<c) (hcn : c<q.n)
    (h : Indec p) (cut : Cut q c) (hr : p.n+3 ≤ q.n) (hd : ¬ Connected p q)
    (e : Emb p q) (he : LeftOf e c) : ∀ j, j<c → ∃ i, i<p.n ∧ e.f i=j := by
  classical
  intro j hj
  apply Classical.byContradiction
  intro hn
  have hu : Unused e j := ⟨by omega, fun i hi heq => hn ⟨i,hi,heq⟩⟩
  apply hd (connected_of_occ hr ?_)
  have all : ∀ f : Emb p q, OccConnected e f := by
    intro f
    obtain hf | hf := confinement h cut f
    · exact shared_unused hr (left_unused he (Nat.le_refl c) hcn) (left_unused hf (Nat.le_refl c) hcn)
    · exact shared_unused hr hu (right_unused hf hj (by omega))
  intro f g
  exact occ_trans hr (occ_symm (all f)) (all g)

theorem full_right {p q : Pat} {c : Nat} (h0 : 0<c) (hcn : c<q.n)
    (h : Indec p) (cut : Cut q c) (hr : p.n+3 ≤ q.n) (hd : ¬ Connected p q)
    (e : Emb p q) (he : RightOf e c) : ∀ j, c≤j → j<q.n → ∃ i, i<p.n ∧ e.f i=j := by
  classical
  intro j hj hjn
  apply Classical.byContradiction
  intro hn
  have hu : Unused e j := ⟨hjn, fun i hi heq => hn ⟨i,hi,heq⟩⟩
  apply hd (connected_of_occ hr ?_)
  have all : ∀ f : Emb p q, OccConnected e f := by
    intro f
    obtain hf | hf := confinement h cut f
    · exact shared_unused hr hu (left_unused hf hj hjn)
    · exact shared_unused hr (right_unused he h0 (by omega)) (right_unused hf h0 (by omega))
  intro f g
  exact occ_trans hr (occ_symm (all f)) (all g)

/-- The nontrivial indecomposable-bottom step: at every proper direct-sum
cut of a disconnected interval, both sides must be exact copies of p. -/
theorem indec_two_copies {p q : Pat} {c : Nat} (h0 : 0<c) (hcn : c<q.n)
    (h : Indec p) (cut : Cut q c) (hr : p.n+3 ≤ q.n) (hd : ¬ Connected p q) :
    c=p.n ∧ q.n=2*p.n ∧
    (∀ i j, i<p.n → j<p.n → (p.lt i j ↔ q.lt i j)) ∧
    (∀ i j, i<p.n → j<p.n → (p.lt i j ↔ q.lt (c+i) (c+j))) := by
  obtain ⟨⟨e,he⟩,⟨f,hf⟩⟩ := exists_left_right h0 hcn h cut hr hd
  have hcover := e.cover_initial c (full_left h0 hcn h cut hr hd e he)
  have hcl : c ≤ p.n := by
    have hh := (hcover (c-1) (by omega)).1
    omega
  have hpl := (leftRestrict e c he).length_le
  change p.n ≤ c at hpl
  have hc : c=p.n := by omega
  let g := rightRestrict f c hf
  have hgc : ∀ j, j<q.n-c → ∃ i, i<p.n ∧ g.f i=j := by
    intro j hj
    obtain ⟨i,hi,heq⟩ := full_right h0 hcn h cut hr hd f hf (c+j) (by omega) (by omega)
    exact ⟨i,hi,by change f.f i-c=j; omega⟩
  have hg := g.cover_initial (q.n-c) hgc
  have hql : q.n-c ≤ p.n := by
    have hh := (hg (q.n-c-1) (by omega)).1
    omega
  have hpg := g.length_le
  change p.n ≤ q.n-c at hpg
  refine ⟨hc, by omega, ?_, ?_⟩
  · intro i j hi hj
    have hi' := (hcover i (by omega)).2
    have hj' := (hcover j (by omega)).2
    simpa only [hi',hj'] using e.rel i j hi hj
  · intro i j hi hj
    have hi' := (hg i (by omega)).2
    have hj' := (hg j (by omega)).2
    have hh := g.rel i j hi hj
    change p.lt i j ↔ q.lt (c+g.f i) (c+g.f j) at hh
    simpa only [hi',hj'] using hh

/-- A proper root split of either sign. -/
def HasCut (p : Pat) : Prop := ∃ c, 0<c ∧ c<p.n ∧ (Cut p c ∨ Cut (Opp p) c)

/-- Literal recursive sum/skew construction of a separable permutation.
Only the finite comparison table matters. -/
inductive Generated : Pat → Prop where
  | one (p : Pat) : p.n=1 → Generated p
  | split (p : Pat) (c : Nat) : 0<c → c<p.n → (Cut p c ∨ Cut (Opp p) c) →
      Generated (front p c) → Generated (tail p c) → Generated p

/-- Every non-singleton pattern of a separable word has a root cut. -/
def Sep (q : Pat) : Prop := ∀ p, Emb p q → 1<p.n → HasCut p

theorem generated_sep {q : Pat} (h : Generated q) : Sep q := by
  induction h with
  | one q hq =>
    intro p e hp
    have := e.length_le
    omega
  | split q c hc hcn hcut hl hr ihl ihr =>
    intro p e hp
    obtain ⟨k,hk⟩ := split_exists e c
    by_cases h0 : k=0
    · apply ihr p (rightRestrict e c ?_) hp
      intro i hi
      have := hk.2 i hi
      omega
    · by_cases hfull : k=p.n
      · apply ihl p (leftRestrict e c ?_) hp
        intro i hi
        exact (hk.2 i hi).2 (by omega)
      · refine ⟨k,by omega,?_,?_⟩
        · have := hk.1
          omega
        · obtain hd | hd := hcut
          · exact Or.inl (pullback_cut e hd hk)
          · exact Or.inr (pullback_cut (oppEmb e) hd hk)

theorem sep_sub {p q : Pat} (h : Sep q) (e : Emb p q) : Sep p :=
  fun x f hx => h x (f.comp e) hx

theorem sep_opp {q : Pat} (h : Sep q) : Sep (Opp q) := by
  intro p e hp
  have e' := oppEmb e
  rw [opp_opp] at e'
  obtain ⟨c,hc,hcn,hd | hd⟩ := h (Opp p) e' hp
  · exact ⟨c,hc,hcn,Or.inr hd⟩
  · rw [opp_opp] at hd
    exact ⟨c,hc,hcn,Or.inl hd⟩

/-- Conversely the hereditary root-cut description produces a recursive
sum/skew construction for nonempty patterns. -/
theorem sep_generated {p : Pat} (hp : 0<p.n) (hs : Sep p) : Generated p := by
  generalize he : p.n = n
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    by_cases h1 : p.n=1
    · exact Generated.one p h1
    · obtain ⟨c,hc,hcn,hcut⟩ := hs p (Emb.refl p) (by omega)
      apply Generated.split p c hc hcn hcut
      · exact ih c (by omega) (p := front p c) (by simpa) (sep_sub hs (frontIn p c (by omega))) rfl
      · exact ih (p.n-c) (by omega) (p := tail p c) (by simp; omega) (sep_sub hs (tailIn p c)) rfl

/-- Identity of standardized patterns, regardless of out-of-range values. -/
def Same (p q : Pat) : Prop := p.n=q.n ∧ ∀ i j, i<p.n → j<p.n → (p.lt i j ↔ q.lt i j)

def Segment (q : Pat) (a l : Nat) : Pat := ⟨l, fun i j => q.lt (a+i) (a+j)⟩

@[simp] theorem segment_tail (q : Pat) (c a l : Nat) :
    Segment (tail q c) a l = Segment q (c+a) l := by simp [Segment, tail, Nat.add_assoc]

@[simp] theorem segment_front (q : Pat) (c a l : Nat) :
    Segment (front q c) a l = Segment q a l := rfl

/-- The selected contiguous positions have consecutive standardized values:
no outside value separates any two inside values. -/
def ValueBlock (q : Pat) (a l : Nat) : Prop :=
  ∀ i j k, i<q.n → (i<a ∨ a+l≤i) → a≤j → j<a+l → a≤k → k<a+l →
    (q.lt i j ↔ q.lt i k) ∧ (q.lt j i ↔ q.lt k i)

def skipMany (a k i : Nat) : Nat := if i<a then i else i+k

def eraseMany (q : Pat) (a k : Nat) : Pat :=
  ⟨q.n-k, fun i j => q.lt (skipMany a k i) (skipMany a k j)⟩

/-- A direct-sum duplicated block, with literal positions, value contiguity,
matching copies, sign-indecomposability, and deletion to p. -/
def DupSum (p q : Pat) : Prop := ∃ a k, 3≤k ∧ a+2*k≤q.n ∧
  ValueBlock q a (2*k) ∧ Indec (Segment q a k) ∧
  Same (Segment q a k) (Segment q (a+k) k) ∧
  Cut (Segment q a (2*k)) k ∧ Same p (eraseMany q (a+k) k)

/-- Either a direct-sum duplicate or a skew-sum duplicate. Opp reverses
values (not positions), so the second alternative has exactly skew sign. -/
def Dup (p q : Pat) : Prop := DupSum p q ∨ DupSum (Opp p) (Opp q)

@[simp] theorem dup_opp (p q : Pat) : Dup (Opp p) (Opp q) ↔ Dup p q := by
  simp only [Dup, opp_opp, or_comm]

/-- A disconnected interval with indecomposable bottom and a proper
sum-cut top is exactly a doubled bottom. -/
theorem base_dup {p q : Pat} {c : Nat} (hc : 0<c) (hcn : c<q.n)
    (hi : Indec p) (hcut : Cut q c) (hr : p.n+3≤q.n) (hd : ¬ Connected p q) : DupSum p q := by
  obtain ⟨he,hn,hl,hh⟩ := indec_two_copies hc hcn hi hcut hr hd
  subst c
  refine ⟨0,p.n,by omega,by omega,?_,?_,?_,?_,?_⟩
  · intro i j k hi' hout
    omega
  · intro c hc hcn hcut'
    apply hi c hc hcn
    intro i j h1 h2 h3
    have h := hcut' i j h1 h2 h3
    change q.lt (0+i) (0+j) ∧ ¬ q.lt (0+j) (0+i) at h
    simp only [Nat.zero_add] at h
    exact ⟨(hl i j (by omega) h3).2 h.1,fun hz => h.2 ((hl j i h3 (by omega)).1 hz)⟩
  · refine ⟨rfl,?_⟩
    intro i j h1 h2
    change q.lt (0+i) (0+j) ↔ q.lt (0+p.n+i) (0+p.n+j)
    simp only [Nat.zero_add]
    exact (hl i j h1 h2).symm.trans (hh i j h1 h2)
  · intro i j h1 h2 h3
    change j<2*p.n at h3
    change q.lt (0+i) (0+j) ∧ ¬ q.lt (0+j) (0+i)
    simp only [Nat.zero_add]
    exact hcut i j h1 h2 (by omega)
  · refine ⟨by simp [eraseMany]; omega,?_⟩
    intro i j h1 h2
    simpa [eraseMany,skipMany,h1,h2] using hl i j h1 h2

/-- The cross-comparisons of two cuts have the same sign. -/
def SameSign (p q : Pat) (c d : Nat) : Prop :=
  (Cut p c ∧ Cut q d) ∨ (Cut (Opp p) c ∧ Cut (Opp q) d)

theorem sameSign_opp {p q : Pat} {c d : Nat} (h : SameSign p q c d) :
    SameSign (Opp p) (Opp q) c d := by
  rcases h with h | h
  · exact Or.inr (by simpa only [opp_opp] using h)
  · exact Or.inl h

theorem sameSign_top {p q : Pat} {c d : Nat} (h : SameSign p q c d) : SameSign q q d d := by
  rcases h with ⟨_,h⟩ | ⟨_,h⟩
  · exact Or.inl ⟨h,h⟩
  · exact Or.inr ⟨h,h⟩

theorem cross_match {p q : Pat} {c d i j x y : Nat} (h : SameSign p q c d)
    (hi : i<c) (hj : c≤j) (hjn : j<p.n) (hx : x<d) (hy : d≤y) (hyn : y<q.n) :
    (p.lt i j ↔ q.lt x y) ∧ (p.lt j i ↔ q.lt y x) := by
  rcases h with ⟨hp,hq⟩ | ⟨hp,hq⟩
  · have a := hp i j hi hj hjn
    have b := hq x y hx hy hyn
    exact ⟨iff_of_true a.1 b.1,iff_of_false a.2 b.2⟩
  · have a := hp i j hi hj hjn
    have b := hq x y hx hy hyn
    exact ⟨iff_of_false a.2 b.2,iff_of_true a.1 b.1⟩

theorem match_opp {p q : Pat} {a b : Nat} (h : Match p q a b) : Match (Opp p) (Opp q) a b :=
  ⟨h.1,fun i j hi hj => h.2 j i hj hi⟩

theorem lastMatch_opp {p q : Pat} {a b : Nat} (h : LastMatch p q a b) : LastMatch (Opp p) (Opp q) a b :=
  ⟨h.1,fun i j hi hj => h.2 j i hj hi⟩

theorem block_tail_lift {q : Pat} {c a l : Nat} (hs : SameSign q q c c)
    (hb : a+l≤q.n-c) (h : ValueBlock (tail q c) a l) : ValueBlock q (c+a) l := by
  intro i j k hi hout hj hju hk hku
  by_cases hip : i<c
  · exact cross_match hs hip (by omega) (by omega) hip (by omega) (by omega)
  · have h' := h (i-c) (j-c) (k-c) (by simp; omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    change (q.lt (c+(i-c)) (c+(j-c)) ↔ q.lt (c+(i-c)) (c+(k-c))) ∧
      (q.lt (c+(j-c)) (c+(i-c)) ↔ q.lt (c+(k-c)) (c+(i-c))) at h'
    simpa only [show c+(i-c)=i by omega,show c+(j-c)=j by omega,show c+(k-c)=k by omega] using h'

theorem block_front_lift {q : Pat} {c a l : Nat} (hs : SameSign q q c c)
    (hb : a+l≤c) (h : ValueBlock (front q c) a l) : ValueBlock q a l := by
  intro i j k hi hout hj hju hk hku
  by_cases hip : i<c
  · exact h i j k hip hout hj hju hk hku
  · have hh := cross_match hs (i:=j) (j:=i) (x:=k) (y:=i) (by omega) (by omega) hi (by omega) (by omega) hi
    exact ⟨hh.2,hh.1⟩

@[simp] theorem skipMany_shift (c a k i : Nat) : skipMany (c+a) k (c+i)=c+skipMany a k i := by
  unfold skipMany
  split <;> split <;> omega

theorem skipMany_ge (a k i : Nat) : i≤skipMany a k i := by unfold skipMany; split <;> omega

theorem skipMany_bound {a k i n : Nat} (hi : i<n-k) : skipMany a k i<n := by
  unfold skipMany
  split <;> omega

theorem skipMany_before {a k i : Nat} (h : i<a) : skipMany a k i=i := by simp [skipMany,h]

theorem skipMany_after {a k i : Nat} (h : a≤i) : skipMany a k i=i+k := by simp [skipMany,show ¬ i<a by omega]

/-- Restoring an equal prefix with the same cut sign preserves deletion
of a block in the remaining suffix. -/
theorem same_delete_tail {p q : Pat} {c b k : Nat} (hp : c≤p.n) (hq : c≤q.n)
    (hm : Match p q c c) (hs : SameSign p q c c) (hb : b+k≤q.n-c)
    (hdel : Same (tail p c) (eraseMany (tail q c) b k)) :
    Same p (eraseMany q (c+b) k) := by
  have hn := hdel.1
  change p.n-c=q.n-c-k at hn
  have he : p.n=q.n-k := by omega
  refine ⟨he,?_⟩
  intro i j hi hj
  change p.lt i j ↔ q.lt (skipMany (c+b) k i) (skipMany (c+b) k j)
  by_cases hip : i<c
  · rw [skipMany_before (by omega : i<c+b)]
    by_cases hjp : j<c
    · rw [skipMany_before (by omega : j<c+b)]
      exact hm.2 i j hip hjp
    · have h := cross_match hs hip (by omega : c≤j) hj hip
        (Nat.le_trans (by omega : c≤j) (skipMany_ge (c+b) k j)) (skipMany_bound (by omega : j<q.n-k))
      exact h.1
  · by_cases hjp : j<c
    · rw [skipMany_before (by omega : j<c+b)]
      have h := cross_match hs hjp (by omega : c≤i) hi hjp
        (Nat.le_trans (by omega : c≤i) (skipMany_ge (c+b) k i)) (skipMany_bound (by omega : i<q.n-k))
      exact h.2
    · have h := hdel.2 (i-c) (j-c) (by simp; omega) (by simp; omega)
      change p.lt (c+(i-c)) (c+(j-c)) ↔ q.lt (c+skipMany b k (i-c)) (c+skipMany b k (j-c)) at h
      rw [← skipMany_shift,← skipMany_shift] at h
      simpa only [show c+(i-c)=i by omega,show c+(j-c)=j by omega] using h

/-- The analogous restoration of a common suffix, in forward coordinates. -/
theorem same_delete_front {p q : Pat} {z b k : Nat} (hp : z≤p.n) (hq : z≤q.n)
    (hm : LastMatch p q z z) (hs : SameSign p q (p.n-z) (q.n-z)) (hb : b+k≤q.n-z)
    (hdel : Same (front p (p.n-z)) (eraseMany (front q (q.n-z)) b k)) :
    Same p (eraseMany q b k) := by
  have hn := hdel.1
  change p.n-z=q.n-z-k at hn
  have he : p.n=q.n-k := by omega
  refine ⟨he,?_⟩
  intro i j hi hj
  change p.lt i j ↔ q.lt (skipMany b k i) (skipMany b k j)
  by_cases hip : i<p.n-z
  · by_cases hjp : j<p.n-z
    · exact hdel.2 i j hip hjp
    · rw [skipMany_after (by omega : b≤j)]
      have h := cross_match hs hip (by omega : p.n-z≤j) hj
        (skipMany_bound (a:=b) (by omega : i<q.n-z-k)) (by omega : q.n-z≤j+k) (by omega : j+k<q.n)
      exact h.1
  · rw [skipMany_after (by omega : b≤i)]
    by_cases hjp : j<p.n-z
    · have h := cross_match hs hjp (by omega : p.n-z≤i) hi
        (skipMany_bound (a:=b) (by omega : j<q.n-z-k)) (by omega : q.n-z≤i+k) (by omega : i+k<q.n)
      exact h.2
    · rw [skipMany_after (by omega : b≤j)]
      have h := hm.2 (i-(p.n-z)) (j-(p.n-z)) (by omega) (by omega)
      simpa only [show p.n-z+(i-(p.n-z))=i by omega,show p.n-z+(j-(p.n-z))=j by omega,
        show q.n-z+(i-(p.n-z))=i+k by omega,show q.n-z+(j-(p.n-z))=j+k by omega] using h

/-- Extend a duplicate in a suffix across a common matched prefix. -/
theorem dupSum_tail_lift {p q : Pat} {c : Nat} (hp : c≤p.n) (hq : c≤q.n)
    (hm : Match p q c c) (hs : SameSign p q c c) (h : DupSum (tail p c) (tail q c)) : DupSum p q := by
  obtain ⟨a,k,hk,hb,hblock,hi,heq,hcut,hdel⟩ := h
  change a+2*k≤q.n-c at hb
  refine ⟨c+a,k,hk,by omega,block_tail_lift (sameSign_top hs) hb hblock,?_,?_,?_,?_⟩
  · simpa only [segment_tail] using hi
  · simpa only [segment_tail,Nat.add_assoc] using heq
  · simpa only [segment_tail] using hcut
  · have hh := same_delete_tail hp hq hm hs (by omega : a+k+k≤q.n-c) hdel
    simpa only [Nat.add_assoc] using hh

/-- Extend a duplicate in a prefix across a common matched suffix. -/
theorem dupSum_front_lift {p q : Pat} {z : Nat} (hp : z≤p.n) (hq : z≤q.n)
    (hm : LastMatch p q z z) (hs : SameSign p q (p.n-z) (q.n-z))
    (h : DupSum (front p (p.n-z)) (front q (q.n-z))) : DupSum p q := by
  obtain ⟨a,k,hk,hb,hblock,hi,heq,hcut,hdel⟩ := h
  change a+2*k≤q.n-z at hb
  refine ⟨a,k,hk,by omega,block_front_lift (sameSign_top hs) hb hblock,hi,heq,hcut,?_⟩
  exact same_delete_front hp hq hm hs (by omega : a+k+k≤q.n-z) hdel

theorem dup_tail_lift {p q : Pat} {c : Nat} (hp : c≤p.n) (hq : c≤q.n)
    (hm : Match p q c c) (hs : SameSign p q c c) (h : Dup (tail p c) (tail q c)) : Dup p q := by
  rcases h with h | h
  · exact Or.inl (dupSum_tail_lift hp hq hm hs h)
  · exact Or.inr (dupSum_tail_lift hp hq (match_opp hm) (sameSign_opp hs) h)

theorem dup_front_lift {p q : Pat} {z : Nat} (hp : z≤p.n) (hq : z≤q.n)
    (hm : LastMatch p q z z) (hs : SameSign p q (p.n-z) (q.n-z))
    (h : Dup (front p (p.n-z)) (front q (q.n-z))) : Dup p q := by
  rcases h with h | h
  · exact Or.inl (dupSum_front_lift hp hq hm hs h)
  · exact Or.inr (dupSum_front_lift hp hq (lastMatch_opp hm) (sameSign_opp hs) h)

theorem exists_first {p : Pat} (h : ∃ c,0<c ∧ c<p.n ∧ Cut p c) : ∃ a, First p a := by
  classical
  obtain ⟨c,hc,hcn,hcut⟩ := h
  induction c using Nat.strongRecOn with
  | ind c ih =>
    by_cases hmin : ∀ k,0<k → k<c → ¬ Cut p k
    · exact ⟨c,hc,hcn,hcut,hmin⟩
    · have hsmall : ∃ k,0<k ∧ k<c ∧ Cut p k := by
        apply Classical.byContradiction
        intro hn
        apply hmin
        intro k hk hkc hcut'
        exact hn ⟨k,hk,hkc,hcut'⟩
      obtain ⟨k,hk,hkc,hcut'⟩ := hsmall
      exact ih k hkc hk (by omega) hcut'

theorem last_of_first_rev {p : Pat} {z : Nat} (h : First (rev p) z) : Last p z := by
  have hz0 := h.1
  have hz1 : z<p.n := h.2.1
  have hc := rev_cut h.2.2.1 (by simpa using Nat.le_of_lt hz1)
  simp only [rev_rev,rev_n] at hc
  refine ⟨hz0,hz1,hc,?_⟩
  intro k hk hkn hcut
  have h' := rev_cut hcut (Nat.le_of_lt hkn)
  exact h.2.2.2 (p.n-k) (by omega) (by omega) h'

theorem exists_last {p : Pat} (h : ∃ c,0<c ∧ c<p.n ∧ Cut p c) : ∃ z, Last p z := by
  obtain ⟨c,hc,hcn,hcut⟩ := h
  obtain ⟨z,hz⟩ := exists_first (p := rev p)
    ⟨p.n-c,by omega,by simp; omega,rev_cut hcut (by omega)⟩
  exact ⟨z,last_of_first_rev hz⟩

/-- The direct-sum step of the induction. Every reduced upper has strictly
smaller length; the supplied induction hypothesis is used only there. -/
theorem sum_step {p q : Pat} (hs : Sep q) (hr : p.n+3≤q.n) (hd : ¬ Connected p q)
    (hq : ∃ c,0<c ∧ c<q.n ∧ Cut q c)
    (ih : ∀ p' q',q'.n<q.n → Sep q' → p'.n+3≤q'.n → ¬ Connected p' q' → Dup p' q') : Dup p q := by
  classical
  by_cases hi : Indec p
  · obtain ⟨c,hc,hcn,hcut⟩ := hq
    exact Or.inl (base_dup hc hcn hi hcut hr hd)
  · have hp : ∃ c,0<c ∧ c<p.n ∧ Cut p c := by
      apply Classical.byContradiction
      intro hn
      apply hi
      intro c hc hcn hcut
      exact hn ⟨c,hc,hcn,hcut⟩
    obtain ⟨a,ha⟩ := exists_first hp
    obtain ⟨b,hb⟩ := exists_first hq
    obtain ⟨z,hz⟩ := exists_last hp
    obtain ⟨w,hw⟩ := exists_last hq
    obtain h | h := diminution_forward ha hb hz hw hr hd
    · have he := h.1.1
      subst b
      have ha0 := ha.1
      have hap := ha.2.1
      have haq := hb.2.1
      have hdup := ih (tail p a) (tail q a) (by simp; omega)
        (sep_sub hs (tailIn q a)) (by simp; omega) h.2
      exact dup_tail_lift (by omega) (by omega) h.1 (Or.inl ⟨ha.2.2.1,hb.2.2.1⟩) hdup
    · have he := h.1.1
      subst w
      have hz0 := hz.1
      have hzp := hz.2.1
      have hzq := hw.2.1
      have hdup := ih (front p (p.n-z)) (front q (q.n-z)) (by simp; omega)
        (sep_sub hs (frontIn q (q.n-z) (by omega))) (by simp; omega) h.2
      exact dup_front_lift (by omega) (by omega) h.1 (Or.inl ⟨hz.2.2.1,hw.2.2.1⟩) hdup

/-- Full converse of McNamara--Steingrimsson Lemma 9.3. The arbitrary finite
comparison-table model includes all standardized permutation words. A
nontrivial disconnected interval below a separable upper must have a literal
position-and-value duplicated indecomposable block of size at least 3. -/
theorem sep_converse {p q : Pat} (hs : Sep q) (hr : p.n+3≤q.n) (hd : ¬ Connected p q) : Dup p q := by
  generalize he : q.n = n
  induction n using Nat.strongRecOn generalizing p q with
  | ind n ih =>
    obtain ⟨c,hc,hcn,hcut | hcut⟩ := hs q (Emb.refl q) (by omega)
    · apply sum_step hs hr hd ⟨c,hc,hcn,hcut⟩
      intro p' q' hlen hs' hr' hd'
      exact ih q'.n (by omega) hs' hr' hd' rfl
    · apply (dup_opp p q).1
      apply sum_step (p := Opp p) (q := Opp q) (sep_opp hs) hr (opp_disconnected hd) ⟨c,hc,hcn,hcut⟩
      intro p' q' hlen hs' hr' hd'
      have hlen' : q'.n<q.n := hlen
      exact ih q'.n (by omega) hs' hr' hd' rfl

/-- The original theorem for distinct finite words (permutation patterns).
Generated is exactly recursive sums/skew sums from singletons. -/
theorem word_lemma93_converse {p q : Word} (hq : Generated q.pat)
    (hr : p.n+3≤q.n) (hd : ¬ WordConnected p q) : Dup p.pat q.pat :=
  sep_converse (generated_sep hq) hr (fun hc => hd ((word_connected_iff p q).2 hc))

/-- The formal block predicate really means there is no outside letter
strictly between two letters of the block. The comparison-table definition
is invariant under standardization. -/
theorem valueBlock_iff_no_between (w : Word) (a l : Nat) (hb : a+l≤w.n) :
    ValueBlock w.pat a l ↔
    ∀ i j k, i<w.n → (i<a ∨ a+l≤i) → a≤j → j<a+l → a≤k → k<a+l →
      ¬ (w.value j<w.value i ∧ w.value i<w.value k) := by
  constructor
  · intro h i j k hi hout hj hjn hk hkn hbetween
    have he := h i j k hi hout hj hjn hk hkn
    change (w.value i<w.value j ↔ w.value i<w.value k) ∧
      (w.value j<w.value i ↔ w.value k<w.value i) at he
    have hh := he.1.2 hbetween.2
    omega
  · intro h i j k hi hout hj hjn hk hkn
    have hji : w.value j ≠ w.value i := by
      intro he
      have heq := w.distinct j i (by omega) hi he
      omega
    have hki : w.value k ≠ w.value i := by
      intro he
      have heq := w.distinct k i (by omega) hi he
      omega
    have h1 := h i j k hi hout hj hjn hk hkn
    have h2 := h i k j hi hout hk hkn hj hjn
    change (w.value i<w.value j ↔ w.value i<w.value k) ∧
      (w.value j<w.value i ↔ w.value k<w.value i)
    constructor <;> constructor <;> intro hh <;> omega

/-- For a standardized word with every integer rank represented, the block
contains every rank lying between two of its letters. This is the literal
'contiguous letters' condition from the source lemma. -/
theorem standardized_block_convex (w : Word) {a l : Nat} (hb : a+l≤w.n)
    (hval : ∀ i,i<w.n → 0≤w.value i ∧ w.value i<(w.n:Int))
    (hsurj : ∀ v:Int,0≤v → v<(w.n:Int) → ∃ i,i<w.n ∧ w.value i=v)
    (hblock : ValueBlock w.pat a l) :
    ∀ j k v, a≤j → j<a+l → a≤k → k<a+l → w.value j<v → v<w.value k →
      ∃ i,a≤i ∧ i<a+l ∧ w.value i=v := by
  intro j k v hj hjn hk hkn hvj hvk
  have hjv := hval j (by omega)
  have hkv := hval k (by omega)
  obtain ⟨i,hi,he⟩ := hsurj v (by omega) (by omega)
  have hout : ¬(i<a ∨ a+l≤i) := by
    intro ho
    exact (valueBlock_iff_no_between w a l hb).1 hblock i j k hi ho hj hjn hk hkn (by omega)
  exact ⟨i,by omega,by omega,he⟩

/-- Reversing all values preserves the position-and-value block condition. -/
theorem valueBlock_opp (q : Pat) (a l : Nat) :
    ValueBlock (Opp q) a l ↔ ValueBlock q a l := by
  constructor <;> intro h i j k hi ho hj hjn hk hkn
  · have hh := h i j k hi ho hj hjn hk hkn
    exact ⟨hh.2,hh.1⟩
  · have hh := h i j k hi ho hj hjn hk hkn
    exact ⟨hh.2,hh.1⟩

/-- The witness has exactly the rank of the original interval. For literal
standardized permutation words its contiguous 2k positions also contain all
integer values between any pair of their entries, with either sum or skew sign. -/
theorem word_lemma93_literal {p q : Word} (hq : Generated q.pat)
    (hr : p.n+3≤q.n) (hd : ¬ WordConnected p q)
    (hval : ∀ i,i<q.n → 0≤q.value i ∧ q.value i<(q.n:Int))
    (hsurj : ∀ v:Int,0≤v → v<(q.n:Int) → ∃ i,i<q.n ∧ q.value i=v) :
    ∃ a k, 3≤k ∧ k=q.n-p.n ∧ a+2*k≤q.n ∧
      (∀ j l v, a≤j → j<a+2*k → a≤l → l<a+2*k → q.value j<v → v<q.value l →
        ∃ i,a≤i ∧ i<a+2*k ∧ q.value i=v) ∧
      ((Indec (Segment q.pat a k) ∧ Same (Segment q.pat a k) (Segment q.pat (a+k) k) ∧
        Cut (Segment q.pat a (2*k)) k ∧ Same p.pat (eraseMany q.pat (a+k) k)) ∨
       (Indec (Segment (Opp q.pat) a k) ∧ Same (Segment (Opp q.pat) a k) (Segment (Opp q.pat) (a+k) k) ∧
        Cut (Segment (Opp q.pat) a (2*k)) k ∧ Same (Opp p.pat) (eraseMany (Opp q.pat) (a+k) k))) := by
  obtain h | h := word_lemma93_converse hq hr hd
  · obtain ⟨a,k,hk,hb,hv,hi,he,hc,hd'⟩ := h
    have hl := hd'.1
    change p.n=q.n-k at hl
    change a+2*k≤q.n at hb
    exact ⟨a,k,hk,by omega,hb,standardized_block_convex q hb hval hsurj hv,Or.inl ⟨hi,he,hc,hd'⟩⟩
  · obtain ⟨a,k,hk,hb,hv,hi,he,hc,hd'⟩ := h
    have hl := hd'.1
    change p.n=q.n-k at hl
    change a+2*k≤q.n at hb
    exact ⟨a,k,hk,by omega,hb,standardized_block_convex q hb hval hsurj ((valueBlock_opp q.pat a (2*k)).1 hv),Or.inr ⟨hi,he,hc,hd'⟩⟩

end Separable28

#print axioms Separable28.indec_two_copies
#print axioms Separable28.generated_sep
#print axioms Separable28.sep_generated
#print axioms Separable28.sep_converse
#print axioms Separable28.word_lemma93_converse
#print axioms Separable28.standardized_block_convex

#print axioms Separable28.word_lemma93_literal
