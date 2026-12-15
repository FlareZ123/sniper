import Std

/-! A relational pattern model. For a permutation p, p.lt i j means p[i] < p[j].
    No total-order assumptions are needed in the arguments below. -/
namespace Diminution

structure Pat where
  n : Nat
  lt : Nat → Nat → Prop

structure Emb (p q : Pat) where
  f : Nat → Nat
  bound : ∀ i, i < p.n → f i < q.n
  strict : ∀ i j, i < j → j < p.n → f i < f j
  rel : ∀ i j, i < p.n → j < p.n → (p.lt i j ↔ q.lt (f i) (f j))

namespace Emb
variable {p q r : Pat}

def refl (p : Pat) : Emb p p where
  f := id
  bound := fun _ h => h
  strict := fun _ _ h _ => h
  rel := fun _ _ _ _ => Iff.rfl

def comp (e : Emb p q) (g : Emb q r) : Emb p r where
  f := fun i => g.f (e.f i)
  bound := fun i hi => g.bound _ (e.bound i hi)
  strict := fun i j hij hj => g.strict _ _ (e.strict i j hij hj) (e.bound j hj)
  rel := fun i j hi hj => (e.rel i j hi hj).trans (g.rel _ _ (e.bound i hi) (e.bound j hj))

theorem index_le (e : Emb p q) (i : Nat) (hi : i < p.n) : i ≤ e.f i := by
  induction i with
  | zero => omega
  | succ i ih =>
    have h₁ := ih (by omega)
    have h₂ := e.strict i (i+1) (by omega) hi
    omega

theorem length_le (e : Emb p q) : p.n ≤ q.n := by
  by_cases h : p.n = 0
  · omega
  · have h₁ := e.index_le (p.n-1) (by omega)
    have h₂ := e.bound (p.n-1) (by omega)
    omega

theorem inj (e : Emb p q) {i j : Nat} (hi : i < p.n) (hj : j < p.n)
    (h : e.f i = e.f j) : i = j := by
  apply Classical.byContradiction
  intro hn
  rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
  · have := e.strict i j hlt hj; omega
  · have := e.strict j i hgt hi; omega

-- A strictly increasing occurrence covering an initial segment is the identity there.
theorem cover_initial (e : Emb p q) (a : Nat)
    (hc : ∀ j, j < a → ∃ i, i < p.n ∧ e.f i = j) :
    ∀ j, j < a → j < p.n ∧ e.f j = j := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    obtain ⟨i, hi, he⟩ := hc j hj
    have hle := e.index_le i hi
    by_cases h : i = j
    · subst i; exact ⟨hi, he⟩
    · have hlt : i < j := by omega
      have heq := (ih i hlt (by omega)).2
      omega

end Emb

def Unused {p q : Pat} (e : Emb p q) (j : Nat) : Prop :=
  j < q.n ∧ ∀ i, i < p.n → e.f i ≠ j

theorem unused_exists {p q : Pat} (e : Emb p q) (h : p.n < q.n) : ∃ j, Unused e j := by
  classical
  apply Classical.byContradiction
  intro hn
  have hc : ∀ j, j < q.n → ∃ i, i < p.n ∧ e.f i = j := by
    intro j hj
    apply Classical.byContradiction
    intro hi
    apply hn
    exact ⟨j, hj, fun i hlt he => hi ⟨i, hlt, he⟩⟩
  have := (e.cover_initial q.n hc p.n h).1
  omega

def skip (j i : Nat) : Nat := if i < j then i else i+1
def drop (j i : Nat) : Nat := if i < j then i else i-1

theorem skip_ne (j i : Nat) : skip j i ≠ j := by
  unfold skip; split <;> omega

theorem skip_bound {j i n : Nat} (hj : j < n) (hi : i < n-1) : skip j i < n := by
  unfold skip; split <;> omega

theorem skip_strict {j i k : Nat} (h : i < k) : skip j i < skip j k := by
  unfold skip; split <;> split <;> omega

theorem drop_bound {j i n : Nat} (hj : j < n) (hi : i < n) (hne : i ≠ j) : drop j i < n-1 := by
  unfold drop; split <;> omega

theorem drop_strict {j i k : Nat} (h : i < k) (hi : i ≠ j) (hk : k ≠ j) : drop j i < drop j k := by
  unfold drop; split <;> split <;> omega

theorem skip_drop {j i : Nat} (h : i ≠ j) : skip j (drop j i) = i := by
  by_cases hlt : i < j
  · simp [drop, skip, hlt]
  · have hge : ¬ i-1 < j := by omega
    simp [drop, skip, hlt, hge]
    omega

theorem drop_skip (j i : Nat) : drop j (skip j i) = i := by
  by_cases hlt : i < j
  · simp [skip, drop, hlt]
  · have hge : ¬ i+1 < j := by omega
    simp [skip, drop, hlt, hge]

def erase (q : Pat) (j : Nat) : Pat := ⟨q.n-1, fun i k => q.lt (skip j i) (skip j k)⟩

def eraseEmb (q : Pat) (j : Nat) (hj : j < q.n) : Emb (erase q j) q where
  f := skip j
  bound := fun _ hi => skip_bound hj hi
  strict := fun _ _ h _ => skip_strict h
  rel := fun _ _ _ _ => Iff.rfl

def factor {p q : Pat} (e : Emb p q) (j : Nat) (h : Unused e j) : Emb p (erase q j) where
  f := fun i => drop j (e.f i)
  bound := fun i hi => drop_bound h.1 (e.bound i hi) (h.2 i hi)
  strict := fun i k hik hk => drop_strict (e.strict i k hik hk) (h.2 i (by omega)) (h.2 k hk)
  rel := fun i k hi hk => by
    change p.lt i k ↔ q.lt (skip j (drop j (e.f i))) (skip j (drop j (e.f k)))
    rw [skip_drop (h.2 i hi), skip_drop (h.2 k hk)]
    exact e.rel i k hi hk

def Vertex (p q x : Pat) : Prop :=
  p.n < x.n ∧ x.n < q.n ∧ Nonempty (Emb p x) ∧ Nonempty (Emb x q)

inductive Link (p q : Pat) : Pat → Pat → Prop where
  | refl (x : Pat) : Link p q x x
  | edge {x y : Pat} : Vertex p q x → Vertex p q y → Emb x y → Link p q x y
  | symm {x y : Pat} : Link p q x y → Link p q y x
  | trans {x y z : Pat} : Link p q x y → Link p q y z → Link p q x z

def Connected (p q : Pat) : Prop := ∀ x y, Vertex p q x → Vertex p q y → Link p q x y

theorem coatom_vertex {p q : Pat} (e : Emb p q) (hr : p.n+3 ≤ q.n) {j : Nat} (hj : Unused e j) :
    Vertex p q (erase q j) := by
  refine ⟨?_, ?_, ⟨factor e j hj⟩, ⟨eraseEmb q j hj.1⟩⟩ <;> simp [erase] <;> omega

def OccConnected {p q : Pat} (e f : Emb p q) : Prop :=
  ∀ j k, Unused e j → Unused f k → Link p q (erase q j) (erase q k)

theorem occ_self {p q : Pat} (e : Emb p q) (hr : p.n+3 ≤ q.n) : OccConnected e e := by
  intro j k hj hk
  by_cases h : j = k
  · subst k; exact Link.refl _
  · let e₁ := factor e j hj
    let k₁ := drop j k
    have hk₁ : Unused e₁ k₁ := by
      refine ⟨drop_bound hj.1 hk.1 (Ne.symm h), ?_⟩
      intro i hi heq
      change drop j (e.f i) = drop j k at heq
      have h₁ := congrArg (skip j) heq
      rw [skip_drop (hj.2 i hi), skip_drop (Ne.symm h)] at h₁
      exact hk.2 i hi h₁
    let z := erase (erase q j) k₁
    let ez := eraseEmb (erase q j) k₁ hk₁.1
    let eq := ez.comp (eraseEmb q j hj.1)
    have hkz : Unused eq k := by
      refine ⟨hk.1, ?_⟩
      intro i hi heq
      change skip j (skip k₁ i) = k at heq
      have h₁ := congrArg (drop j) heq
      rw [drop_skip] at h₁
      exact skip_ne k₁ i h₁
    have hv : Vertex p q z := by
      refine ⟨?_, ?_, ⟨factor e₁ k₁ hk₁⟩, ⟨eq⟩⟩ <;> simp [z, erase] <;> omega
    exact Link.trans (Link.symm (Link.edge hv (coatom_vertex e hr hj) ez))
      (Link.edge hv (coatom_vertex e hr hk) (factor eq k hkz))

theorem occ_symm {p q : Pat} {e f : Emb p q} (h : OccConnected e f) : OccConnected f e :=
  fun j k hj hk => Link.symm (h k j hk hj)

theorem occ_trans {p q : Pat} {e f g : Emb p q} (hr : p.n+3 ≤ q.n)
    (h₁ : OccConnected e f) (h₂ : OccConnected f g) : OccConnected e g := by
  obtain ⟨k, hk⟩ := unused_exists f (by omega)
  exact fun j l hj hl => Link.trans (h₁ j k hj hk) (h₂ k l hk hl)

theorem shared_unused {p q : Pat} {e f : Emb p q} (hr : p.n+3 ≤ q.n) {j : Nat}
    (he : Unused e j) (hf : Unused f j) : OccConnected e f :=
  fun k l hk hl => Link.trans (occ_self e hr k j hk he) (occ_self f hr j l hf hl)

theorem connected_of_occ {p q : Pat} (hr : p.n+3 ≤ q.n)
    (h : ∀ e f : Emb p q, OccConnected e f) : Connected p q := by
  intro x y hx hy
  obtain ⟨epx⟩ := hx.2.2.1
  obtain ⟨exq⟩ := hx.2.2.2
  obtain ⟨epy⟩ := hy.2.2.1
  obtain ⟨eyq⟩ := hy.2.2.2
  obtain ⟨j, hj⟩ := unused_exists exq hx.2.1
  obtain ⟨k, hk⟩ := unused_exists eyq hy.2.1
  let e := epx.comp exq
  let f := epy.comp eyq
  have he : Unused e j := ⟨hj.1, fun i hi => hj.2 _ (epx.bound i hi)⟩
  have hf : Unused f k := ⟨hk.1, fun i hi => hk.2 _ (epy.bound i hi)⟩
  exact Link.trans (Link.edge hx (coatom_vertex e hr he) (factor exq j hj))
    (Link.trans (h e f j k he hf) (Link.symm (Link.edge hy (coatom_vertex f hr hf) (factor eyq k hk))))


-- A cut is the position boundary of a direct sum.
def Cut (p : Pat) (k : Nat) : Prop :=
  forall i j, i < k -> k ≤ j -> j < p.n -> p.lt i j ∧ Not (p.lt j i)

def First (p : Pat) (a : Nat) : Prop :=
  0 < a ∧ a < p.n ∧ Cut p a ∧ forall k, 0 < k -> k < a -> Not (Cut p k)

def Match (p q : Pat) (a b : Nat) : Prop :=
  a = b ∧ forall i j, i < a -> j < a -> (p.lt i j ↔ q.lt i j)

def SplitAt {p q : Pat} (e : Emb p q) (c k : Nat) : Prop :=
  k ≤ p.n ∧ forall i, i < p.n -> (e.f i < c ↔ i < k)

theorem threshold (f : Nat -> Nat) (m c : Nat)
    (hs : forall i j, i < j -> j < m -> f i < f j) :
    Exists fun k => k ≤ m ∧ forall i, i < m -> (f i < c ↔ i < k) := by
  induction m with
  | zero => exact ⟨0, by omega, fun i hi => by omega⟩
  | succ m ih =>
    by_cases h : f m < c
    ·
      refine ⟨m+1, by omega, ?_⟩
      intro i hi
      have hfi : f i < c := by
        by_cases him : i < m
        · have := hs i m him (by omega); omega
        · have him : i = m := by omega
          simpa [him] using h
      exact iff_of_true hfi hi
    ·
      obtain ⟨k, hk, hsplit⟩ := ih (fun i j hij hj => hs i j hij (by omega))
      refine ⟨k, by omega, ?_⟩
      intro i hi
      by_cases him : i < m
      · exact hsplit i him
      · have him : i = m := by omega
        subst i
        exact iff_of_false h (by omega)

theorem split_exists {p q : Pat} (e : Emb p q) (c : Nat) : Exists fun k => SplitAt e c k :=
  threshold e.f p.n c e.strict

theorem pullback_cut {p q : Pat} (e : Emb p q) {c k : Nat}
    (hc : Cut q c) (hs : SplitAt e c k) : Cut p k := by
  intro i j hi hj hjn
  have hin : i < p.n := by omega
  have hleft := (hs.2 i hin).2 hi
  have hright : c ≤ e.f j := by
    have hh := hs.2 j hjn
    omega
  have h := hc _ _ hleft hright (e.bound j hjn)
  exact ⟨(e.rel i j hin hjn).2 h.1, fun hji => h.2 ((e.rel j i hjn hin).1 hji)⟩

-- Full coverage of the first top block forces equality with the first bottom block.
theorem match_of_cover {p q : Pat} {a b : Nat} (hp : First p a) (hq : First q b)
    (e : Emb p q) (hc : forall j, j < b -> Exists fun i => i < p.n ∧ e.f i = j) : Match p q a b := by
  have hqpos := hq.1
  have hi := e.cover_initial b hc
  have hb : b ≤ p.n := by
    have h := (hi (b-1) (by omega)).1
    omega
  have hs : SplitAt e b b := by
    refine ⟨hb, ?_⟩
    intro i hin
    constructor
    · intro hf; have := e.index_le i hin; omega
    · intro hib; rw [(hi i hib).2]; exact hib
  have hab : a = b := by
    rcases Nat.lt_trichotomy a b with hlt | heq | hgt
    ·
      have hcut : Cut q a := by
        intro i j hil hjl hjn
        by_cases hjb : j < b
        ·
          have hia := hi i (by omega)
          have hja := hi j hjb
          have h := hp.2.2.1 i j hil hjl hja.1
          have h₁ := e.rel i j hia.1 hja.1
          have h₂ := e.rel j i hja.1 hia.1
          rw [hia.2, hja.2] at h₁
          rw [hia.2, hja.2] at h₂
          exact ⟨h₁.1 h.1, fun hh => h.2 (h₂.2 hh)⟩
        · exact hq.2.2.1 i j (by omega) (by omega) hjn
      exact False.elim (hq.2.2.2 a hp.1 hlt hcut)
    · exact heq
    · exact False.elim (hp.2.2.2 b hq.1 hgt (pullback_cut e hq.2.2.1 hs))
  refine ⟨hab, ?_⟩
  intro i j hia hja
  have hI := hi i (by omega)
  have hJ := hi j (by omega)
  have h := e.rel i j hI.1 hJ.1
  rw [hI.2, hJ.2] at h
  exact h

theorem omitted_prefix {p q : Pat} {a b : Nat} (hp : First p a) (hq : First q b)
    (h : Not (Match p q a b)) (e : Emb p q) : Exists fun j => j < b ∧ Unused e j := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  apply match_of_cover hp hq e
  intro j hj
  apply Classical.byContradiction
  intro hc
  have hqb := hq.2.1
  exact hn ⟨j, hj, by omega, fun i hi heq => hc ⟨i, hi, heq⟩⟩

-- Splice at a cut, keeping the longer selected prefix and the complementary suffix.
def splice {p q : Pat} (e f : Emb p q) {c k l : Nat} (hc : Cut q c)
    (he : SplitAt e c k) (hf : SplitAt f c l) (hkl : l ≤ k) : Emb p q where
  f := fun i => if i < k then e.f i else f.f i
  bound := fun i hi => by
    by_cases h : i < k
    · simpa [h] using e.bound i hi
    · simpa [h] using f.bound i hi
  strict := fun i j hij hj => by
    by_cases hi : i < k <;> by_cases hjk : j < k
    · simpa [hi, hjk] using e.strict i j hij hj
    ·
      have hleft := (he.2 i (by omega)).2 hi
      have hright : c ≤ f.f j := by have := hf.2 j hj; omega
      simp [hi, hjk]; omega
    · omega
    · simpa [hi, hjk] using f.strict i j hij hj
  rel := fun i j hi hj => by
    have cp := pullback_cut e hc he
    by_cases hik : i < k <;> by_cases hjk : j < k
    · simpa [hik, hjk] using e.rel i j hi hj
    ·
      have hleft := (he.2 i hi).2 hik
      have hright : c ≤ f.f j := by have := hf.2 j hj; omega
      have h₁ := cp i j hik (by omega) hj
      have h₂ := hc _ _ hleft hright (f.bound j hj)
      simp [hik, hjk, h₁.1, h₂.1]
    ·
      have hleft := (he.2 j hj).2 hjk
      have hright : c ≤ f.f i := by have := hf.2 i hi; omega
      have h₁ := cp j i hjk (by omega) hi
      have h₂ := hc _ _ hleft hright (f.bound i hi)
      simp [hik, hjk, h₁.2, h₂.2]
    · simpa [hik, hjk] using f.rel i j hi hj

theorem splice_omits_left {p q : Pat} (e f : Emb p q) {c k l : Nat} (hc : Cut q c)
    (he : SplitAt e c k) (hf : SplitAt f c l) (hkl : l ≤ k)
    {j : Nat} (hj : Unused e j) (hleft : j < c) : Unused (splice e f hc he hf hkl) j := by
  refine ⟨hj.1, ?_⟩
  intro i hi h
  change (if i < k then e.f i else f.f i) = j at h
  by_cases hik : i < k
  · exact hj.2 i hi (by simpa [hik] using h)
  ·
    have hright : c ≤ f.f i := by have := hf.2 i hi; omega
    simp [hik] at h
    omega

theorem splice_omits_right {p q : Pat} (e f : Emb p q) {c k l : Nat} (hc : Cut q c)
    (he : SplitAt e c k) (hf : SplitAt f c l) (hkl : l ≤ k)
    {j : Nat} (hj : Unused f j) (hright : c ≤ j) : Unused (splice e f hc he hf hkl) j := by
  refine ⟨hj.1, ?_⟩
  intro i hi h
  change (if i < k then e.f i else f.f i) = j at h
  by_cases hik : i < k
  ·
    have hleft := (he.2 i hi).2 hik
    simp [hik] at h
    omega
  · exact hj.2 i hi (by simpa [hik] using h)

-- Enough omissions on either side of one cut connect every occurrence.
theorem connected_cut {p q : Pat} (hr : p.n+3 ≤ q.n) {c : Nat} (hc : Cut q c)
    (hL : forall e : Emb p q, Exists fun j => j < c ∧ Unused e j)
    (hR : forall e : Emb p q, Exists fun j => c ≤ j ∧ Unused e j) : Connected p q := by
  apply connected_of_occ hr
  intro e f
  obtain ⟨k, he⟩ := split_exists e c
  obtain ⟨l, hf⟩ := split_exists f c
  by_cases hkl : l ≤ k
  ·
    obtain ⟨j, hj, hje⟩ := hL e
    obtain ⟨i, hi, hif⟩ := hR f
    exact occ_trans hr (shared_unused hr hje (splice_omits_left e f hc he hf hkl hje hj))
      (shared_unused hr (splice_omits_right e f hc he hf hkl hif hi) hif)
  ·
    have h : k ≤ l := by omega
    obtain ⟨j, hj, hjf⟩ := hL f
    obtain ⟨i, hi, hie⟩ := hR e
    exact occ_symm (occ_trans hr (shared_unused hr hjf (splice_omits_left f e hc hf he h hjf hj))
      (shared_unused hr (splice_omits_right f e hc hf he h hie hi) hie))


-- Reverse-complement is an involution, including the irrelevant out-of-range indices.
def revIdx (n i : Nat) : Nat := if i < n then n-1-i else i

theorem revIdx_eq {n i : Nat} (hi : i < n) : revIdx n i = n-1-i := by simp [revIdx, hi]
theorem revIdx_bound {n i : Nat} (hi : i < n) : revIdx n i < n := by
  rw [revIdx_eq hi]; omega
@[simp] theorem revIdx_involutive (n i : Nat) : revIdx n (revIdx n i) = i := by
  by_cases hi : i < n
  · rw [revIdx_eq (revIdx_bound hi), revIdx_eq hi]; omega
  · simp [revIdx, hi]

theorem revIdx_anti {n i j : Nat} (h : i < j) (hj : j < n) : revIdx n j < revIdx n i := by
  rw [revIdx_eq hj, revIdx_eq (by omega : i < n)]; omega

def rev (p : Pat) : Pat := ⟨p.n, fun i j => p.lt (revIdx p.n j) (revIdx p.n i)⟩
@[simp] theorem rev_n (p : Pat) : (rev p).n = p.n := rfl
@[simp] theorem rev_rev (p : Pat) : rev (rev p) = p := by
  cases p
  simp [rev]

def revEmb {p q : Pat} (e : Emb p q) : Emb (rev p) (rev q) where
  f := fun i => revIdx q.n (e.f (revIdx p.n i))
  bound := fun _ hi => revIdx_bound (e.bound _ (revIdx_bound hi))
  strict := fun i j hij hj => by
    change j < p.n at hj
    have h := e.strict _ _ (revIdx_anti hij hj) (revIdx_bound (by omega : i < p.n))
    exact revIdx_anti h (e.bound _ (revIdx_bound (by omega : i < p.n)))
  rel := fun i j hi hj => by
    change p.lt (revIdx p.n j) (revIdx p.n i) ↔
      q.lt (revIdx q.n (revIdx q.n (e.f (revIdx p.n j))))
        (revIdx q.n (revIdx q.n (e.f (revIdx p.n i))))
    simp only [revIdx_involutive]
    exact e.rel _ _ (revIdx_bound hj) (revIdx_bound hi)

theorem rev_cut {p : Pat} {c : Nat} (hc : Cut p c) (hle : c ≤ p.n) : Cut (rev p) (p.n-c) := by
  intro i j hi hj hjn
  change p.lt (revIdx p.n j) (revIdx p.n i) ∧ Not (p.lt (revIdx p.n i) (revIdx p.n j))
  have hjp : j < p.n := hjn
  have hip : i < p.n := by omega
  apply hc
  · rw [revIdx_eq hjp]; omega
  · rw [revIdx_eq hip]; omega
  · exact revIdx_bound hip

theorem extreme_disjoint {p : Pat} {a z : Nat} (ha : First p a) (hz : First (rev p) z) : a+z ≤ p.n := by
  have hpa := ha.2.1
  have hcut := rev_cut ha.2.2.1 (by omega : a ≤ p.n)
  by_cases h : z ≤ p.n-a
  · omega
  · exact False.elim (hz.2.2.2 (p.n-a) (by omega) (by omega) hcut)

theorem rev_vertex {p q x : Pat} (h : Vertex p q x) : Vertex (rev p) (rev q) (rev x) := by
  obtain ⟨h1, h2, ⟨e⟩, ⟨f⟩⟩ := h
  exact ⟨h1, h2, ⟨revEmb e⟩, ⟨revEmb f⟩⟩

theorem rev_link {p q x y : Pat} (h : Link p q x y) : Link (rev p) (rev q) (rev x) (rev y) := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge (rev_vertex hx) (rev_vertex hy) (revEmb e)
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

theorem connected_rev {p q : Pat} (h : Connected p q) : Connected (rev p) (rev q) := by
  intro x y hx hy
  have hx1 := rev_vertex hx
  have hy1 := rev_vertex hy
  simp only [rev_rev] at hx1 hy1
  have hl := rev_link (h (rev x) (rev y) hx1 hy1)
  simpa only [rev_rev] using hl

theorem unused_rev {p q : Pat} (e : Emb p q) {j : Nat} (hj : Unused e j) :
    Unused (revEmb e) (revIdx q.n j) := by
  refine ⟨revIdx_bound hj.1, ?_⟩
  intro i hi heq
  change revIdx q.n (e.f (revIdx p.n i)) = revIdx q.n j at heq
  have h := congrArg (revIdx q.n) heq
  simp only [revIdx_involutive] at h
  exact hj.2 _ (revIdx_bound hi) h

theorem cover_rev_of_suffix {p q : Pat} (e : Emb p q) {w : Nat} (hw : w ≤ q.n)
    (hc : forall j, q.n-w ≤ j -> j < q.n -> Exists fun i => i < p.n ∧ e.f i = j) :
    forall j, j < w -> Exists fun i => i < (rev p).n ∧ (revEmb e).f i = j := by
  intro j hj
  have hjq : j < q.n := by omega
  have hleft : q.n-w ≤ revIdx q.n j := by rw [revIdx_eq hjq]; omega
  obtain ⟨i, hi, he⟩ := hc _ hleft (revIdx_bound hjq)
  refine ⟨revIdx p.n i, revIdx_bound hi, ?_⟩
  change revIdx q.n (e.f (revIdx p.n (revIdx p.n i))) = j
  simp only [revIdx_involutive, he]

theorem suffix_unused_of_reverse {p q : Pat} (e : Emb p q) {w : Nat} (hw : w ≤ q.n)
    {j : Nat} (hj : j < w) (hu : Unused (revEmb e) j) :
    q.n-w ≤ revIdx q.n j ∧ Unused e (revIdx q.n j) := by
  have hjq : j < q.n := by omega
  refine ⟨?_, revIdx_bound hjq, ?_⟩
  · rw [revIdx_eq hjq]; omega
  · intro i hi heq
    apply hu.2 (revIdx p.n i) (revIdx_bound hi)
    change revIdx q.n (e.f (revIdx p.n (revIdx p.n i))) = j
    simp only [revIdx_involutive, heq]

-- Reversing an erasure is the corresponding erasure of the reversal.
theorem skip_rev (n j i : Nat) (hj : j < n) (hi : i < n-1) :
    revIdx n (skip (revIdx n j) (revIdx (n-1) i)) = skip j i := by
  have hb := skip_bound (revIdx_bound hj) (revIdx_bound hi)
  rw [revIdx_eq hb, revIdx_eq hj, revIdx_eq hi]
  unfold skip
  by_cases hij : i < j
  · have h : Not (n-1-1-i < n-1-j) := by omega
    simp only [ite_eq_right h, ite_eq_left hij]; omega
  · have h : n-1-1-i < n-1-j := by omega
    simp only [ite_eq_left h, ite_eq_right hij]; omega

def eraseRevEmb (q : Pat) (j : Nat) (hj : j < q.n) :
    Emb (erase q j) (rev (erase (rev q) (revIdx q.n j))) where
  f := id
  bound := fun _ hi => hi
  strict := fun _ _ h _ => h
  rel := fun i k hi hk => by
    change q.lt (skip j i) (skip j k) ↔
      q.lt (revIdx q.n (skip (revIdx q.n j) (revIdx (q.n-1) i)))
        (revIdx q.n (skip (revIdx q.n j) (revIdx (q.n-1) k)))
    rw [skip_rev q.n j i hj hi, skip_rev q.n j k hj hk]

theorem occ_of_rev_occ {p q : Pat} (e f : Emb p q) (hr : p.n+3 ≤ q.n)
    (h : OccConnected (revEmb e) (revEmb f)) : OccConnected e f := by
  intro j k hj hk
  have rj := unused_rev e hj
  have rk := unused_rev f hk
  have hr1 : (rev p).n+3 ≤ (rev q).n := hr
  have hvj := rev_vertex (coatom_vertex (revEmb e) hr1 rj)
  have hvk := rev_vertex (coatom_vertex (revEmb f) hr1 rk)
  have hl := rev_link (h _ _ rj rk)
  simp only [rev_rev] at hvj hvk hl
  exact Link.trans (Link.edge (coatom_vertex e hr hj) hvj (eraseRevEmb q j hj.1))
    (Link.trans hl (Link.symm (Link.edge (coatom_vertex f hr hk) hvk (eraseRevEmb q k hk.1))))

-- If neither extreme matches, splice using omissions in the two disjoint extreme blocks.
theorem connected_no_matches {p q : Pat} {a b z w : Nat} (hp : First p a) (hq : First q b)
    (hpR : First (rev p) z) (hqR : First (rev q) w) (hr : p.n+3 ≤ q.n)
    (hL : Not (Match p q a b)) (hR : Not (Match (rev p) (rev q) z w)) : Connected p q := by
  apply connected_cut hr hq.2.2.1 (omitted_prefix hp hq hL)
  intro e
  obtain ⟨j, hj, hu⟩ := omitted_prefix hpR hqR hR (revEmb e)
  have hd := extreme_disjoint hq hqR
  obtain ⟨hl, hu1⟩ := suffix_unused_of_reverse e (by omega : w ≤ q.n) hj hu
  exact ⟨revIdx q.n j, by omega, hu1⟩


-- Tail deletion and prefix restoration.
def tail (p : Pat) (a : Nat) : Pat := ⟨p.n-a, fun i j => p.lt (a+i) (a+j)⟩
@[simp] theorem tail_n (p : Pat) (a : Nat) : (tail p a).n = p.n-a := rfl

def tailEmb {p q : Pat} (e : Emb p q) (a : Nat) (ha : a ≤ p.n) : Emb (tail p a) (tail q a) where
  f := fun i => e.f (a+i)-a
  bound := fun i hi => by
    change i < p.n-a at hi
    have hb := e.bound (a+i) (by omega)
    have hl := e.length_le
    change e.f (a+i)-a < q.n-a
    omega
  strict := fun i j hij hj => by
    change j < p.n-a at hj
    have h := e.strict (a+i) (a+j) (by omega) (by omega)
    have h1 := e.index_le (a+i) (by omega)
    omega
  rel := fun i j hi hj => by
    change i < p.n-a at hi
    change j < p.n-a at hj
    have h1 := e.index_le (a+i) (by omega)
    have h2 := e.index_le (a+j) (by omega)
    have hI : a+(e.f (a+i)-a) = e.f (a+i) := by omega
    have hJ : a+(e.f (a+j)-a) = e.f (a+j) := by omega
    change p.lt (a+i) (a+j) ↔ q.lt (a+(e.f (a+i)-a)) (a+(e.f (a+j)-a))
    rw [hI, hJ]
    exact e.rel _ _ (by omega) (by omega)

-- Combine equal prefixes and an arbitrary embedding of the remaining suffixes.
def glue {p q : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (e : Emb (tail p a) (tail q a)) : Emb p q where
  f := fun i => if i < a then i else a+e.f (i-a)
  bound := fun i hi => by
    by_cases h : i < a
    · simp [h]; omega
    · have hb := e.bound (i-a) (by change i-a < p.n-a; omega)
      change e.f (i-a) < q.n-a at hb
      simp [h]; omega
  strict := fun i j hij hj => by
    by_cases hi : i < a <;> by_cases hj1 : j < a
    · simpa [hi, hj1] using hij
    · simp [hi, hj1]; omega
    · omega
    · have h := e.strict (i-a) (j-a) (by omega) (by change j-a < p.n-a; omega)
      simp [hi, hj1]; omega
  rel := fun i j hi hj => by
    by_cases hi1 : i < a <;> by_cases hj1 : j < a
    · simpa [hi1, hj1] using hm.2 i j hi1 hj1
    · have h1 := cp i j hi1 (by omega) hj
      have hb := e.bound (j-a) (by change j-a < p.n-a; omega)
      change e.f (j-a) < q.n-a at hb
      have h2 := cq i (a+e.f (j-a)) hi1 (by omega) (by omega)
      simp [hi1, hj1, h1.1, h2.1]
    · have h1 := cp j i hj1 (by omega) hi
      have hb := e.bound (i-a) (by change i-a < p.n-a; omega)
      change e.f (i-a) < q.n-a at hb
      have h2 := cq j (a+e.f (i-a)) hj1 (by omega) (by omega)
      simp [hi1, hj1, h1.2, h2.2]
    · have h := e.rel (i-a) (j-a) (by change i-a < p.n-a; omega) (by change j-a < p.n-a; omega)
      have hI : a+(i-a) = i := by omega
      have hJ : a+(j-a) = j := by omega
      change p.lt (a+(i-a)) (a+(j-a)) ↔ q.lt (a+e.f (i-a)) (a+e.f (j-a)) at h
      rw [hI, hJ] at h
      simpa [hi1, hj1] using h

def join (p : Pat) (a : Nat) (x : Pat) : Pat :=
  ⟨a+x.n, fun i j => if i < a then if j < a then p.lt i j else True
    else if j < a then False else x.lt (i-a) (j-a)⟩
@[simp] theorem join_n (p : Pat) (a : Nat) (x : Pat) : (join p a x).n = a+x.n := rfl

theorem join_cut (p : Pat) (a : Nat) (x : Pat) : Cut (join p a x) a := by
  intro i j hi hj _
  have hnj : Not (j < a) := by omega
  have hni : Not (a <= i) := by omega
  simp [join, hi, hnj, hni]

theorem join_prefix (p : Pat) (a : Nat) (x : Pat) : Match p (join p a x) a a := by
  refine ⟨rfl, ?_⟩
  intro i j hi hj
  simp [join, hi, hj]

@[simp] theorem tail_join (p : Pat) (a : Nat) (x : Pat) : tail (join p a x) a = x := by
  cases x with
  | mk n r =>
    simp [tail, join, Nat.not_lt_of_ge (Nat.le_add_right a _)]

theorem match_trans {p q r : Pat} {a : Nat} (h1 : Match p q a a) (h2 : Match q r a a) : Match p r a a :=
  ⟨rfl, fun i j hi hj => (h1.2 i j hi hj).trans (h2.2 i j hi hj)⟩
theorem match_symm {p q : Pat} {a : Nat} (h : Match p q a a) : Match q p a a :=
  ⟨rfl, fun i j hi hj => (h.2 i j hi hj).symm⟩

def joinMap (p : Pat) (a : Nat) {x y : Pat} (e : Emb x y) : Emb (join p a x) (join p a y) :=
  glue (by simp) (by simp) (join_cut p a x) (join_cut p a y)
    (match_trans (match_symm (join_prefix p a x)) (join_prefix p a y)) (by simpa only [tail_join] using e)

def joinFrom {p : Pat} {a : Nat} {x : Pat} (hp : a ≤ p.n) (cp : Cut p a) (e : Emb (tail p a) x) : Emb p (join p a x) :=
  glue hp (by simp) cp (join_cut p a x) (join_prefix p a x) (by simpa only [tail_join] using e)

def joinTo {p q : Pat} {a : Nat} {x : Pat} (hq : a ≤ q.n) (cq : Cut q a) (hm : Match p q a a) (e : Emb x (tail q a)) :
    Emb (join p a x) q :=
  glue (by simp) hq (join_cut p a x) cq (match_trans (match_symm (join_prefix p a x)) hm)
    (by simpa only [tail_join] using e)

theorem join_vertex {p q x : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (hv : Vertex (tail p a) (tail q a) x) :
    Vertex p q (join p a x) := by
  obtain ⟨h1, h2, ⟨e⟩, ⟨f⟩⟩ := hv
  simp only [tail_n] at h1 h2
  exact ⟨by simp only [join_n]; omega, by simp only [join_n]; omega,
    ⟨joinFrom hp cp e⟩, ⟨joinTo hq cq hm f⟩⟩

theorem join_link {p q x y : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (h : Link (tail p a) (tail q a) x y) :
    Link p q (join p a x) (join p a y) := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge (join_vertex hp hq cp cq hm hx) (join_vertex hp hq cp cq hm hy) (joinMap p a e)
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

-- The embedding after replacement of the common first block.
def replacePrefix {p q : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (e : Emb p q) : Emb p q :=
  glue hp hq cp cq hm (tailEmb e a hp)

def FullPrefix {p q : Pat} (e : Emb p q) (a : Nat) : Prop := forall i, i < a -> e.f i = i

theorem replace_full {p q : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (e : Emb p q) : FullPrefix (replacePrefix hp hq cp cq hm e) a := by
  intro i hi
  simp [replacePrefix, glue, hi]

theorem replace_tail {p q : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (e : Emb p q) {i : Nat} (hi : a ≤ i) (hin : i < p.n) :
    (replacePrefix hp hq cp cq hm e).f i = e.f i := by
  have h := e.index_le i hin
  have hI : a+(i-a) = i := by omega
  simp [replacePrefix, glue, tailEmb, Nat.not_lt_of_ge hi, hI]
  omega

theorem replace_omits {p q : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (e : Emb p q) {j : Nat}
    (hj : a ≤ j) (hu : Unused e j) : Unused (replacePrefix hp hq cp cq hm e) j := by
  refine ⟨hu.1, ?_⟩
  intro i hi heq
  by_cases h : i < a
  · have hf := replace_full hp hq cp cq hm e i h
    omega
  · rw [replace_tail hp hq cp cq hm e (by omega) hi] at heq
    exact hu.2 i hi heq

theorem tail_unused {p q : Pat} (e : Emb p q) {a j : Nat} (ha : a ≤ p.n) (hj : a ≤ j)
    (hu : Unused e j) : Unused (tailEmb e a ha) (j-a) := by
  refine ⟨?_, ?_⟩
  · change j-a < q.n-a
    have := hu.1
    omega
  · intro i hi h
    change i < p.n-a at hi
    change e.f (a+i)-a = j-a at h
    have hI := e.index_le (a+i) (by omega)
    exact hu.2 (a+i) (by omega) (by omega)


theorem skip_ge (j i : Nat) : i ≤ skip j i := by unfold skip; split <;> omega

theorem skip_shift {a j i : Nat} (ha : a ≤ j) (hi : a ≤ i) :
    a+skip (j-a) (i-a) = skip j i := by
  unfold skip
  by_cases h : i < j
  · have h1 : i-a < j-a := by omega
    simp [h, h1]; omega
  · have h1 : Not (i-a < j-a) := by omega
    simp [h, h1]; omega

-- The coatom of a fully used prefix is exactly the lifted reduced coatom,
-- expressed as a length-preserving identity embedding between relational patterns.
def joinEraseEmb {p q : Pat} {a j : Nat} (ha : a ≤ q.n) (hj : a ≤ j) (hjn : j < q.n)
    (cq : Cut q a) (hm : Match p q a a) : Emb (join p a (erase (tail q a) (j-a))) (erase q j) where
  f := id
  bound := fun i hi => by
    change i < a+(q.n-a-1) at hi
    change i < q.n-1
    omega
  strict := fun _ _ h _ => h
  rel := fun i k hi hk => by
    change i < a+(q.n-a-1) at hi
    change k < a+(q.n-a-1) at hk
    have hbI := skip_bound hjn (by omega : i < q.n-1)
    have hbK := skip_bound hjn (by omega : k < q.n-1)
    change (if i < a then if k < a then p.lt i k else True
      else if k < a then False else q.lt (a+skip (j-a) (i-a)) (a+skip (j-a) (k-a)))
      ↔ q.lt (skip j i) (skip j k)
    by_cases hI : i < a <;> by_cases hK : k < a
    · have hsI : skip j i = i := by simp [skip, show i < j by omega]
      have hsK : skip j k = k := by simp [skip, show k < j by omega]
      simpa [hI, hK, hsI, hsK] using hm.2 i k hI hK
    · have hsI : skip j i = i := by simp [skip, show i < j by omega]
      have hg := skip_ge j k
      have h := cq i (skip j k) hI (by omega) hbK
      simp [hI, hK, hsI, h.1]
    · have hsK : skip j k = k := by simp [skip, show k < j by omega]
      have hg := skip_ge j i
      have h := cq k (skip j i) hK (by omega) hbI
      simp [hI, hK, hsK, h.2]
    · have h1 := skip_shift hj (by omega : a ≤ i)
      have h2 := skip_shift hj (by omega : a ≤ k)
      simp [hI, hK, h1, h2]

theorem full_prefix_connected {p q : Pat} {a : Nat} (hp : a ≤ p.n) (hq : a ≤ q.n)
    (cp : Cut p a) (cq : Cut q a) (hm : Match p q a a) (hr : p.n+3 ≤ q.n)
    (hc : Connected (tail p a) (tail q a)) (e f : Emb p q)
    (he : FullPrefix e a) (hf : FullPrefix f a) : OccConnected e f := by
  intro j k hj hk
  have hja : a ≤ j := by
    by_cases h : j < a
    · exact False.elim (hj.2 j (by omega) (he j h))
    · omega
  have hka : a ≤ k := by
    by_cases h : k < a
    · exact False.elim (hk.2 k (by omega) (hf k h))
    · omega
  have hrT : (tail p a).n+3 ≤ (tail q a).n := by simp only [tail_n]; omega
  have hjT := tail_unused e hp hja hj
  have hkT := tail_unused f hp hka hk
  have vj := coatom_vertex (tailEmb e a hp) hrT hjT
  have vk := coatom_vertex (tailEmb f a hp) hrT hkT
  have lj := join_vertex hp hq cp cq hm vj
  have lk := join_vertex hp hq cp cq hm vk
  have h := join_link hp hq cp cq hm (hc _ _ vj vk)
  exact Link.trans (Link.symm (Link.edge lj (coatom_vertex e hr hj) (joinEraseEmb hq hja hj.1 cq hm)))
    (Link.trans h (Link.edge lk (coatom_vertex f hr hk) (joinEraseEmb hq hka hk.1 cq hm)))

-- Common first block: connect every occurrence to its full-prefix replacement.
-- The sole obstruction to using a common omitted suffix position forces full
-- coverage of the last block, shared by the occurrence and its replacement.
theorem connected_match_left {p q : Pat} {a z w : Nat} (hp : First p a) (hq : First q a)
    (hpR : First (rev p) z) (hqR : First (rev q) w) (hr : p.n+3 ≤ q.n)
    (hm : Match p q a a) (hcL : Connected (tail p a) (tail q a))
    (hcR : Match (rev p) (rev q) z w -> Connected (tail (rev p) z) (tail (rev q) w)) : Connected p q := by
  classical
  have hp0 : a ≤ p.n := Nat.le_of_lt hp.2.1
  have hq0 : a ≤ q.n := Nat.le_of_lt hq.2.1
  let rep (e : Emb p q) := replacePrefix hp0 hq0 hp.2.2.1 hq.2.2.1 hm e
  have hrep : forall e, FullPrefix (rep e) a := fun e => replace_full hp0 hq0 hp.2.2.1 hq.2.2.1 hm e
  have bridge : forall e : Emb p q, OccConnected e (rep e) := by
    intro e
    by_cases h : Exists fun j => a ≤ j ∧ Unused e j
    · obtain ⟨j, hj, hu⟩ := h
      exact shared_unused hr hu (replace_omits hp0 hq0 hp.2.2.1 hq.2.2.1 hm e hj hu)
    · have hcov : forall j, a ≤ j -> j < q.n -> Exists fun i => i < p.n ∧ e.f i = j := by
        intro j hj hjn
        apply Classical.byContradiction
        intro hn
        exact h ⟨j, hj, hjn, fun i hi heq => hn ⟨i, hi, heq⟩⟩
      have hdisP := extreme_disjoint hp hpR
      have hdisQ := extreme_disjoint hq hqR
      have hcovR := cover_rev_of_suffix e (by omega : w ≤ q.n)
        (fun j hj hjn => hcov j (by omega) hjn)
      have hmR := match_of_cover hpR hqR (revEmb e) hcovR
      have hzw := hmR.1
      have hc := hcR hmR
      subst w
      have hFull : FullPrefix (revEmb e) z := fun i hi => ((revEmb e).cover_initial z hcovR i hi).2
      have hRepR : FullPrefix (revEmb (rep e)) z := by
        intro i hi
        have hzP := hpR.2.1
        change z < p.n at hzP
        have hin : i < p.n := by omega
        have hge : a ≤ revIdx p.n i := by rw [revIdx_eq hin]; omega
        change revIdx q.n ((rep e).f (revIdx p.n i)) = i
        rw [replace_tail hp0 hq0 hp.2.2.1 hq.2.2.1 hm e hge (revIdx_bound hin)]
        exact hFull i hi
      have hrR : (rev p).n+3 ≤ (rev q).n := hr
      apply occ_of_rev_occ e (rep e) hr
      exact full_prefix_connected (Nat.le_of_lt hpR.2.1) (Nat.le_of_lt hqR.2.1)
        hpR.2.2.1 hqR.2.2.1 hmR hrR hc (revEmb e) (revEmb (rep e)) hFull hRepR
  apply connected_of_occ hr
  intro e f
  exact occ_trans hr (bridge e) (occ_trans hr
    (full_prefix_connected hp0 hq0 hp.2.2.1 hq.2.2.1 hm hr hcL (rep e) (rep f) (hrep e) (hrep f))
    (occ_symm (bridge f)))

theorem connected_if_no_diminution {p q : Pat} {a b z w : Nat}
    (hp : First p a) (hq : First q b) (hpR : First (rev p) z) (hqR : First (rev q) w)
    (hr : p.n+3 ≤ q.n)
    (hL : Match p q a b -> Connected (tail p a) (tail q b))
    (hR : Match (rev p) (rev q) z w -> Connected (tail (rev p) z) (tail (rev q) w)) : Connected p q := by
  classical
  by_cases hmL : Match p q a b
  · have hc := hL hmL
    have hab := hmL.1
    subst b
    exact connected_match_left hp hq hpR hqR hr hmL hc hR
  · by_cases hmR : Match (rev p) (rev q) z w
    · have hc := hR hmR
      have hzw := hmR.1
      subst w
      have hrR : (rev p).n+3 ≤ (rev q).n := hr
      have hpRR : First (rev (rev p)) a := by simpa only [rev_rev] using hp
      have hqRR : First (rev (rev q)) b := by simpa only [rev_rev] using hq
      have hRR : Match (rev (rev p)) (rev (rev q)) a b ->
          Connected (tail (rev (rev p)) a) (tail (rev (rev q)) b) := by simpa only [rev_rev] using hL
      have h := connected_match_left hpR hqR hpRR hqRR hrR hmR hc hRR
      simpa only [rev_rev] using connected_rev h
    · exact connected_no_matches hp hq hpR hqR hr hmL hmR

/-- McNamara--Steingrimsson Q9.1: no restrictions on block lengths or shapes.
    First(rev p,z) encodes the final indecomposable direct-sum block of p;
    removing it is represented in reverse-complement coordinates. -/
theorem diminution {p q : Pat} {a b z w : Nat}
    (hp : First p a) (hq : First q b) (hpR : First (rev p) z) (hqR : First (rev q) w)
    (hr : p.n+3 ≤ q.n) (hdisc : Not (Connected p q)) :
    (Match p q a b ∧ Not (Connected (tail p a) (tail q b))) ∨
    (Match (rev p) (rev q) z w ∧ Not (Connected (tail (rev p) z) (tail (rev q) w))) := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hdisc
  apply connected_if_no_diminution hp hq hpR hqR hr
  · intro h
    apply Classical.byContradiction
    intro hc
    exact hn (Or.inl ⟨h, hc⟩)
  · intro h
    apply Classical.byContradiction
    intro hc
    exact hn (Or.inr ⟨h, hc⟩)


-- State the suffix alternative in the original (rather than reversed) coordinates.
def front (p : Pat) (a : Nat) : Pat := ⟨a, p.lt⟩
@[simp] theorem prefix_n (p : Pat) (a : Nat) : (front p a).n = a := rfl

def Last (p : Pat) (z : Nat) : Prop :=
  0 < z ∧ z < p.n ∧ Cut p (p.n-z) ∧ forall k, p.n-z < k -> k < p.n -> Not (Cut p k)

def LastMatch (p q : Pat) (z w : Nat) : Prop :=
  z = w ∧ forall i j, i < z -> j < z -> (p.lt (p.n-z+i) (p.n-z+j) ↔ q.lt (q.n-w+i) (q.n-w+j))

theorem first_rev_of_last {p : Pat} {z : Nat} (h : Last p z) : First (rev p) z := by
  have hz0 := h.1
  have hz1 := h.2.1
  have hc := rev_cut h.2.2.1 (by omega : p.n-z ≤ p.n)
  have he : p.n-(p.n-z) = z := by omega
  rw [he] at hc
  refine ⟨hz0, hz1, hc, ?_⟩
  intro k hk0 hkz hck
  have hc1 := rev_cut hck (by simp only [rev_n]; omega : k ≤ (rev p).n)
  simp only [rev_rev, rev_n] at hc1
  exact h.2.2.2 (p.n-k) (by omega) (by omega) hc1

theorem lastMatch_of_match_rev {p q : Pat} {z w : Nat} (hp : z ≤ p.n) (hq : w ≤ q.n)
    (h : Match (rev p) (rev q) z w) : LastMatch p q z w := by
  refine ⟨h.1, ?_⟩
  have he := h.1
  subst w
  intro i j hi hj
  have h1 := h.2 (z-1-j) (z-1-i) (by omega) (by omega)
  change p.lt (revIdx p.n (z-1-i)) (revIdx p.n (z-1-j)) ↔
    q.lt (revIdx q.n (z-1-i)) (revIdx q.n (z-1-j)) at h1
  rw [revIdx_eq (by omega : z-1-i < p.n), revIdx_eq (by omega : z-1-j < p.n),
    revIdx_eq (by omega : z-1-i < q.n), revIdx_eq (by omega : z-1-j < q.n)] at h1
  have hpi : p.n-1-(z-1-i) = p.n-z+i := by omega
  have hpj : p.n-1-(z-1-j) = p.n-z+j := by omega
  have hqi : q.n-1-(z-1-i) = q.n-z+i := by omega
  have hqj : q.n-1-(z-1-j) = q.n-z+j := by omega
  simpa only [hpi, hpj, hqi, hqj] using h1

-- The representations of a pattern may differ on irrelevant indices. Endpoint
-- replacement by equal-length mutually embeddable patterns preserves connectivity.
theorem vertex_congr {p q p1 q1 x : Pat} (hp : p.n = p1.n) (hq : q.n = q1.n)
    (ep : Emb p1 p) (eq : Emb q q1) (h : Vertex p q x) : Vertex p1 q1 x := by
  obtain ⟨h1,h2,⟨e⟩,⟨f⟩⟩ := h
  exact ⟨by omega, by omega, ⟨ep.comp e⟩, ⟨f.comp eq⟩⟩

theorem link_congr {p q p1 q1 x y : Pat} (hp : p.n = p1.n) (hq : q.n = q1.n)
    (ep : Emb p1 p) (eq : Emb q q1) (h : Link p q x y) : Link p1 q1 x y := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge (vertex_congr hp hq ep eq hx) (vertex_congr hp hq ep eq hy) e
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

theorem connected_congr {p q p1 q1 : Pat} (hp : p.n = p1.n) (hq : q.n = q1.n)
    (ep : Emb p1 p) (ep1 : Emb p p1) (eq : Emb q q1) (eq1 : Emb q1 q)
    (h : Connected p q) : Connected p1 q1 := by
  intro x y hx hy
  exact link_congr hp hq ep eq (h x y (vertex_congr hp.symm hq.symm ep1 eq1 hx) (vertex_congr hp.symm hq.symm ep1 eq1 hy))

theorem tail_rev_rel (p : Pat) {z i j : Nat} (hz : z ≤ p.n) (hi : i < p.n-z) (hj : j < p.n-z) :
    (tail (rev p) z).lt i j ↔ (rev (front p (p.n-z))).lt i j := by
  change p.lt (revIdx p.n (z+j)) (revIdx p.n (z+i)) ↔
    p.lt (revIdx (p.n-z) j) (revIdx (p.n-z) i)
  rw [revIdx_eq (by omega : z+j < p.n), revIdx_eq (by omega : z+i < p.n), revIdx_eq hj, revIdx_eq hi]
  have h1 : p.n-1-(z+j) = p.n-z-1-j := by omega
  have h2 : p.n-1-(z+i) = p.n-z-1-i := by omega
  rw [h1,h2]

def tailRevToPrefix (p : Pat) {z : Nat} (hz : z ≤ p.n) : Emb (tail (rev p) z) (rev (front p (p.n-z))) where
  f := id
  bound := fun _ h => h
  strict := fun _ _ h _ => h
  rel := fun _ _ hi hj => tail_rev_rel p hz hi hj

def prefixRevToTail (p : Pat) {z : Nat} (hz : z ≤ p.n) : Emb (rev (front p (p.n-z))) (tail (rev p) z) where
  f := id
  bound := fun _ h => h
  strict := fun _ _ h _ => h
  rel := fun _ _ hi hj => (tail_rev_rel p hz hi hj).symm

theorem connected_tail_rev_of_prefix {p q : Pat} {z w : Nat} (hz : z ≤ p.n) (hw : w ≤ q.n)
    (hc : Connected (front p (p.n-z)) (front q (q.n-w))) : Connected (tail (rev p) z) (tail (rev q) w) :=
  connected_congr (p := rev (front p (p.n-z))) (q := rev (front q (q.n-w)))
    (p1 := tail (rev p) z) (q1 := tail (rev q) w)
    rfl rfl (tailRevToPrefix p hz) (prefixRevToTail p hz)
    (prefixRevToTail q hw) (tailRevToPrefix q hw) (connected_rev hc)

/-- The source theorem in forward coordinates: the least proper cut specifies
    the first indecomposable factor; the greatest proper cut specifies the last. -/
theorem diminution_forward {p q : Pat} {a b z w : Nat}
    (hp : First p a) (hq : First q b) (hpR : Last p z) (hqR : Last q w)
    (hr : p.n+3 ≤ q.n) (hd : Not (Connected p q)) :
    (Match p q a b ∧ Not (Connected (tail p a) (tail q b))) ∨
    (LastMatch p q z w ∧ Not (Connected (front p (p.n-z)) (front q (q.n-w)))) := by
  obtain h | h := diminution hp hq (first_rev_of_last hpR) (first_rev_of_last hqR) hr hd
  · exact Or.inl h
  · have hz := Nat.le_of_lt hpR.2.1
    have hw := Nat.le_of_lt hqR.2.1
    exact Or.inr ⟨lastMatch_of_match_rev hz hw h.1, fun hc => h.2 (connected_tail_rev_of_prefix hz hw hc)⟩


/-! Faithfulness to classical permutation words. A finite word of distinct
integer values represents its standardization. The order is induced by strictly
increasing position embeddings preserving all pairwise comparisons. -/
structure Word where
  n : Nat
  value : Nat -> Int
  distinct : forall i j, i < n -> j < n -> value i = value j -> i = j

def Word.pat (w : Word) : Pat := ⟨w.n, fun i j => w.value i < w.value j⟩

def Word.front (w : Word) (k : Nat) (hk : k ≤ w.n) : Word where
  n := k
  value := w.value
  distinct := fun i j hi hj h => w.distinct i j (by omega) (by omega) h

def Word.tail (w : Word) (k : Nat) : Word where
  n := w.n-k
  value := fun i => w.value (k+i)
  distinct := fun i j hi hj h => by
    have he := w.distinct (k+i) (k+j) (by omega) (by omega) h
    omega

@[simp] theorem word_front_pat (w : Word) (k : Nat) (hk : k ≤ w.n) : (w.front k hk).pat = front w.pat k := rfl
@[simp] theorem word_tail_pat (w : Word) (k : Nat) : (w.tail k).pat = tail w.pat k := rfl

def WordVertex (p q x : Word) : Prop := Vertex p.pat q.pat x.pat

inductive WordLink (p q : Word) : Word -> Word -> Prop where
  | refl (x : Word) : WordLink p q x x
  | edge {x y : Word} : WordVertex p q x -> WordVertex p q y -> Emb x.pat y.pat -> WordLink p q x y
  | symm {x y : Word} : WordLink p q x y -> WordLink p q y x
  | trans {x y z : Word} : WordLink p q x y -> WordLink p q y z -> WordLink p q x z

def WordConnected (p q : Word) : Prop := forall x y, WordVertex p q x -> WordVertex p q y -> WordLink p q x y

def inducedWord {x : Pat} (q : Word) (e : Emb x q.pat) : Word where
  n := x.n
  value := fun i => q.value (e.f i)
  distinct := fun i j hi hj h => e.inj hi hj (q.distinct _ _ (e.bound i hi) (e.bound j hj) h)

def inducedForward {x : Pat} (q : Word) (e : Emb x q.pat) : Emb x (inducedWord q e).pat where
  f := id
  bound := fun _ h => h
  strict := fun _ _ h _ => h
  rel := fun i j hi hj => e.rel i j hi hj

def inducedBackward {x : Pat} (q : Word) (e : Emb x q.pat) : Emb (inducedWord q e).pat x where
  f := id
  bound := fun _ h => h
  strict := fun _ _ h _ => h
  rel := fun i j hi hj => (e.rel i j hi hj).symm

def emptyWord : Word := ⟨0, fun _ => 0, fun _ _ hi _ _ => by omega⟩

noncomputable def represent (q : Word) (x : Pat) : Word := by
  classical
  exact if h : Nonempty (Emb x q.pat) then inducedWord q (Classical.choice h) else emptyWord

theorem represent_spec (q : Word) (x : Pat) (h : Nonempty (Emb x q.pat)) :
    (represent q x).n = x.n ∧ Nonempty (Emb x (represent q x).pat) ∧ Nonempty (Emb (represent q x).pat x) := by
  classical
  simp only [represent, dite_eq_left h]
  exact ⟨rfl, ⟨inducedForward q (Classical.choice h)⟩, ⟨inducedBackward q (Classical.choice h)⟩⟩

theorem represent_vertex {p q : Word} {x : Pat} (h : Vertex p.pat q.pat x) : WordVertex p q (represent q x) := by
  obtain ⟨h1,h2,⟨e⟩,⟨f⟩⟩ := h
  obtain ⟨hn,⟨ef⟩,⟨eb⟩⟩ := represent_spec q x ⟨f⟩
  refine ⟨?_,?_,⟨e.comp ef⟩,⟨eb.comp f⟩⟩
  · change p.n < (represent q x).n
    change p.n < x.n at h1
    omega
  · change (represent q x).n < q.n
    change x.n < q.n at h2
    omega

theorem represent_link {p q : Word} {x y : Pat} (h : Link p.pat q.pat x y) :
    WordLink p q (represent q x) (represent q y) := by
  induction h with
  | refl x => exact WordLink.refl _
  | @edge x y hx hy e =>
    obtain ⟨_,_,⟨ex⟩⟩ := represent_spec q x hx.2.2.2
    obtain ⟨_,⟨ey⟩,_⟩ := represent_spec q y hy.2.2.2
    exact WordLink.edge (represent_vertex hx) (represent_vertex hy) ((ex.comp e).comp ey)
  | symm _ ih => exact WordLink.symm ih
  | trans _ _ ih1 ih2 => exact WordLink.trans ih1 ih2

theorem word_link_to_pat {p q x y : Word} (h : WordLink p q x y) : Link p.pat q.pat x.pat y.pat := by
  induction h with
  | refl x => exact Link.refl _
  | edge hx hy e => exact Link.edge hx hy e
  | symm _ ih => exact Link.symm ih
  | trans _ _ ih1 ih2 => exact Link.trans ih1 ih2

theorem word_connected_iff (p q : Word) : WordConnected p q ↔ Connected p.pat q.pat := by
  constructor
  · intro h x y hx hy
    obtain ⟨_,⟨ex⟩,_⟩ := represent_spec q x hx.2.2.2
    obtain ⟨_,⟨ey⟩,_⟩ := represent_spec q y hy.2.2.2
    have hvx := represent_vertex hx
    have hvy := represent_vertex hy
    exact Link.trans (Link.edge hx hvx ex)
      (Link.trans (word_link_to_pat (h _ _ hvx hvy)) (Link.symm (Link.edge hy hvy ey)))
  · intro h x y hx hy
    obtain ⟨_,⟨ex⟩,_⟩ := represent_spec q x.pat hx.2.2.2
    obtain ⟨_,⟨ey⟩,_⟩ := represent_spec q y.pat hy.2.2.2
    have hvx := represent_vertex hx
    have hvy := represent_vertex hy
    exact WordLink.trans (WordLink.edge hx hvx ex)
      (WordLink.trans (represent_link (h _ _ hx hy)) (WordLink.symm (WordLink.edge hy hvy ey)))

/-- The classical theorem, using arbitrary distinct integer words as
    representatives of standard permutations, with both reductions forward. -/
theorem word_diminution {p q : Word} {a b z w : Nat}
    (hp : First p.pat a) (hq : First q.pat b) (hpR : Last p.pat z) (hqR : Last q.pat w)
    (hr : p.n+3 ≤ q.n) (hd : Not (WordConnected p q)) :
    (Match p.pat q.pat a b ∧ Not (WordConnected (p.tail a) (q.tail b))) ∨
    (LastMatch p.pat q.pat z w ∧ Not (WordConnected (p.front (p.n-z) (by omega)) (q.front (q.n-w) (by omega)))) := by
  have hdP : Not (Connected p.pat q.pat) := fun hc => hd ((word_connected_iff p q).2 hc)
  obtain h | h := diminution_forward hp hq hpR hqR hr hdP
  · exact Or.inl ⟨h.1, fun hc => h.2 ((word_connected_iff _ _).1 hc)⟩
  · exact Or.inr ⟨h.1, fun hc => h.2 ((word_connected_iff _ _).1 hc)⟩

end Diminution

#print axioms Diminution.diminution
#print axioms Diminution.diminution_forward
#print axioms Diminution.word_diminution
