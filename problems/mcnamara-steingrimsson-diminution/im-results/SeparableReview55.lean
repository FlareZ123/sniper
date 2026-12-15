import Std

namespace SeparableReview55

/-- Finite word representation. Distinct entries give a classical permutation. -/
structure Word where
  n : Nat
  value : Nat → Int

/-- An occurrence is a strictly increasing, bounded comparison-preserving map. -/
structure Occ (p q : Word) where
  pos : Nat → Nat
  inc : ∀ i j, i < j → j < p.n → pos i < pos j
  bound : ∀ i, i < p.n → pos i < q.n
  cmp : ∀ i j, i < p.n → j < p.n → (p.value i < p.value j ↔ q.value (pos i) < q.value (pos j))

def Cut (p : Word) (c : Nat) : Prop :=
  ∀ i j, i < c → c ≤ j → j < p.n → p.value i < p.value j

def Indecomp (p : Word) : Prop := ∀ c, 0 < c → c < p.n → ¬ Cut p c

def Left {p q : Word} (e : Occ p q) (c : Nat) : Prop := ∀ i, i < p.n → e.pos i < c

def Right {p q : Word} (e : Occ p q) (c : Nat) : Prop := ∀ i, i < p.n → c ≤ e.pos i

def Omits {p q : Word} (e : Occ p q) (j : Nat) : Prop :=
  j < q.n ∧ ∀ i, i < p.n → e.pos i ≠ j

/-- Every increasing finite sequence has a unique initial-segment threshold at a cut. -/
theorem threshold (f : Nat → Nat) (m c : Nat)
    (hf : ∀ i j, i < j → j < m → f i < f j) :
    ∃ k, k ≤ m ∧ (∀ i, i < k → f i < c) ∧ (∀ i, k ≤ i → i < m → c ≤ f i) := by
  induction m with
  | zero => exact ⟨0, by omega, by omega, by omega⟩
  | succ m ih =>
    by_cases h : f m < c
    · refine ⟨m+1, by omega, ?_, by omega⟩
      intro i hi
      by_cases he : i = m
      · simpa [he] using h
      · have hh := hf i m (by omega) (by omega)
        omega
    · obtain ⟨k,hk,hL,hR⟩ := ih (fun i j hij hj => hf i j hij (by omega))
      refine ⟨k,by omega,hL,?_⟩
      intro i hki hi
      by_cases he : i = m
      · subst i
        omega
      · exact hR i hki (by omega)

/-- The critical literal base-case fact: an indecomposable bottom cannot straddle a sum cut. -/
theorem confinement {p q : Word} (e : Occ p q) (hp : Indecomp p) {c : Nat}
    (hq : Cut q c) : Left e c ∨ Right e c := by
  obtain ⟨k,hk,hL,hR⟩ := threshold e.pos p.n c e.inc
  by_cases hz : k = 0
  · right
    intro i hi
    exact hR i (by omega) hi
  by_cases he : k = p.n
  · left
    intro i hi
    exact hL i (by omega)
  exfalso
  apply hp k (by omega) (by omega)
  intro i j hi hj hjn
  exact (e.cmp i j (by omega) hjn).mpr (hq _ _ (hL i hi) (hR j hj hjn) (e.bound j hjn))

/-- Lower bound on the i-th selected position when all positions lie above a. -/
theorem index_bound {p q : Word} (e : Occ p q) (a : Nat)
    (ha : ∀ i, i < p.n → a ≤ e.pos i) (i : Nat) (hi : i < p.n) : a+i ≤ e.pos i := by
  induction i with
  | zero => simpa using ha 0 hi
  | succ i ih =>
    have h0 := ih (by omega)
    have h1 := e.inc i (i+1) (by omega) hi
    omega

/-- A nonempty occurrence in a half-open interval cannot be longer than the interval. -/
theorem interval_length {p q : Word} (e : Occ p q) (a b : Nat)
    (hp : 0 < p.n) (ha : ∀ i, i < p.n → a ≤ e.pos i)
    (hb : ∀ i, i < p.n → e.pos i < b) : a+p.n ≤ b := by
  have h0 := index_bound e a ha (p.n-1) (by omega)
  have h1 := hb (p.n-1) (by omega)
  omega

/-- A longer interval containing an occurrence has an omitted position. -/
theorem omitted_interval {p q : Word} (e : Occ p q) (a b : Nat)
    (ha : ∀ i, i < p.n → a ≤ e.pos i) (hb : b ≤ q.n) (hlong : a+p.n < b) :
    ∃ j, a ≤ j ∧ j < b ∧ Omits e j := by
  classical
  apply Classical.byContradiction
  intro hn
  have cover : ∀ j, a ≤ j → j < b → ∃ i, i < p.n ∧ e.pos i = j := by
    intro j hja hjb
    apply Classical.byContradiction
    intro he
    apply hn
    refine ⟨j,hja,hjb,by omega,?_⟩
    intro i hi heq
    exact he ⟨i,hi,heq⟩
  have forced : ∀ k, k ≤ p.n → k < p.n ∧ e.pos k = a+k := by
    intro k
    induction k with
    | zero =>
      intro _
      obtain ⟨i,hi,he⟩ := cover a (by omega) (by omega)
      have h := index_bound e a ha i hi
      have hi0 : i = 0 := by omega
      subst i
      exact ⟨hi,by omega⟩
    | succ k ih =>
      intro hk
      obtain ⟨hkn,hke⟩ := ih (by omega)
      obtain ⟨i,hi,he⟩ := cover (a+k+1) (by omega) (by omega)
      have h := index_bound e a ha i hi
      have hki : k < i := by
        apply Classical.byContradiction
        intro hni
        by_cases heq : i = k
        · subst i
          omega
        · have hs := e.inc i k (by omega) hkn
          omega
      have hie : i = k+1 := by omega
      subst i
      exact ⟨hi,by omega⟩
  exact (Nat.lt_irrefl p.n) (forced p.n (by omega)).1

/-- At the rank-three-or-higher interval level, common omitted positions imply
    membership in the same component. This relation takes the transitive closure
    of just these sufficient connections; it need not assert their necessity. -/
inductive Connected {p q : Word} : Occ p q → Occ p q → Prop
  | edge {e f} (j : Nat) : Omits e j → Omits f j → Connected e f
  | trans {e f g} : Connected e f → Connected f g → Connected e g

def AllConnected (p q : Word) : Prop := ∀ e f : Occ p q, Connected e f

theorem same_left {p q : Word} {e f : Occ p q} {c : Nat} (hc : c < q.n)
    (he : Left e c) (hf : Left f c) : Connected e f := by
  refine Connected.edge c ⟨hc,?_⟩ ⟨hc,?_⟩
  · intro i hi; have h := he i hi; omega
  · intro i hi; have h := hf i hi; omega

theorem same_right {p q : Word} {e f : Occ p q} {c : Nat} (hc : 0 < c) (hcn : c < q.n)
    (he : Right e c) (hf : Right f c) : Connected e f := by
  refine Connected.edge 0 ⟨by omega,?_⟩ ⟨by omega,?_⟩
  · intro i hi; have h := he i hi; omega
  · intro i hi; have h := hf i hi; omega

theorem symmetric {p q : Word} {e f : Occ p q} (h : Connected e f) : Connected f e := by
  induction h with
  | edge j he hf => exact Connected.edge j hf he
  | trans _ _ h1 h2 => exact Connected.trans h2 h1

/-- If the left side has an occupied occurrence missing a left position,
    it connects every occurrence, even occurrences on the opposite side. -/
theorem bridge_left {p q : Word} (hp : Indecomp p) {c : Nat} (hc : c < q.n)
    (hq : Cut q c) {a : Occ p q} (ha : Left a c) {j : Nat} (hj : j < c)
    (ho : Omits a j) : AllConnected p q := by
  have reaches : ∀ e : Occ p q, Connected a e := by
    intro e
    rcases confinement e hp hq with h | h
    · exact same_left hc ha h
    · refine Connected.edge j ho ⟨by omega,?_⟩
      intro i hi; have hh := h i hi; omega
  intro e f
  exact Connected.trans (symmetric (reaches e)) (reaches f)

/-- Symmetric bridge for an occupied right side with an omitted right position. -/
theorem bridge_right {p q : Word} (hp : Indecomp p) {c : Nat} (hc : 0 < c)
    (hcn : c < q.n) (hq : Cut q c) {a : Occ p q} (ha : Right a c) {j : Nat}
    (hj : c ≤ j) (ho : Omits a j) : AllConnected p q := by
  have reaches : ∀ e : Occ p q, Connected a e := by
    intro e
    rcases confinement e hp hq with h | h
    · refine Connected.edge j ho ⟨ho.1,?_⟩
      intro i hi; have hh := h i hi; omega
    · exact same_right hc hcn ha h
  intro e f
  exact Connected.trans (symmetric (reaches e)) (reaches f)

/-- A disconnected omission graph for an indecomposable bottom at a proper sum
    cut forces the two sides both to have the exact length of the bottom and
    both to contain it. In particular this applies whenever the original open
    interval is disconnected (rank >= 3), by the common-omission argument. -/
theorem exceptional_cut {p q : Word} (hp0 : 0 < p.n) (hp : Indecomp p)
    {c : Nat} (hc : 0 < c) (hcn : c < q.n) (hq : Cut q c)
    (hdisc : ¬ AllConnected p q) :
    c = p.n ∧ q.n = 2*p.n ∧ (∃ e : Occ p q, Left e c) ∧ (∃ e : Occ p q, Right e c) := by
  classical
  have hexL : ∃ e : Occ p q, Left e c := by
    apply Classical.byContradiction
    intro hn
    apply hdisc
    intro e f
    have he := (confinement e hp hq).resolve_left (fun h => hn ⟨e,h⟩)
    have hf := (confinement f hp hq).resolve_left (fun h => hn ⟨f,h⟩)
    exact same_right hc hcn he hf
  have hexR : ∃ e : Occ p q, Right e c := by
    apply Classical.byContradiction
    intro hn
    apply hdisc
    intro e f
    have he := (confinement e hp hq).resolve_right (fun h => hn ⟨e,h⟩)
    have hf := (confinement f hp hq).resolve_right (fun h => hn ⟨f,h⟩)
    exact same_left hcn he hf
  obtain ⟨e,he⟩ := hexL
  obtain ⟨f,hf⟩ := hexR
  have hl := interval_length e 0 c hp0 (by omega) he
  have hr := interval_length f c q.n hp0 hf f.bound
  have hle : c ≤ p.n := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨j,_,hj,ho⟩ := omitted_interval e 0 c (by omega) (by omega) (by omega)
    exact hdisc (bridge_left hp hcn hq he hj ho)
  have hre : q.n ≤ c+p.n := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨j,hj,_,ho⟩ := omitted_interval f c q.n hf (by omega) (by omega)
    exact hdisc (bridge_right hp hc hcn hq hf hj ho)
  exact ⟨by omega,by omega,⟨e,he⟩,⟨f,hf⟩⟩

#print axioms confinement
#print axioms omitted_interval
#print axioms exceptional_cut

end SeparableReview55
