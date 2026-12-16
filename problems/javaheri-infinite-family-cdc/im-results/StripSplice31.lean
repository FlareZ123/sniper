import Std

namespace StripSplice31

abbrev Relation := Nat → Nat → Nat → Nat → Prop

structure Run (R : Relation) where
  state : Nat → Nat
  death : Nat → Nat
  step : ∀ i, R i (state i) (state (i+1)) (death i)

def Rect (R : Relation) (i : Nat) : Prop :=
  ∀ x y d x' y' d', R i x y d → R i x' y' d' → ∃ e, R i x y' e

def CofinalRect (R : Relation) : Prop := ∀ n, ∃ i, n ≤ i ∧ Rect R i

def CofinalDeath (R : Relation) : Prop :=
  ∀ n, ∃ i, n ≤ i ∧ ∃ s : Run R, 0 < s.death i

def total {R : Relation} (s : Run R) : Nat → Nat
  | 0 => 0
  | n+1 => total s n + s.death n

theorem total_mono {R : Relation} (s : Run R) (a b : Nat) (h : a ≤ b) : total s a ≤ total s b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a = b+1
    · simp [hab]
    · have h' := ih (by omega)
      simp only [total]; omega

theorem total_agree {R : Relation} (s t : Run R) (n : Nat)
    (h : ∀ i, i < n → s.death i = t.death i) : total s n = total t n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

/-- The state transition relation, not the particular death counts,
    needs to be rectangular. The cross-transition gets a fresh witness. -/
noncomputable def splice {R : Relation} (s t : Run R) (b : Nat) (hb : Rect R b) : Run R := by
  classical
  let e := Classical.choose (hb _ _ _ _ _ _ (s.step b) (t.step b))
  have he := Classical.choose_spec (hb _ _ _ _ _ _ (s.step b) (t.step b))
  exact {
    state := fun i => if i ≤ b then s.state i else t.state i
    death := fun i => if i < b then s.death i else if i = b then e else t.death i
    step := by
      intro i
      by_cases hlt : i < b
      · have hle : i ≤ b := by omega
        have hsle : i+1 ≤ b := by omega
        simp only [ite_eq_left hle, ite_eq_left hsle, ite_eq_left hlt]
        exact s.step i
      · by_cases heq : i = b
        · subst i
          simp only [Nat.le_refl, ite_eq_left, Nat.not_succ_le_self, Nat.lt_irrefl]
          exact he
        · have hnle : ¬ i ≤ b := by omega
          have hnsle : ¬ i+1 ≤ b := by omega
          simp only [ite_eq_right hlt, ite_eq_right heq, ite_eq_right hnle, ite_eq_right hnsle]
          exact t.step i
  }

theorem splice_state_left {R : Relation} (s t : Run R) (b : Nat) (hb : Rect R b)
    (i : Nat) (hi : i ≤ b) : (splice s t b hb).state i = s.state i := by
  simp [splice, hi]

theorem splice_death_left {R : Relation} (s t : Run R) (b : Nat) (hb : Rect R b)
    (i : Nat) (hi : i < b) : (splice s t b hb).death i = s.death i := by
  simp [splice, hi]

theorem splice_death_right {R : Relation} (s t : Run R) (b : Nat) (hb : Rect R b)
    (i : Nat) (hi : b < i) : (splice s t b hb).death i = t.death i := by
  simp [splice, show ¬ i < b by omega, show i ≠ b by omega]

structure Stage (R : Relation) (k : Nat) where
  run : Run R
  boundary : Nat
  rect : Rect R boundary
  large : k ≤ boundary
  many : k ≤ total run boundary

def Extends {R : Relation} {k : Nat} (s : Stage R k) (t : Stage R (k+1)) : Prop :=
  s.boundary < t.boundary ∧
  (∀ i, i ≤ s.boundary → t.run.state i = s.run.state i) ∧
  (∀ i, i < s.boundary → t.run.death i = s.run.death i)

theorem advance {R : Relation} (cr : CofinalRect R) (cd : CofinalDeath R)
    (k : Nat) (s : Stage R k) : ∃ t : Stage R (k+1), Extends s t := by
  obtain ⟨j,hj,t,ht⟩ := cd (s.boundary+1)
  obtain ⟨b,hb,hr⟩ := cr (j+1)
  let q := splice s.run t s.boundary s.rect
  have hprefix : total q s.boundary = total s.run s.boundary :=
    total_agree q s.run s.boundary (fun i hi => splice_death_left s.run t s.boundary s.rect i hi)
  have hpos : 0 < q.death j := by
    rw [splice_death_right s.run t s.boundary s.rect j (by omega)]
    exact ht
  have h1 := total_mono q s.boundary j (by omega)
  have h2 := total_mono q (j+1) b hb
  have hm := s.many
  have hlarge := s.large
  let z : Stage R (k+1) := ⟨q,b,hr,by omega,by simp only [total] at h2; omega⟩
  exact ⟨z,by
    refine ⟨by dsimp [z]; omega,?_,?_⟩
    · intro i hi; exact splice_state_left s.run t s.boundary s.rect i hi
    · intro i hi; exact splice_death_left s.run t s.boundary s.rect i hi⟩

noncomputable def stages {R : Relation} (cr : CofinalRect R) (cd : CofinalDeath R)
    (s : Run R) : (k : Nat) → Stage R k
  | 0 => ⟨s, Classical.choose (cr 0), (Classical.choose_spec (cr 0)).2,
      Nat.zero_le _, Nat.zero_le _⟩
  | k+1 => Classical.choose (advance cr cd k (stages cr cd s k))

theorem stages_ext {R : Relation} (cr : CofinalRect R) (cd : CofinalDeath R)
    (s : Run R) (k : Nat) : Extends (stages cr cd s k) (stages cr cd s (k+1)) :=
  Classical.choose_spec (advance cr cd k (stages cr cd s k))

theorem stages_boundary_mono {R : Relation} (cr : CofinalRect R) (cd : CofinalDeath R)
    (s : Run R) (k l : Nat) (h : k ≤ l) :
    (stages cr cd s k).boundary ≤ (stages cr cd s l).boundary := by
  induction l with
  | zero =>
    have hk : k = 0 := by omega
    subst k
    first | exact Nat.le_refl _ | rfl
  | succ l ih =>
    by_cases he : k = l+1
    · subst k
      first | exact Nat.le_refl _ | rfl
    · have hm := ih (by omega)
      have hn := (stages_ext cr cd s l).1
      omega

theorem stages_death_agree {R : Relation} (cr : CofinalRect R) (cd : CofinalDeath R)
    (s : Run R) (k l i : Nat) (h : k ≤ l) (hi : i < (stages cr cd s k).boundary) :
    (stages cr cd s l).run.death i = (stages cr cd s k).run.death i := by
  induction l with
  | zero =>
    have hk : k = 0 := by omega
    subst k
    first | exact Nat.le_refl _ | rfl
  | succ l ih =>
    by_cases he : k = l+1
    · subst k
      first | exact Nat.le_refl _ | rfl
    · have hkl : k ≤ l := by omega
      have hm := stages_boundary_mono cr cd s k l hkl
      have hs := (stages_ext cr cd s l).2.2 i (by omega)
      exact hs.trans (ih hkl)

/-- Countable liveness selection with cofinally many rectangular bridges,
    no bound on state sizes, and no bound on the bridge spacing. -/
theorem cofinal_deaths_select {R : Relation} (cr : CofinalRect R) (cd : CofinalDeath R)
    (s : Run R) : ∃ t : Run R, ∀ k, ∃ n, k ≤ total t n := by
  let t : Run R := {
    state := fun i => (stages cr cd s (i+1)).run.state i
    death := fun i => (stages cr cd s (i+1)).run.death i
    step := by
      intro i
      have h := (stages cr cd s (i+1)).large
      have he := (stages_ext cr cd s (i+1)).2.1 (i+1) h
      rw [he]
      exact (stages cr cd s (i+1)).run.step i
  }
  refine ⟨t,?_⟩
  intro k
  let p := stages cr cd s k
  have hp := p.many
  have he : total t p.boundary = total p.run p.boundary := by
    apply total_agree
    intro i hi
    change (stages cr cd s (i+1)).run.death i = p.run.death i
    by_cases hk : k ≤ i+1
    · exact stages_death_agree cr cd s k (i+1) i hk hi
    · have hl := (stages cr cd s (i+1)).large
      exact (stages_death_agree cr cd s (i+1) k i (by omega) (by omega)).symm
  exact ⟨p.boundary,by omega⟩

/-- When no tail transition can kill an incoming strand, a zero at the next
    boundary forces the zero transition. The safe-patch argument supplies
    feasible runs attaining zero at each desired tail boundary. -/
theorem zero_tail_select {R : Relation} (N : Nat)
    (conserve : ∀ i x y d, R i x y d → x ≤ y+d)
    (noDeath : ∀ s : Run R, ∀ i, N ≤ i → s.death i = 0)
    (zeros : ∀ i, N ≤ i → ∃ s : Run R, s.state i = 0) :
    ∃ t : Run R, ∀ i, N ≤ i → t.state i = 0 := by
  obtain ⟨s,hs⟩ := zeros N (Nat.le_refl N)
  have hz : ∀ i, N ≤ i → R i 0 0 0 := by
    intro i hi
    obtain ⟨q,hq⟩ := zeros (i+1) (by omega)
    have hd := noDeath q i hi
    have hc := conserve i _ _ _ (q.step i)
    have hq0 : q.state i = 0 := by omega
    simpa only [hq,hq0,hd] using q.step i
  let t : Run R := {
    state := fun i => if i < N then s.state i else 0
    death := fun i => if i < N then s.death i else 0
    step := by
      intro i
      by_cases hi : i < N
      · by_cases hj : i+1 < N
        · simp only [ite_eq_left hi,ite_eq_left hj]; exact s.step i
        · have he : i+1 = N := by omega
          simp only [ite_eq_left hi,ite_eq_right hj]
          have h := s.step i
          rw [he,hs] at h
          exact h
      · have hj : ¬ i+1 < N := by omega
        simp only [ite_eq_right hi,ite_eq_right hj]
        exact hz i (by omega)
  }
  exact ⟨t,fun i hi => by simp [t,show ¬ i < N by omega]⟩

/-- Abstract safe-patch liveness theorem; zero attainment is needed only
    when the positive-death positions are bounded. -/
theorem safe_rect_liveness {R : Relation} (cr : CofinalRect R) (s : Run R)
    (conserve : ∀ i x y d, R i x y d → x ≤ y+d)
    (safeZero : ∀ N, (∀ s : Run R, ∀ i, N ≤ i → s.death i = 0) →
      ∀ i, N ≤ i → ∃ s : Run R, s.state i = 0) :
    ∃ t : Run R, (∀ k, ∃ n, k ≤ total t n) ∨ (∃ N, ∀ i, N ≤ i → t.state i = 0) := by
  classical
  by_cases cd : CofinalDeath R
  · obtain ⟨t,ht⟩ := cofinal_deaths_select cr cd s
    exact ⟨t,Or.inl ht⟩
  · have hb : ∃ N, ∀ s : Run R, ∀ i, N ≤ i → s.death i = 0 := by
      apply Classical.byContradiction
      intro hn
      apply cd
      intro n
      apply Classical.byContradiction
      intro hn'
      apply hn
      refine ⟨n,?_⟩
      intro t i hi
      apply Classical.byContradiction
      intro hp
      exact hn' ⟨i,hi,t,by omega⟩
    obtain ⟨N,hN⟩ := hb
    obtain ⟨t,ht⟩ := zero_tail_select N conserve hN (safeZero N hN)
    exact ⟨t,Or.inr ⟨N,ht⟩⟩

/-- If a strand survives FIFO deletion through n steps, its initial rank
    bounds the total number of deaths in those steps. -/
def partialTotal (d : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => partialTotal d n + d n

theorem fifo_rank_bound (d rank : Nat → Nat) (n : Nat)
    (survives : ∀ i, i < n → rank (i+1) + d i ≤ rank i) :
    rank n + partialTotal d n ≤ rank 0 := by
  induction n with
  | zero => simp [partialTotal]
  | succ n ih =>
    have h := ih (fun i hi => survives i (by omega))
    have h' := survives n (by omega)
    simp only [partialTotal]
    omega

theorem fifo_no_infinite_survivor (d rank : Nat → Nat)
    (hd : ∀ k, ∃ n, k ≤ partialTotal d n)
    (survives : ∀ i, rank (i+1) + d i ≤ rank i) : False := by
  obtain ⟨n,hn⟩ := hd (rank 0+1)
  have h := fifo_rank_bound d rank n (fun i _ => survives i)
  omega

#print axioms splice_state_left
#print axioms splice_death_right
#print axioms advance
#print axioms cofinal_deaths_select
#print axioms zero_tail_select
#print axioms safe_rect_liveness
#print axioms fifo_rank_bound
#print axioms fifo_no_infinite_survivor

end StripSplice31
