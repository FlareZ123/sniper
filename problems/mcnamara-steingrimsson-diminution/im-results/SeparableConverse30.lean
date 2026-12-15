import DiminutionAgent3

namespace Diminution.Agent30

/-- No nontrivial direct-sum cut. -/
def Indec (p : Pat) : Prop := ∀ k, 0 < k → k < p.n → ¬ Cut p k

def LeftOf {p q : Pat} (e : Emb p q) (c : Nat) : Prop :=
  ∀ i, i < p.n → e.f i < c

def RightOf {p q : Pat} (e : Emb p q) (c : Nat) : Prop :=
  ∀ i, i < p.n → c ≤ e.f i

theorem indec_side {p q : Pat} (ip : Indec p) {c : Nat} (hc : Cut q c)
    (e : Emb p q) : LeftOf e c ∨ RightOf e c := by
  obtain ⟨k, hk⟩ := split_exists e c
  by_cases h0 : k = 0
  · right
    intro i hi
    have h := hk.2 i hi
    omega
  · have hn : k = p.n := by
      apply Classical.byContradiction
      intro hne
      exact ip k (by omega) (by have := hk.1; omega) (pullback_cut e hc hk)
    left
    intro i hi
    exact (hk.2 i hi).2 (by omega)

theorem left_unused {p q : Pat} {e : Emb p q} {c j : Nat}
    (h : LeftOf e c) (hj : c ≤ j) (hjn : j < q.n) : Unused e j :=
  ⟨hjn, fun i hi => by have := h i hi; omega⟩

theorem right_unused {p q : Pat} {e : Emb p q} {c j : Nat}
    (h : RightOf e c) (hj : j < c) (hjn : j < q.n) : Unused e j :=
  ⟨hjn, fun i hi => by have := h i hi; omega⟩

theorem connected_of_hub {p q : Pat} (hr : p.n+3 ≤ q.n) (e : Emb p q)
    (h : ∀ f : Emb p q, OccConnected e f) : Connected p q := by
  apply connected_of_occ hr
  intro f g
  exact occ_trans hr (occ_symm (h f)) (h g)

theorem left_covers {p q : Pat} (hr : p.n+3 ≤ q.n) (ip : Indec p)
    {c : Nat} (hc : Cut q c) (_hc0 : 0 < c) (hcn : c < q.n)
    (hd : ¬ Connected p q) (e : Emb p q) (he : LeftOf e c) :
    ∀ j, j < c → ∃ i, i < p.n ∧ e.f i = j := by
  classical
  intro j hj
  apply Classical.byContradiction
  intro hn
  have hu : Unused e j := ⟨by omega, fun i hi h => hn ⟨i, hi, h⟩⟩
  apply hd (connected_of_hub hr e ?_)
  intro f
  obtain hl | hf := indec_side ip hc f
  · exact shared_unused hr (left_unused he (j := c) (by omega) hcn) (left_unused hl (by omega) hcn)
  · exact shared_unused hr hu (right_unused hf hj (by omega))

theorem right_covers {p q : Pat} (hr : p.n+3 ≤ q.n) (ip : Indec p)
    {c : Nat} (hc : Cut q c) (hc0 : 0 < c) (hcn : c < q.n)
    (hd : ¬ Connected p q) (e : Emb p q) (he : RightOf e c) :
    ∀ j, c ≤ j → j < q.n → ∃ i, i < p.n ∧ e.f i = j := by
  classical
  intro j hj hjn
  apply Classical.byContradiction
  intro hn
  have hu : Unused e j := ⟨hjn, fun i hi h => hn ⟨i, hi, h⟩⟩
  apply hd (connected_of_hub hr e ?_)
  intro f
  obtain hl | hf := indec_side ip hc f
  · exact shared_unused hr hu (left_unused hl hj hjn)
  · exact shared_unused hr (right_unused he (j := 0) hc0 (by omega)) (right_unused hf hc0 (by omega))

def shiftedEmb {p q : Pat} {c : Nat} (e : Emb p q) (he : RightOf e c) : Emb p (tail q c) where
  f := fun i => e.f i - c
  bound := fun i hi => by
    change e.f i - c < q.n - c
    have := e.bound i hi
    have := he i hi
    omega
  strict := fun i j hij hj => by
    have h1 := he i (by omega)
    have h2 := e.strict i j hij hj
    omega
  rel := fun i j hi hj => by
    change p.lt i j ↔ q.lt (c+(e.f i-c)) (c+(e.f j-c))
    have h1 : c+(e.f i-c) = e.f i := by have := he i hi; omega
    have h2 : c+(e.f j-c) = e.f j := by have := he j hj; omega
    rw [h1,h2]
    exact e.rel i j hi hj

/-- Strong base lemma: *any* proper direct-sum cut of a disconnected interval
with sum-indecomposable nonempty bottom splits the top into exactly two copies.
No total-order assumption on Pat is needed. -/
theorem indec_duplicate {p q : Pat} (hp : 0 < p.n) (hr : p.n+3 ≤ q.n)
    (ip : Indec p) {c : Nat} (hc : Cut q c) (hc0 : 0 < c) (hcn : c < q.n)
    (hd : ¬ Connected p q) :
    c = p.n ∧ q.n = 2*p.n ∧ Match p q p.n p.n ∧
    Match p (tail q c) p.n p.n := by
  classical
  have exL : ∃ e : Emb p q, LeftOf e c := by
    apply Classical.byContradiction
    intro hn
    apply hd (connected_of_occ hr ?_)
    intro e f
    have he : RightOf e c := (indec_side ip hc e).resolve_left (fun h => hn ⟨e,h⟩)
    have hf : RightOf f c := (indec_side ip hc f).resolve_left (fun h => hn ⟨f,h⟩)
    exact shared_unused hr (right_unused he (j := 0) hc0 (by omega)) (right_unused hf hc0 (by omega))
  have exR : ∃ e : Emb p q, RightOf e c := by
    apply Classical.byContradiction
    intro hn
    apply hd (connected_of_occ hr ?_)
    intro e f
    have he : LeftOf e c := (indec_side ip hc e).resolve_right (fun h => hn ⟨e,h⟩)
    have hf : LeftOf f c := (indec_side ip hc f).resolve_right (fun h => hn ⟨f,h⟩)
    exact shared_unused hr (left_unused he (j := c) (by omega) hcn) (left_unused hf (by omega) hcn)
  obtain ⟨e,he⟩ := exL
  obtain ⟨f,hf⟩ := exR
  have ce := e.cover_initial c (left_covers hr ip hc hc0 hcn hd e he)
  have hcp : c ≤ p.n := by have := (ce (c-1) (by omega)).1; omega
  have hpc : p.n ≤ c := by
    have h1 := e.index_le (p.n-1) (by omega)
    have h2 := he (p.n-1) (by omega)
    omega
  have h1 : c = p.n := by omega
  let g := shiftedEmb f hf
  have hg : ∀ j, j < (tail q c).n → ∃ i, i < p.n ∧ g.f i = j := by
    intro j hj
    change j < q.n-c at hj
    obtain ⟨i,hi,hei⟩ := right_covers hr ip hc hc0 hcn hd f hf (c+j) (by omega) (by omega)
    refine ⟨i,hi,?_⟩
    change f.f i-c = j
    omega
  have cg := g.cover_initial (tail q c).n hg
  have h2 := g.length_le
  have h3 : q.n-c ≤ p.n := by
    have h := (cg (q.n-c-1) (by simp; omega)).1
    omega
  have h4 : p.n = q.n-c := by simp at h2; omega
  refine ⟨h1, by omega, ⟨rfl, ?_⟩, ⟨rfl, ?_⟩⟩
  · intro i j hi hj
    have hEi := (ce i (by omega)).2
    have hEj := (ce j (by omega)).2
    simpa only [hEi,hEj] using e.rel i j hi hj
  · intro i j hi hj
    have hGi := (cg i (by simp; omega)).2
    have hGj := (cg j (by simp; omega)).2
    simpa only [hGi,hGj] using g.rel i j hi hj


/-- Value complementation in relational coordinates. -/
def flip (p : Pat) : Pat := ⟨p.n, fun i j => p.lt j i⟩
@[simp] theorem flip_n (p : Pat) : (flip p).n = p.n := rfl
@[simp] theorem flip_flip (p : Pat) : flip (flip p) = p := by cases p; rfl

def flipEmb {p q : Pat} (e : Emb p q) : Emb (flip p) (flip q) where
  f := e.f
  bound := e.bound
  strict := e.strict
  rel := fun i j hi hj => e.rel j i hj hi

theorem flipVertex {p q x : Pat} (h : Vertex p q x) : Vertex (flip p) (flip q) (flip x) := by
  obtain ⟨h1,h2,⟨e⟩,⟨f⟩⟩ := h
  exact ⟨h1,h2,⟨flipEmb e⟩,⟨flipEmb f⟩⟩

theorem flipLink {p q x y : Pat} (h : Link p q x y) : Link (flip p) (flip q) (flip x) (flip y) := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge (flipVertex hx) (flipVertex hy) (flipEmb e)
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

theorem connected_flip {p q : Pat} (h : Connected p q) : Connected (flip p) (flip q) := by
  intro x y hx hy
  have hx' : Vertex p q (flip x) := by simpa only [flip_flip] using flipVertex hx
  have hy' : Vertex p q (flip y) := by simpa only [flip_flip] using flipVertex hy
  simpa only [flip_flip] using flipLink (h (flip x) (flip y) hx' hy')

def slice (p : Pat) (a l : Nat) : Pat := ⟨l, fun i j => p.lt (a+i) (a+j)⟩
@[simp] theorem slice_n (p : Pat) (a l : Nat) : (slice p a l).n = l := rfl
@[simp] theorem slice_whole (p : Pat) : slice p 0 p.n = p := by cases p; simp [slice]
@[simp] theorem slice_tail (p : Pat) (a b l : Nat) : slice (tail p a) b l = slice p (a+b) l := by
  simp [slice, tail, Nat.add_assoc]
@[simp] theorem slice_front (p : Pat) (a b l : Nat) : slice (front p a) b l = slice p b l := rfl
@[simp] theorem slice_flip (p : Pat) (a l : Nat) : slice (flip p) a l = flip (slice p a l) := rfl
@[simp] theorem tail_flip (p : Pat) (a : Nat) : tail (flip p) a = flip (tail p a) := rfl
@[simp] theorem front_flip (p : Pat) (a : Nat) : front (flip p) a = flip (front p a) := rfl

def Separated (p : Pat) (c : Nat) : Prop := Cut p c ∨ Cut (flip p) c

theorem separated_flip {p : Pat} {c : Nat} (h : Separated p c) : Separated (flip p) c := by
  rcases h with h | h
  · exact Or.inr (by simpa only [flip_flip] using h)
  · exact Or.inl h

/-- Every contiguous subword of length at least two has a proper sum or skew cut. -/
def Sep (p : Pat) : Prop := ∀ a l, a+l ≤ p.n → 2 ≤ l →
  ∃ k, 0 < k ∧ k < l ∧ Separated (slice p a l) k

theorem sep_tail {p : Pat} {a : Nat} (h : Sep p) : Sep (tail p a) := by
  intro b l hb hl
  by_cases ha : a ≤ p.n
  · have hh := h (a+b) l (by simp at hb; omega) hl
    simpa only [slice_tail] using hh
  · simp at hb; omega

theorem sep_front {p : Pat} {a : Nat} (ha : a ≤ p.n) (h : Sep p) : Sep (front p a) := by
  intro b l hb hl
  have hh := h b l (by simp at hb; omega) hl
  simpa only [slice_front] using hh

theorem sep_flip {p : Pat} (h : Sep p) : Sep (flip p) := by
  intro a l ha hl
  obtain ⟨k,hk,hkn,hc⟩ := h a l ha hl
  exact ⟨k,hk,hkn,by simpa only [slice_flip] using separated_flip hc⟩

/-- Source-style separable decomposition: singleton/empty leaves and proper
sum/skew splits. The empty leaf is allowed harmlessly; the theorem uses nonempty bottom. -/
inductive SepTree : Pat → Prop where
  | leaf {p : Pat} : p.n ≤ 1 → SepTree p
  | split {p : Pat} {c : Nat} : 0 < c → c < p.n → Separated p c →
      SepTree (front p c) → SepTree (tail p c) → SepTree p

theorem crossing_slice {p : Pat} {c a l : Nat} (hc : Separated p c)
    (ha : a < c) (_hb : c < a+l) (hn : a+l ≤ p.n) : Separated (slice p a l) (c-a) := by
  rcases hc with h | h
  · left
    intro i j hi hj hjn
    exact h (a+i) (a+j) (by omega) (by omega) (by simp at hjn; omega)
  · right
    intro i j hi hj hjn
    exact h (a+i) (a+j) (by omega) (by omega) (by simp at hjn ⊢; omega)

theorem sep_of_tree {p : Pat} (ht : SepTree p) : Sep p := by
  induction ht with
  | leaf h => intro a l ha hl; omega
  | @split p c hc hcn hcut _ _ ihL ihR =>
    intro a l ha hl
    by_cases hL : a+l ≤ c
    · have h := ihL a l hL hl
      simpa only [slice_front] using h
    · by_cases hR : c ≤ a
      · have h := ihR (a-c) l (by simp; omega) hl
        have he : c+(a-c) = a := by omega
        simpa only [slice_tail, he] using h
      · exact ⟨c-a,by omega,by omega,crossing_slice hcut (by omega) (by omega) ha⟩

theorem tree_of_sep (p : Pat) (h : Sep p) : SepTree p := by
  generalize he : p.n = n
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    by_cases hn : p.n ≤ 1
    · exact SepTree.leaf hn
    · obtain ⟨c,hc,hcn,hcut⟩ := h 0 p.n (by omega) (by omega)
      have hs : Separated p c := by simpa only [slice_whole] using hcut
      exact SepTree.split hc hcn hs
        (ih c (by omega) (front p c) (sep_front (by omega) h) rfl)
        (ih (p.n-c) (by omega) (tail p c) (sep_tail h) rfl)

/-- In a distinct-valued word, outside letters cannot interleave the values of
this consecutive interval; its standardized value ranks therefore form an interval. -/
def Block (p : Pat) (a l : Nat) : Prop :=
  ∀ i j k, i < p.n → (i < a ∨ a+l ≤ i) → a ≤ j → j < a+l → a ≤ k → k < a+l →
    (p.lt i j ↔ p.lt i k) ∧ (p.lt j i ↔ p.lt k i)

def PairBlock (p : Pat) (a r : Nat) : Prop :=
  Block p a (r+r) ∧ Cut (slice p a (r+r)) r ∧ Indec (slice p a r) ∧
  Match (slice p a r) (slice p (a+r) r) r r

def delIdx (a r i : Nat) : Nat := if i < a then i else i+r

def delRange (p : Pat) (a r : Nat) : Pat :=
  ⟨p.n-r, fun i j => p.lt (delIdx a r i) (delIdx a r j)⟩

def SamePat (p q : Pat) : Prop :=
  p.n = q.n ∧ ∀ i j, i < p.n → j < p.n → (p.lt i j ↔ q.lt i j)

/-- Literal duplicate-copy deletion: a consecutive position/value block with
identical indecomposable halves in a sum or skew orientation. -/
def Witness (p q : Pat) : Prop := ∃ a r, 3 ≤ r ∧ a+r+r ≤ q.n ∧
  (PairBlock q a r ∨ PairBlock (flip q) a r) ∧ SamePat p (delRange q a r)

theorem witness_unflip {p q : Pat} (h : Witness (flip p) (flip q)) : Witness p q := by
  obtain ⟨a,r,hr,hb,hw,hn,hs⟩ := h
  refine ⟨a,r,hr,hb,?_,hn,?_⟩
  · rcases hw with hw | hw
    · exact Or.inr hw
    · exact Or.inl (by simpa only [flip_flip] using hw)
  · intro i j hi hj
    exact hs j i hj hi

theorem cut_uniform_left {p : Pat} {c i j k : Nat} (h : Separated p c)
    (hi : i < c) (hj : c ≤ j) (hk : c ≤ k) (hjn : j < p.n) (hkn : k < p.n) :
    (p.lt i j ↔ p.lt i k) ∧ (p.lt j i ↔ p.lt k i) := by
  rcases h with h | h
  · have hj' := h i j hi hj hjn
    have hk' := h i k hi hk hkn
    exact ⟨iff_of_true hj'.1 hk'.1,iff_of_false hj'.2 hk'.2⟩
  · have hj' := h i j hi hj hjn
    have hk' := h i k hi hk hkn
    exact ⟨iff_of_false hj'.2 hk'.2,iff_of_true hj'.1 hk'.1⟩

theorem cut_uniform_right {p : Pat} {c i j k : Nat} (h : Separated p c)
    (hi : c ≤ i) (hin : i < p.n) (hj : j < c) (hk : k < c) :
    (p.lt i j ↔ p.lt i k) ∧ (p.lt j i ↔ p.lt k i) := by
  rcases h with h | h
  · have hj' := h j i hj hi hin
    have hk' := h k i hk hi hin
    exact ⟨iff_of_false hj'.2 hk'.2,iff_of_true hj'.1 hk'.1⟩
  · have hj' := h j i hj hi hin
    have hk' := h k i hk hi hin
    exact ⟨iff_of_true hj'.1 hk'.1,iff_of_false hj'.2 hk'.2⟩

theorem pair_lift_tail {p : Pat} {c a r : Nat} (hc : Separated p c) (hcn : c ≤ p.n)
    (hb : a+r+r ≤ (tail p c).n) (hw : PairBlock (tail p c) a r) :
    PairBlock p (c+a) r := by
  have hb' : c+a+r+r ≤ p.n := by simp at hb; omega
  refine ⟨?_,?_,?_,?_⟩
  · intro i j k hi ho hj hjn hk hkn
    by_cases hil : i < c
    · exact cut_uniform_left hc hil (by omega) (by omega) (by omega) (by omega)
    · have h := hw.1 (i-c) (j-c) (k-c) (by simp; omega) (by omega) (by omega)
          (by omega) (by omega) (by omega)
      have hi' : c+(i-c)=i := by omega
      have hj' : c+(j-c)=j := by omega
      have hk' : c+(k-c)=k := by omega
      simpa only [tail,hi',hj',hk'] using h
  · simpa only [slice_tail] using hw.2.1
  · simpa only [slice_tail] using hw.2.2.1
  · simpa only [slice_tail, Nat.add_assoc] using hw.2.2.2

theorem pair_lift_front {p : Pat} {c a r : Nat} (hc : Separated p c)
    (hb : a+r+r ≤ c) (hw : PairBlock (front p c) a r) : PairBlock p a r := by
  refine ⟨?_,?_,?_,?_⟩
  · intro i j k hi ho hj hjn hk hkn
    by_cases hir : c ≤ i
    · exact cut_uniform_right hc hir hi (by omega) (by omega)
    · exact hw.1 i j k (by simp; omega) ho hj hjn hk hkn
  · simpa only [slice_front] using hw.2.1
  · simpa only [slice_front] using hw.2.2.1
  · simpa only [slice_front] using hw.2.2.2

#print axioms indec_duplicate
#print axioms sep_of_tree
#print axioms tree_of_sep
#print axioms pair_lift_tail
#print axioms pair_lift_front

theorem delIdx_bound {a r n i : Nat} (h : a+r ≤ n) (hi : i < n-r) : delIdx a r i < n := by
  unfold delIdx; split <;> omega

theorem delIdx_tail {c a r i : Nat} (hi : c ≤ i) :
    delIdx (c+a) r i = c+delIdx a r (i-c) := by
  unfold delIdx; split <;> split <;> omega

theorem delIdx_ge {a r i : Nat} : i ≤ delIdx a r i := by
  unfold delIdx; split <;> omega

theorem witness_lift_tail {p q : Pat} {c : Nat} (hcp : Cut p c) (hcq : Cut q c)
    (hpn : c ≤ p.n) (hqn : c ≤ q.n) (hm : Match p q c c)
    (h : Witness (tail p c) (tail q c)) : Witness p q := by
  obtain ⟨a,r,hr,hb,hw,hn,hs⟩ := h
  change p.n-c = q.n-c-r at hn
  simp at hb
  have hlen : p.n = q.n-r := by omega
  refine ⟨c+a,r,hr,by omega,?_,hlen,?_⟩
  · rcases hw with hw | hw
    · exact Or.inl (pair_lift_tail (Or.inl hcq) hqn (by simp; omega) hw)
    · exact Or.inr (pair_lift_tail (separated_flip (Or.inl hcq)) hqn (by simp; omega)
        (by simpa only [tail_flip] using hw))
  · intro i j hi hj
    change p.lt i j ↔ q.lt (delIdx (c+a) r i) (delIdx (c+a) r j)
    have hbi : delIdx (c+a) r i < q.n := delIdx_bound (by omega) (by omega)
    have hbj : delIdx (c+a) r j < q.n := delIdx_bound (by omega) (by omega)
    by_cases hil : i < c
    · have hdi : delIdx (c+a) r i = i := by simp [delIdx,show i<c+a by omega]
      by_cases hjl : j < c
      · have hdj : delIdx (c+a) r j = j := by simp [delIdx,show j<c+a by omega]
        simpa only [hdi,hdj] using hm.2 i j hil hjl
      · have hp := hcp i j hil (by omega) hj
        have hq := hcq i (delIdx (c+a) r j) hil (by have := @delIdx_ge (c+a) r j; omega) hbj
        simpa only [hdi] using iff_of_true hp.1 hq.1
    · by_cases hjl : j < c
      · have hdj : delIdx (c+a) r j = j := by simp [delIdx,show j<c+a by omega]
        have hp := hcp j i hjl (by omega) hi
        have hq := hcq j (delIdx (c+a) r i) hjl (by have := @delIdx_ge (c+a) r i; omega) hbi
        simpa only [hdj] using iff_of_false hp.2 hq.2
      · have hsi := hs (i-c) (j-c) (by simp; omega) (by simp; omega)
        change p.lt (c+(i-c)) (c+(j-c)) ↔
          q.lt (c+delIdx a r (i-c)) (c+delIdx a r (j-c)) at hsi
        have hei : c+(i-c)=i := by omega
        have hej : c+(j-c)=j := by omega
        simpa only [hei,hej,delIdx_tail (by omega : c ≤ i),delIdx_tail (by omega : c ≤ j)] using hsi

theorem witness_lift_front {p q : Pat} {z : Nat} (hcp : Cut p (p.n-z)) (hcq : Cut q (q.n-z))
    (hpz : z ≤ p.n) (hqz : z ≤ q.n) (hm : LastMatch p q z z)
    (h : Witness (front p (p.n-z)) (front q (q.n-z))) : Witness p q := by
  obtain ⟨a,r,hr,hb,hw,hn,hs⟩ := h
  change p.n-z = q.n-z-r at hn
  change a+r+r ≤ q.n-z at hb
  have hlen : p.n = q.n-r := by omega
  refine ⟨a,r,hr,by omega,?_,hlen,?_⟩
  · rcases hw with hw | hw
    · exact Or.inl (pair_lift_front (Or.inl hcq) hb hw)
    · exact Or.inr (pair_lift_front (separated_flip (Or.inl hcq)) hb
        (by simpa only [front_flip] using hw))
  · intro i j hi hj
    change p.lt i j ↔ q.lt (delIdx a r i) (delIdx a r j)
    have hbi : delIdx a r i < q.n := delIdx_bound (by omega) (by omega)
    have hbj : delIdx a r j < q.n := delIdx_bound (by omega) (by omega)
    have hbif : i < p.n-z → delIdx a r i < q.n-z := by
      intro h; unfold delIdx; split <;> omega
    have hbjf : j < p.n-z → delIdx a r j < q.n-z := by
      intro h; unfold delIdx; split <;> omega
    by_cases hil : i < p.n-z
    · by_cases hjl : j < p.n-z
      · exact hs i j hil hjl
      · have hdj : delIdx a r j = j+r := by simp [delIdx,show ¬j<a by omega]
        have hp := hcp i j hil (by omega) hj
        have hq := hcq (delIdx a r i) (delIdx a r j) (hbif hil) (by omega) hbj
        exact iff_of_true hp.1 hq.1
    · have hdi : delIdx a r i = i+r := by simp [delIdx,show ¬i<a by omega]
      by_cases hjl : j < p.n-z
      · have hp := hcp j i hjl (by omega) hi
        have hq := hcq (delIdx a r j) (delIdx a r i) (hbjf hjl) (by omega) hbi
        exact iff_of_false hp.2 hq.2
      · have hdj : delIdx a r j = j+r := by simp [delIdx,show ¬j<a by omega]
        have hh := hm.2 (i-(p.n-z)) (j-(p.n-z)) (by omega) (by omega)
        have hei : p.n-z+(i-(p.n-z))=i := by omega
        have hej : p.n-z+(j-(p.n-z))=j := by omega
        have heqi : q.n-z+(i-(p.n-z))=delIdx a r i := by omega
        have heqj : q.n-z+(j-(p.n-z))=delIdx a r j := by omega
        simpa only [hei,hej,heqi,heqj] using hh

#print axioms witness_lift_tail
#print axioms witness_lift_front

theorem base_witness {p q : Pat} (hp : 0 < p.n) (hr : p.n+3 ≤ q.n) (ip : Indec p)
    {c : Nat} (hc : Cut q c) (hc0 : 0 < c) (hcn : c < q.n)
    (hd : ¬ Connected p q) : Witness p q := by
  obtain ⟨he, hn, hmL, hmR⟩ := indec_duplicate hp hr ip hc hc0 hcn hd
  subst c
  refine ⟨0,p.n,by omega,by omega,Or.inl ⟨?_,?_,?_,?_⟩,by change p.n=q.n-p.n; omega,?_⟩
  · intro i j k hi ho _ _ _ _
    omega
  · have hh : slice q 0 (p.n+p.n) = q := by
      rw [show p.n+p.n=q.n by omega,slice_whole]
    rw [hh]
    exact hc
  · intro k hk hkn hcut
    apply ip k hk hkn
    intro i j hi hj hjn
    have h := hcut i j hi hj hjn
    change q.lt (0+i) (0+j) ∧ ¬q.lt (0+j) (0+i) at h
    simp only [Nat.zero_add] at h
    exact ⟨(hmL.2 i j (by omega) hjn).2 h.1,fun hp' => h.2 ((hmL.2 j i hjn (by omega)).1 hp')⟩
  · refine ⟨rfl,?_⟩
    intro i j hi hj
    simpa only [slice, tail, Nat.zero_add] using (hmL.2 i j hi hj).symm.trans (hmR.2 i j hi hj)
  · intro i j hi hj
    change p.lt i j ↔ q.lt (delIdx 0 p.n i) (delIdx 0 p.n j)
    have h := hmR.2 i j hi hj
    change p.lt i j ↔ q.lt (p.n+i) (p.n+j) at h
    simpa [delIdx, Nat.add_comm] using h

def ProperCut (p : Pat) (k : Nat) : Prop := 0 < k ∧ k < p.n ∧ Cut p k

theorem exists_min_nat {P : Nat → Prop} (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, m<n → ¬P m := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hmin : ∃ m, m<n ∧ P m
    · obtain ⟨m,hm,hpm⟩ := hmin
      exact ih m hm hpm
    · exact ⟨n,hn,fun m hm hpm => hmin ⟨m,hm,hpm⟩⟩

theorem first_exists {p : Pat} (h : ∃ c, ProperCut p c) : ∃ a, First p a := by
  obtain ⟨a,ha,hmin⟩ := exists_min_nat h
  refine ⟨a,ha.1,ha.2.1,ha.2.2,?_⟩
  intro k hk hka hc
  exact hmin k hka ⟨hk,by have := ha.2.1; omega,hc⟩

theorem last_exists {p : Pat} (h : ∃ c, ProperCut p c) : ∃ z, Last p z := by
  let P := fun z => 0<z ∧ z<p.n ∧ Cut p (p.n-z)
  have he : ∃ z, P z := by
    obtain ⟨c,hc,hcn,hcut⟩ := h
    exact ⟨p.n-c,by omega,by omega,by rwa [show p.n-(p.n-c)=c by omega]⟩
  obtain ⟨z,hz,hmin⟩ := exists_min_nat he
  refine ⟨z,hz.1,hz.2.1,hz.2.2,?_⟩
  intro k hk hkn hcut
  apply hmin (p.n-k) (by have := hz.1; have := hz.2.1; omega)
  exact ⟨by omega,by have := hz.2.1; omega,by rwa [show p.n-(p.n-k)=k by omega]⟩

/-- The precise relational theorem proved in DiminutionAgent3.lean, isolated
so the new induction and its dependence are separately checkable. -/
def DiminutionProperty : Prop := ∀ {p q : Pat} {a b z w : Nat},
    First p a → First q b → Last p z → Last q w → p.n+3 ≤ q.n → ¬ Connected p q →
    (Match p q a b ∧ ¬ Connected (tail p a) (tail q b)) ∨
    (LastMatch p q z w ∧ ¬ Connected (front p (p.n-z)) (front q (q.n-w)))

theorem cut_of_not_indec {p : Pat} (h : ¬ Indec p) : ∃ c, ProperCut p c := by
  classical
  apply Classical.byContradiction
  intro hnone
  apply h
  intro c hc hcn hcut
  exact hnone ⟨c,hc,hcn,hcut⟩

theorem sum_step (D : DiminutionProperty) {p q : Pat} (hp : 0 < p.n)
    (hsep : Sep q) (hr : p.n+3 ≤ q.n) (hd : ¬Connected p q)
    (hcut : ∃ c, ProperCut q c)
    (ih : ∀ p' q' : Pat, q'.n < q.n → 0 < p'.n → Sep q' →
      p'.n+3 ≤ q'.n → ¬Connected p' q' → Witness p' q') : Witness p q := by
  classical
  by_cases ip : Indec p
  · obtain ⟨c,hc,hcn,hcut⟩ := hcut
    exact base_witness hp hr ip hcut hc hcn hd
  · have hpcut := cut_of_not_indec ip
    obtain ⟨a,ha⟩ := first_exists hpcut
    obtain ⟨b,hb⟩ := first_exists hcut
    obtain ⟨z,hz⟩ := last_exists hpcut
    obtain ⟨w,hw⟩ := last_exists hcut
    obtain hL | hR := D ha hb hz hw hr hd
    · have h := hL.1.1
      subst b
      have ha0 := ha.1
      have han := ha.2.1
      have hbn := hb.2.1
      have hsmall := ih (tail p a) (tail q a) (by simp; omega) (by simp; omega)
        (sep_tail hsep) (by simp; omega) hL.2
      exact witness_lift_tail ha.2.2.1 hb.2.2.1 (by omega) (by omega) hL.1 hsmall
    · have h := hR.1.1
      subst w
      have hz0 := hz.1
      have hzn := hz.2.1
      have hwn := hw.2.1
      have hsmall := ih (front p (p.n-z)) (front q (q.n-z)) (by simp; omega) (by simp; omega)
        (sep_front (by omega) hsep) (by simp; omega) hR.2
      exact witness_lift_front hz.2.2.1 hw.2.2.1 (by omega) (by omega) hR.1 hsmall

/-- The converse of Lemma 9.3, proved modulo the exact earlier diminution theorem.
Only separability of the upper endpoint is needed. -/
theorem separable_converse_of_diminution (D : DiminutionProperty) {p q : Pat}
    (hp : 0 < p.n) (hsep : Sep q) (hr : p.n+3 ≤ q.n) (hd : ¬Connected p q) : Witness p q := by
  generalize he : q.n = n
  induction n using Nat.strongRecOn generalizing p q with
  | ind n ih =>
    obtain ⟨c,hc,hcn,hcut⟩ := hsep 0 q.n (by omega) (by omega)
    rw [slice_whole] at hcut
    obtain hsum | hskew := hcut
    · exact sum_step D hp hsep hr hd ⟨c,hc,hcn,hsum⟩
        (fun p' q' hq' hp' hs' hr' hd' => ih q'.n (by omega) hp' hs' hr' hd' rfl)
    · have hd' : ¬Connected (flip p) (flip q) := fun hc' => hd (by simpa only [flip_flip] using connected_flip hc')
      apply witness_unflip
      exact sum_step D hp (sep_flip hsep) hr hd' ⟨c,hc,hcn,hskew⟩
        (fun p' q' hq' hp' hs' hr' hd' => ih q'.n (by simp at hq'; omega) hp' hs' hr' hd' rfl)

theorem separable_tree_converse_of_diminution (D : DiminutionProperty) {p q : Pat}
    (hp : 0 < p.n) (hsep : SepTree q) (hr : p.n+3 ≤ q.n) (hd : ¬Connected p q) : Witness p q :=
  separable_converse_of_diminution D hp (sep_of_tree hsep) hr hd

#print axioms base_witness
#print axioms separable_converse_of_diminution
#print axioms separable_tree_converse_of_diminution
end Diminution.Agent30
