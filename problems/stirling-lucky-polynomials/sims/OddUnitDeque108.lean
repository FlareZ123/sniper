import Std

namespace OddUnitDeque108

/-- The projected positive or zero even interval of an event. -/
structure Event where
  start : Nat
  stop : Nat
  time : Nat
  inherited : Bool
  deriving DecidableEq

def covers (i : Event) (x : Nat) : Prop := i.start ≤ x ∧ x < i.stop

/-- At each event endpoint there is no still-pending crossing interval.
    A normal positive event has only itself crossing its start.
    An inherited singleton blocks every lower label until its deletion. -/
structure Valid (xs : List Event) (n : Nat) : Prop where
  bounds : ∀ i ∈ xs, i.start < n ∧ i.start ≤ i.stop
  starts : ∀ i ∈ xs, ∀ j ∈ xs, i.start = j.start → i = j
  stops : ∀ i ∈ xs, ∀ j ∈ xs, i.stop = j.stop → i = j
  times : ∀ i ∈ xs, ∀ j ∈ xs, i.time = j.time → i = j
  endpoint : ∀ i ∈ xs, ∀ j ∈ xs, i.time ≤ j.time → ¬ covers j i.stop
  normal : ∀ i ∈ xs, i.inherited = false → i.start < i.stop →
    ∀ j ∈ xs, i.time ≤ j.time → covers j i.start → j = i
  blocker : ∀ i ∈ xs, ∀ j ∈ xs, j.inherited = true → i.start < j.start → j.time < i.time

/-- The chronological/carry rules imply a mixed LIFO/FIFO endpoint priority. -/
theorem pair_priority {xs n i j} (h : Valid xs n) (hi : i ∈ xs) (hj : j ∈ xs)
    (hs : i.start < j.start) (ho : j.start < i.stop) (hp : j.start < j.stop) :
    if j.inherited then i.stop < j.stop else j.stop < i.stop := by
  have hn : i ≠ j := by intro e; subst j; omega
  have hne : i.stop ≠ j.stop := fun e => hn (h.stops i hi j hj e)
  cases he : j.inherited with
  | false =>
    simp
    have ht : i.time < j.time := by
      apply Classical.byContradiction
      intro hnlt
      have hc : covers i j.start := by unfold covers; omega
      exact hn (h.normal j hj he hp i hi (by omega) hc)
    apply Classical.byContradiction
    intro hnlt
    have hc : covers j i.stop := by unfold covers; omega
    exact h.endpoint i hi j hj (by omega) hc
  | true =>
    simp
    have ht := h.blocker i hi j hj he hs
    apply Classical.byContradiction
    intro hnlt
    have hc : covers i j.stop := by unfold covers; omega
    exact h.endpoint j hj i hi (by omega) hc

/-- Before an inherited exterior deletion, every earlier even event is also inherited exterior. -/
theorem special_exterior_prefix {xs n i j} (h : Valid xs n) (hi : i ∈ xs) (hj : j ∈ xs)
    (hs : j.inherited = true) (he : n ≤ j.stop) (ht : i.time < j.time) :
    i.inherited = true ∧ n ≤ i.stop := by
  have hne : i ≠ j := by intro e; subst j; omega
  have hstart : j.start < i.start := by
    have hdistinct : i.start ≠ j.start := fun e => hne (h.starts i hi j hj e)
    apply Classical.byContradiction
    intro hnlt
    have hbad := h.blocker i hi j hj hs (by omega)
    omega
  have hbi := h.bounds i hi
  have hpos : i.start < i.stop := by
    apply Classical.byContradiction
    intro hnlt
    have hc : covers j i.stop := by unfold covers; omega
    exact h.endpoint i hi j hj (by omega) hc
  have hin : i.inherited = true := by
    cases hh : i.inherited with
    | true => rfl
    | false =>
      have hc : covers j i.start := by unfold covers; omega
      have hbad := h.normal i hi hh hpos j hj (by omega) hc
      exact False.elim (hne hbad.symm)
  refine ⟨hin, ?_⟩
  apply Classical.byContradiction
  intro hnlt
  have hc : covers j i.stop := by unfold covers; omega
  exact h.endpoint i hi j hj (by omega) hc

/-- After stripping the inherited exterior prefix, every remaining inherited interval
    ends weakly before every exterior normal start. This also handles inherited zeros. -/
theorem inherited_left_of_exterior {xs n i j} (h : Valid xs n) (hi : i ∈ xs) (hj : j ∈ xs)
    (hs : i.inherited = true) (he : i.stop < n) (hn : j.inherited = false) (hjext : n ≤ j.stop) :
    i.stop ≤ j.start := by
  have hbi := h.bounds i hi
  have hbj := h.bounds j hj
  have hd : i ≠ j := by intro e; subst j; simp [hs] at hn
  have hne : i.start ≠ j.start := fun e => hd (h.starts i hi j hj e)
  have hslt : i.start < j.start := by
    apply Classical.byContradiction
    intro hnlt
    have ht := h.blocker j hj i hi hs (by omega)
    have hc : covers j i.stop := by unfold covers; omega
    exact h.endpoint i hi j hj (by omega) hc
  apply Classical.byContradiction
  intro hnle
  have hc : covers i j.start := by unfold covers; omega
  have ht : i.time < j.time := by
    apply Classical.byContradiction
    intro hnlt
    exact hd (h.normal j hj hn (by omega) i hi (by omega) hc)
  have hc2 : covers j i.stop := by unfold covers; omega
  exact h.endpoint i hi j hj (by omega) hc2

/-- Terminal carry-level sets order the possible starts uniformly across histories. -/
theorem suffix_start_order (Q : Nat → Nat) {i k a b n : Nat}
    (hik : i < k) (ha : a < n) (_hb : b < n) (hQa : Q a = i)
    (hQb : ∀ x, b ≤ x → x < n → k ≤ Q x) : a < b := by
  apply Classical.byContradiction
  intro h
  have hh := hQb a (by omega) ha
  omega

theorem exterior_length_order {a b e f : Nat} (hab : a < b) (hef : f < e) (hbf : b < f) :
    f-b < e-a := by omega

/-- Endpoint owners of positive intervals are unique once the positive starts,
    endpoints and normal/inherited tags are given and the pair-priority rule holds.
    Induction over the endpoints formalizes the deque matching uniqueness. -/
theorem unique_owners (A E : Nat → Prop) (s : Nat → Bool) (F G : Nat → Nat)
    (hFstart : ∀ b, E b → A (F b) ∧ F b < b)
    (hGstart : ∀ b, E b → A (G b) ∧ G b < b)
    (hFinj : ∀ b c, E b → E c → F b = F c → b = c)
    (hGinj : ∀ b c, E b → E c → G b = G c → b = c)
    (hFsurj : ∀ a, A a → ∃ b, E b ∧ F b = a)
    (hGsurj : ∀ a, A a → ∃ b, E b ∧ G b = a)
    (hFprio : ∀ b c, E b → E c → F b < F c → F c < b →
       if s (F c) then b < c else c < b)
    (hGprio : ∀ b c, E b → E c → G b < G c → G c < b →
       if s (G c) then b < c else c < b) : ∀ b, E b → F b = G b := by
  intro b
  induction b using Nat.strongRecOn with
  | ind b ih =>
    intro hb
    apply Classical.byContradiction
    intro hneq
    obtain ⟨c,hc,hFc⟩ := hFsurj (G b) (hGstart b hb).1
    obtain ⟨d,hd,hGd⟩ := hGsurj (F b) (hFstart b hb).1
    have hcb : b < c := by
      apply Classical.byContradiction
      intro h
      have hle : c ≤ b := by omega
      rcases Nat.lt_or_eq_of_le hle with hlt|heq
      · have hh := ih c hlt hc
        have eq := hGinj c b hc hb (by omega)
        omega
      · subst c; exact hneq hFc
    have hdb : b < d := by
      apply Classical.byContradiction
      intro h
      have hle : d ≤ b := by omega
      rcases Nat.lt_or_eq_of_le hle with hlt|heq
      · have hh := ih d hlt hd
        have eq := hFinj d b hd hb (by omega)
        omega
      · subst d; exact hneq hGd.symm
    have hf := (hFstart b hb).2
    have hg := (hGstart b hb).2
    rcases Nat.lt_or_gt_of_ne hneq with hlt|hgt
    · have p := hFprio b c hb hc (by omega) (by omega)
      have q := hGprio d b hd hb (by omega) (by omega)
      rw [hFc] at p
      cases hs : s (G b) <;> simp [hs] at p q <;> omega
    · have p := hFprio c b hc hb (by omega) (by omega)
      have q := hGprio b d hb hd (by omega) (by omega)
      rw [hGd] at q
      cases hs : s (F b) <;> simp [hs] at p q <;> omega

#print axioms pair_priority
#print axioms special_exterior_prefix
#print axioms inherited_left_of_exterior
#print axioms suffix_start_order
#print axioms exterior_length_order
#print axioms unique_owners
end OddUnitDeque108
