import Std

namespace NaplesFixedLucky6

/-- Occupied intervals are closed; valid states have a nonempty gap. -/
structure Two where
  l : Nat
  a : Nat
  b : Nat
  r : Nat
  deriving DecidableEq, Repr

def valid (n : Nat) (s : Two) : Prop :=
  s.l ≤ s.a ∧ s.a + 1 < s.b ∧ s.b ≤ s.r ∧ s.r < n

def left (s : Two) (p : Nat) : Prop := s.l ≤ p ∧ p ≤ s.a

def right (s : Two) (p : Nat) : Prop := s.b ≤ p ∧ p ≤ s.r

def occupied (s : Two) (p : Nat) : Prop := left s p ∨ right s p

def sync (s t : Two) : Prop :=
  ∃ d : Nat, 0 < d ∧ t.l = s.l + d ∧ t.a = s.a + d ∧ t.b = s.b ∧ t.r = s.r

def merged (s : Two) : Prop := s.a + 1 = s.b

/-- Literal nearest free deletion at an occupied preference in a two-component
state. `goRight = true` means the rightward direction. The final inward move
may produce two adjacent intervals, flagged by `merged`. Free preferences
and absent exterior choices are killed. -/
def step (n : Nat) (s : Two) (p : Nat) (goRight : Bool) : Option Two :=
  if s.l ≤ p ∧ p ≤ s.a then
    if goRight then some { s with a := s.a + 1 }
    else if 0 < s.l then some { s with l := s.l - 1 } else none
  else if s.b ≤ p ∧ p ≤ s.r then
    if goRight then
      if s.r + 1 < n then some { s with r := s.r + 1 } else none
    else some { s with b := s.b - 1 }
  else none

/-- The selected hole is literally the nearest free site in the chosen
strict direction from the occupied preference. -/
def nearest (n : Nat) (s : Two) (p q : Nat) (dir : Bool) : Prop :=
  occupied s p ∧ q < n ∧ ¬occupied s q ∧
  if dir then p < q ∧ ∀ z, p < z → z < q → occupied s z
  else q < p ∧ ∀ z, q < z → z < p → occupied s z

theorem step_literal {n : Nat} {s u : Two} {p : Nat} {dir : Bool}
    (hs : valid n s) (h : step n s p dir = some u) :
    ∃ q, nearest n s p q dir ∧
      ∀ x, occupied u x ↔ occupied s x ∨ x = q := by
  rcases hs with ⟨hl, hg, hr, hn⟩
  by_cases hp : left s p
  · unfold left at hp
    cases dir
    · simp [step, hp] at h
      obtain ⟨hpos, hu⟩ := h
      subst u
      refine ⟨s.l-1, ?_, ?_⟩
      · simp only [nearest, Bool.false_eq_true, ite_false, occupied, left, right]
        refine ⟨Or.inl hp, by omega, by omega, by omega, ?_⟩
        intro z h1 h2
        exact Or.inl (by omega)
      · intro x
        simp only [occupied, left, right]
        omega
    · simp [step, hp] at h
      subst u
      refine ⟨s.a+1, ?_, ?_⟩
      · simp only [nearest, ite_true, occupied, left, right]
        refine ⟨Or.inl hp, by omega, by omega, by omega, ?_⟩
        intro z h1 h2
        exact Or.inl (by omega)
      · intro x
        simp only [occupied, left, right]
        omega
  · by_cases hq : right s p
    · unfold left at hp
      unfold right at hq
      cases dir
      · simp [step, hp, hq] at h
        subst u
        refine ⟨s.b-1, ?_, ?_⟩
        · simp only [nearest, Bool.false_eq_true, ite_false, occupied, left, right]
          refine ⟨Or.inr hq, by omega, by omega, by omega, ?_⟩
          intro z h1 h2
          exact Or.inr (by omega)
        · intro x
          simp only [occupied, left, right]
          omega
      · simp [step, hp, hq] at h
        obtain ⟨hpos, hu⟩ := h
        subst u
        refine ⟨s.r+1, ?_, ?_⟩
        · simp only [nearest, ite_true, occupied, left, right]
          refine ⟨Or.inr hq, by omega, by omega, by omega, ?_⟩
          intro z h1 h2
          exact Or.inr (by omega)
        · intro x
          simp only [occupied, left, right]
          omega
    · unfold left at hp
      unfold right at hq
      simp [step, hp, hq] at h

theorem nearest_unique {n : Nat} {s : Two} {p q z : Nat} {dir : Bool}
    (hq : nearest n s p q dir) (hz : nearest n s p z dir) : q = z := by
  cases dir
  · simp only [nearest, Bool.false_eq_true, ite_false] at hq hz
    rcases hq with ⟨hp, hqn, hqfree, hq1, hq2⟩
    rcases hz with ⟨_, hzn, hzfree, hz1, hz2⟩
    rcases Nat.lt_trichotomy q z with h | h | h
    · exact False.elim (hzfree (hq2 z h hz1))
    · exact h
    · exact False.elim (hqfree (hz2 q h hq1))
  · simp only [nearest, ite_true] at hq hz
    rcases hq with ⟨hp, hqn, hqfree, hq1, hq2⟩
    rcases hz with ⟨_, hzn, hzfree, hz1, hz2⟩
    rcases Nat.lt_trichotomy q z with h | h | h
    · exact False.elim (hqfree (hz2 q hq1 h))
    · exact h
    · exact False.elim (hzfree (hq2 z hz1 h))

theorem step_complete {n : Nat} {s : Two} {p q : Nat} {dir : Bool}
    (hs : valid n s) (hq : nearest n s p q dir) : ∃ u, step n s p dir = some u := by
  rcases hs with ⟨hl, hg, hr, hn⟩
  by_cases hp : left s p
  · unfold left at hp
    cases dir
    · simp only [nearest, Bool.false_eq_true, ite_false, occupied, left, right] at hq
      have hpos : 0 < s.l := by
        by_cases h : 0 < s.l
        · exact h
        · rcases hq with ⟨_, _, hfree, hlt, _⟩
          exact False.elim (hfree (Or.inl (by omega)))
      simp [step, hp, hpos]
    · simp [step, hp]
  · have hpR : right s p := by
      have hocc : occupied s p := hq.1
      exact hocc.resolve_left hp
    unfold left at hp
    unfold right at hpR
    cases dir
    · simp [step, hp, hpR]
    · simp only [nearest, ite_true, occupied, left, right] at hq
      have hpos : s.r+1 < n := by
        by_cases h : s.r+1 < n
        · exact h
        · rcases hq with ⟨_, hqn, hfree, hlt, _⟩
          exact False.elim (hfree (Or.inr (by omega)))
      simp [step, hp, hpR, hpos]

theorem occupied_same_component {n : Nat} {s t : Two} {p : Nat}
    (hs : valid n s) (ht : valid n t) (h : sync s t)
    (hps : occupied s p) (hpt : occupied t p) : left s p ↔ left t p := by
  rcases h with ⟨d, hd, hl, ha, hb, hr⟩
  rcases hs with ⟨hs1, hs2, hs3, hs4⟩
  rcases ht with ⟨ht1, ht2, ht3, ht4⟩
  unfold occupied left right at *
  omega

theorem step_occupied {n : Nat} {s u : Two} {p : Nat} {d : Bool}
    (h : step n s p d = some u) : occupied s p := by
  unfold step at h
  unfold occupied left right
  split at h <;> rename_i hp
  · exact Or.inl hp
  · split at h <;> rename_i hq
    · exact Or.inr hq
    · contradiction

theorem step_sync {n : Nat} {s t u v : Two} {p : Nat} {dir : Bool}
    (hs : valid n s) (ht : valid n t) (h : sync s t)
    (hu : step n s p dir = some u) (hv : step n t p dir = some v) : sync u v := by
  have hps := step_occupied hu
  have hpt := step_occupied hv
  have heq := occupied_same_component hs ht h hps hpt
  rcases h with ⟨d, hd, hl, ha, hb, hr⟩
  by_cases hp : left s p
  · have hq : left t p := heq.mp hp
    unfold left at hp hq
    cases dir
    · simp [step, hp, hq] at hu hv
      obtain ⟨hls, hu⟩ := hu
      obtain ⟨hlt, hv⟩ := hv
      subst u; subst v
      exact ⟨d, hd, by simp; omega, by simp; omega, by simp; omega, by simp; omega⟩
    · simp [step, hp, hq] at hu hv
      subst u; subst v
      exact ⟨d, hd, by simp; omega, by simp; omega, by simp; omega, by simp; omega⟩
  · have hq : ¬ left t p := fun hq => hp (heq.mpr hq)
    have hpR : right s p := hps.resolve_left hp
    have hqR : right t p := hpt.resolve_left hq
    unfold left at hp hq
    unfold right at hpR hqR
    cases dir
    · simp [step, hp, hq, hpR, hqR] at hu hv
      subst u; subst v
      exact ⟨d, hd, by simp; omega, by simp; omega, by simp; omega, by simp; omega⟩
    · simp [step, hp, hq, hpR, hqR] at hu hv
      obtain ⟨hrs, hu⟩ := hu
      obtain ⟨hrt, hv⟩ := hv
      subst u; subst v
      exact ⟨d, hd, by simp; omega, by simp; omega, by simp; omega, by simp; omega⟩

theorem no_simultaneous_merge {s t : Two} (h : sync s t) : ¬ (merged s ∧ merged t) := by
  rcases h with ⟨d, hd, hl, ha, hb, hr⟩
  unfold merged
  omega

/-- `FirstMerge n s xs k` says that all earlier steps are valid nonlucky
moves, and the first merger occurs at the zero-based index k of xs. -/
inductive FirstMerge (n : Nat) : Two → List (Nat × Bool) → Nat → Prop where
  | here {s u : Two} {p : Nat} {d : Bool} {xs : List (Nat × Bool)} :
      valid n s → step n s p d = some u → merged u → FirstMerge n s ((p,d)::xs) 0
  | later {s u : Two} {p : Nat} {d : Bool} {xs : List (Nat × Bool)} {k : Nat} :
      valid n s → step n s p d = some u → FirstMerge n u xs k →
      FirstMerge n s ((p,d)::xs) (k+1)

theorem first_merge_injective {n : Nat} {s t : Two} {xs : List (Nat × Bool)} {k : Nat}
    (h : sync s t) (hs : FirstMerge n s xs k) : ¬ FirstMerge n t xs k := by
  induction hs generalizing t with
  | here hvalid hstep hmerge =>
    intro ht
    cases ht with
    | here hvalid' hstep' hmerge' =>
      exact no_simultaneous_merge (step_sync hvalid hvalid' h hstep hstep') ⟨hmerge,hmerge'⟩
  | later hvalid hstep hrest ih =>
    intro ht
    cases ht with
    | later hvalid' hstep' hrest' =>
      exact ih (step_sync hvalid hvalid' h hstep hstep') hrest'

/-- A right birth at p outside one occupied interval must be a new record.
The size of its new inner gap is bounded by the record jump. -/
theorem birth_jump {p oldMax oldRight gap : Nat}
    (hmax : oldMax ≤ oldRight) (hg : p = oldRight + gap + 1) :
    oldMax + gap + 1 ≤ p := by omega

/-- If the occupied interval has n-(m+1) sites, then a right birth lies
among the rightmost m+1 sites, using zero-based street coordinates. -/
theorem birth_near_end {n m l r p : Nat}
    (hlen : r + m + 2 = n + l) (hp : r < p) : n ≤ p + m + 1 := by omega

/-- Exact packing inequality for candidate record sites after scaling by 8. -/
theorem scaled_record_spacing (f : Nat → Nat) (M k : Nat)
    (hstep : ∀ j, j < k → 8 * f j + M ≤ 8 * f (j+1)) :
    8 * f 0 + k * M ≤ 8 * f k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := ih (fun j hj => hstep j (by omega))
    have h2 := hstep k (by omega)
    calc
      8 * f 0 + (k+1) * M = (8 * f 0 + k * M) + M := by
        simp [Nat.add_mul, Nat.add_assoc]
      _ ≤ 8 * f k + M := Nat.add_le_add_right h1 M
      _ ≤ 8 * f (k+1) := h2

theorem at_most_seventeen_records (f : Nat → Nat) (M k : Nat)
    (hM : 0 < M)
    (hstep : ∀ j, j < k → 8 * f j + M ≤ 8 * f (j+1))
    (hspan : f k ≤ f 0 + 2*M) : k ≤ 16 := by
  have h := scaled_record_spacing f M k hstep
  have hmul : k*M ≤ 16*M := by omega
  exact Nat.le_of_mul_le_mul_right hmul hM

/-- Double all means to keep the deterministic strong/weak birth thresholds
in integer arithmetic. A weak candidate can have a large gap only by a
large deviation from its mean side count. -/
theorem weak_large_deviation (m g meanGap2 : Int)
    (hlarge : m < 8*g) (hweak : 8*meanGap2 < m) :
    m < 8*(2*g - meanGap2) := by omega

theorem strong_missed_deviation (m g meanGap2 : Int)
    (hstrong : m ≤ 8*meanGap2) (hmiss : g ≤ -1) :
    m ≤ 8*(meanGap2-2*g) := by omega

#print axioms step_literal
#print axioms nearest_unique
#print axioms step_complete
#print axioms occupied_same_component
#print axioms step_sync
#print axioms no_simultaneous_merge
#print axioms first_merge_injective
#print axioms birth_jump
#print axioms birth_near_end
#print axioms scaled_record_spacing
#print axioms at_most_seventeen_records
#print axioms weak_large_deviation
#print axioms strong_missed_deviation

end NaplesFixedLucky6
