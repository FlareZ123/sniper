import Std

/- Discrete liveness selection for a weighted one-sided ladder.
   T(i) counts finished intervals after the first i rungs. -/
namespace LadderLive65

structure Constraints where
  lower : Nat → Nat
  upper : Nat → Nat
  step : Nat → Nat
  supply : Nat → Nat

def Feasible (c : Constraints) (t : Nat → Nat) : Prop :=
  ∀ i, c.lower i ≤ t i ∧ t i ≤ c.upper i ∧
       t i ≤ t (i+1) ∧ t (i+1) ≤ t i + c.step i ∧
       t i + t (i+1) ≤ c.supply i

def mid (t s : Nat → Nat) : Nat → Nat := fun i => (t i + s i) / 2

theorem midpoint_feasible {c : Constraints} {t s : Nat → Nat}
    (ht : Feasible c t) (hs : Feasible c s) : Feasible c (mid t s) := by
  intro i
  obtain ⟨htl, htu, htm, htd, hts⟩ := ht i
  obtain ⟨hsl, hsu, hsm, hsd, hss⟩ := hs i
  unfold mid
  omega

-- A finite mixture gives stable dyadic weights to its first terms.
def mix (f : Nat → Nat → Nat) (base : Nat → Nat) : Nat → Nat → Nat → Nat
  | 0, _ => base
  | m+1, k => mid (f k) (mix f base m (k+1))

theorem mix_feasible {c : Constraints} {f : Nat → Nat → Nat} {base : Nat → Nat}
    (hf : ∀ k, Feasible c (f k)) (hb : Feasible c base) (m k : Nat) :
    Feasible c (mix f base m k) := by
  induction m generalizing k with
  | zero => exact hb
  | succ m ih => exact midpoint_feasible (hf k) (ih (k+1))

-- If the term at offset j is at least 2^(j+1) times a target,
-- every mixture containing it attains that target, despite flooring.
theorem mix_lower (f : Nat → Nat → Nat) (base : Nat → Nat)
    (j m k i target : Nat) (hm : j < m)
    (h : 2^(j+1) * target ≤ f (k+j) i) :
    target ≤ mix f base m k i := by
  induction j generalizing m k target with
  | zero =>
    cases m with
    | zero => omega
    | succ m =>
      simp only [Nat.zero_add, Nat.add_zero, Nat.pow_one] at h
      simp only [mix, mid]
      omega
  | succ j ih =>
    cases m with
    | zero => omega
    | succ m =>
      have hm' : j < m := by omega
      have hp : 2^(j+1) * (2*target) ≤ f (k+1+j) i := by
        rw [show k+1+j = k+(j+1) by omega]
        simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
      have hh := ih m (k+1) (2*target) hm' hp
      simp only [mix, mid]
      omega

-- Eventual lower bounds, then their largest element (finite coordinate bound).
def EventuallyLower (f : Nat → Nat) (v : Nat) : Prop :=
  ∃ N, ∀ m, N ≤ m → v ≤ f m

theorem largest_bounded_predicate (P : Nat → Prop) (B : Nat)
    (h0 : P 0) (hB : ∀ n, P n → n ≤ B) :
    ∃ l, P l ∧ ∀ n, P n → n ≤ l := by
  classical
  induction B with
  | zero => exact ⟨0,h0,hB⟩
  | succ B ih =>
    by_cases h : P (B+1)
    · exact ⟨B+1,h,hB⟩
    · apply ih
      intro n hn
      have hle := hB n hn
      have hne : n ≠ B+1 := by
        intro he
        subst n
        exact h hn
      omega

theorem eventual_max (f : Nat → Nat) (B : Nat) (hB : ∀ m, f m ≤ B) :
    ∃ l, EventuallyLower f l ∧ ∀ n, EventuallyLower f n → n ≤ l := by
  apply largest_bounded_predicate (EventuallyLower f) B
  · exact ⟨0,fun _ _ => Nat.zero_le _⟩
  · intro n ⟨N,hN⟩
    exact Nat.le_trans (hN N (Nat.le_refl N)) (hB N)

noncomputable def lowerLimit {c : Constraints} (f : Nat → Nat → Nat)
    (hf : ∀ m, Feasible c (f m)) (i : Nat) : Nat :=
  Classical.choose (eventual_max (fun m => f m i) (c.upper i) (fun m => (hf m i).2.1))

theorem lowerLimit_spec {c : Constraints} (f : Nat → Nat → Nat)
    (hf : ∀ m, Feasible c (f m)) (i : Nat) :
    EventuallyLower (fun m => f m i) (lowerLimit f hf i) ∧
    ∀ n, EventuallyLower (fun m => f m i) n → n ≤ lowerLimit f hf i :=
  Classical.choose_spec (eventual_max (fun m => f m i) (c.upper i) (fun m => (hf m i).2.1))

theorem lowerLimit_feasible {c : Constraints} (f : Nat → Nat → Nat)
    (hf : ∀ m, Feasible c (f m)) : Feasible c (lowerLimit f hf) := by
  intro i
  obtain ⟨⟨N,hN⟩, hmax⟩ := lowerLimit_spec f hf i
  obtain ⟨⟨M,hM⟩, hmax'⟩ := lowerLimit_spec f hf (i+1)
  refine ⟨?_,?_,?_,?_,?_⟩
  · exact hmax _ ⟨0, fun m _ => (hf m i).1⟩
  · exact Nat.le_trans (hN N (Nat.le_refl N)) (hf N i).2.1
  · apply hmax'
    exact ⟨N,fun m hm => Nat.le_trans (hN m hm) (hf m i).2.2.1⟩
  · have hh : EventuallyLower (fun m => f m i) (lowerLimit f hf (i+1) - c.step i) := by
      refine ⟨M,?_⟩
      intro m hm
      have h1 := hM m hm
      change lowerLimit f hf (i+1) ≤ f m (i+1) at h1
      change lowerLimit f hf (i+1) - c.step i ≤ f m i
      have h2 := (hf m i).2.2.2.1
      omega
    have h := hmax _ hh
    omega
  · have h1 := hN (max N M) (Nat.le_max_left N M)
    have h2 := hM (max N M) (Nat.le_max_right N M)
    change lowerLimit f hf i ≤ f (max N M) i at h1
    change lowerLimit f hf (i+1) ≤ f (max N M) (i+1) at h2
    have h3 := (hf (max N M) i).2.2.2.2
    omega

-- No compactness of infinite circuit lengths is assumed: only this discrete
-- local constraint system and arbitrarily large individual completion counts.
theorem unbounded_feasible {c : Constraints}
    (h : ∀ N, ∃ t, Feasible c t ∧ ∃ i, N ≤ t i) :
    ∃ t, Feasible c t ∧ ∀ N, ∃ i, N ≤ t i := by
  classical
  let f : Nat → Nat → Nat := fun k => Classical.choose (h (2^(k+1)*(k+1)))
  have hf : ∀ k, Feasible c (f k) := fun k => (Classical.choose_spec (h _)).1
  have hw : ∀ k, ∃ i, 2^(k+1)*(k+1) ≤ f k i := fun k => (Classical.choose_spec (h _)).2
  let g : Nat → Nat → Nat := fun m => mix f (f 0) m 0
  have hg : ∀ m, Feasible c (g m) := fun m => mix_feasible hf (hf 0) m 0
  refine ⟨lowerLimit g hg, lowerLimit_feasible g hg, ?_⟩
  intro N
  obtain ⟨i,hi⟩ := hw N
  refine ⟨i,?_⟩
  have hh : EventuallyLower (fun m => g m i) (N+1) := by
    refine ⟨N+1,?_⟩
    intro m hm
    exact mix_lower f (f 0) N m 0 i (N+1) (by omega) (by simpa using hi)
  exact Nat.le_trans (Nat.le_succ N) ((lowerLimit_spec g hg i).2 _ hh)

-- Algebraic bridge: after n rungs B is the cumulative rung demand and
-- t is the number of completed intervals. The old/new crossing masses
-- are B-2t and B+b-2t', with t'-t closes and b-(t'-t) births.
theorem interval_step (B b t t' : Nat)
    (hB : 2*t ≤ B) (hmon : t ≤ t') (hinc : t' ≤ t+b)
    (hclose : t+t' ≤ B) :
    t'-t ≤ B-2*t ∧
    (t'-t)+(b-(t'-t)) = b ∧
    2*t' ≤ B+b ∧
    (B-2*t)-(t'-t)+(b-(t'-t)) = (B+b)-2*t' := by
  omega

theorem interval_add (B C t s : Nat) (ht : 2*t ≤ B) (hs : 2*s ≤ C) :
    (B-2*t)+(C-2*s) = B+C-2*(t+s) := by omega

#print axioms midpoint_feasible
#print axioms mix_feasible
#print axioms mix_lower
#print axioms largest_bounded_predicate
#print axioms eventual_max
#print axioms lowerLimit_spec
#print axioms lowerLimit_feasible
#print axioms unbounded_feasible
#print axioms interval_step
#print axioms interval_add
-- A monotone natural-valued feasible sequence attains its maximum if bounded.
theorem feasible_monotone {c : Constraints} {t : Nat → Nat}
    (ht : Feasible c t) {i j : Nat} (hij : i ≤ j) : t i ≤ t j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    rw [he]; exact Nat.le_refl _
  | succ j ih =>
    by_cases h : i ≤ j
    · exact Nat.le_trans (ih h) (ht j).2.2.1
    · have : i = j+1 := by omega
      subst i
      exact Nat.le_refl _

def Diverges (f : Nat → Nat) : Prop := ∀ N, EventuallyLower f N

-- For cumulative rung supply, liveness has an exact upper-cap test:
-- once a feasible solution exists, every finite bound must eventually be
-- allowed by the upper caps. No independent rate of growth is required.
theorem upper_cap_liveness {c : Constraints} {t : Nat → Nat}
    (ht : Feasible c t)
    (hs : ∀ i, c.supply (i+1) = c.supply i + c.step i)
    (hdiv : Diverges c.supply) :
    (∃ q, Feasible c q ∧ ∀ N, ∃ i, N ≤ q i) ↔ Diverges c.upper := by
  constructor
  · rintro ⟨q,hq,hqdiv⟩ N
    obtain ⟨i,hi⟩ := hqdiv N
    exact ⟨i,fun j hj => Nat.le_trans hi (Nat.le_trans (feasible_monotone hq hj) (hq j).2.1)⟩
  · intro hu
    by_cases htd : ∀ N, ∃ i, N ≤ t i
    · exact ⟨t,ht,htd⟩
    · have hb : ∃ K, ∀ i, t i ≤ K := by
        classical
        by_cases hb : ∃ K, ∀ i, t i ≤ K
        · exact hb
        · exfalso
          apply htd
          intro N
          by_cases hn : ∃ i, N ≤ t i
          · exact hn
          · exfalso
            apply hb
            refine ⟨N,fun i => ?_⟩
            have hh : ¬ N ≤ t i := fun hi => hn ⟨i,hi⟩
            omega
      obtain ⟨K,hK⟩ := hb
      obtain ⟨M,⟨j,hj⟩,hM⟩ := largest_bounded_predicate
        (fun v => ∃ i, v ≤ t i) K ⟨0,Nat.zero_le _⟩
        (fun v ⟨i,hi⟩ => Nat.le_trans hi (hK i))
      have htmax : ∀ i, t i ≤ M := fun i => hM _ ⟨i,Nat.le_refl _⟩
      have hconst : ∀ i, j ≤ i → t i = M := by
        intro i hi
        exact Nat.le_antisymm (htmax i) (Nat.le_trans hj (feasible_monotone ht hi))
      apply unbounded_feasible
      intro N
      obtain ⟨a,ha⟩ := hu (M+N)
      obtain ⟨b,hb⟩ := hdiv (2*(M+N))
      let start := max j (max a b)
      have hstartj : j ≤ start := Nat.le_max_left _ _
      have hstarta : a ≤ start := Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)
      have hstartb : b ≤ start := Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)
      have hsupmon : ∀ {i k}, i ≤ k → c.supply i ≤ c.supply k := by
        intro i k hik
        induction k with
        | zero =>
          have he : i = 0 := by omega
          rw [he]; exact Nat.le_refl _
        | succ k ih =>
          by_cases h : i ≤ k
          · have hh := ih h
            rw [hs k]
            omega
          · have : i = k+1 := by omega
            subst i
            exact Nat.le_refl _
      let g : Nat → Nat := fun i => min N (c.supply i - c.supply start)
      have hg0 : ∀ i, i ≤ start → g i = 0 := by
        intro i hi
        have hh := hsupmon hi
        dsimp [g]
        omega
      have hgN : ∀ i, g i ≤ N := fun i => Nat.min_le_left _ _
      have hgm : ∀ i, g i ≤ g (i+1) := by
        intro i
        dsimp [g]
        rw [hs i]
        omega
      have hgd : ∀ i, g (i+1) ≤ g i + c.step i := by
        intro i
        dsimp [g]
        rw [hs i]
        omega
      let q : Nat → Nat := fun i => t i + g i
      have hq : Feasible c q := by
        intro i
        by_cases hi : i < start
        · have h0 := hg0 i (by omega)
          have h1 := hg0 (i+1) (by omega)
          simpa [q,h0,h1] using ht i
        · have h0 : start ≤ i := by omega
          have h1 : start ≤ i+1 := by omega
          have ht0 := hconst i (Nat.le_trans hstartj h0)
          have ht1 := hconst (i+1) (Nat.le_trans hstartj h1)
          have hua := ha i (Nat.le_trans hstarta h0)
          have hub := hb i (Nat.le_trans hstartb h0)
          have hlow := (ht i).1
          have hmon := hgm i
          have hstep := hgd i
          have hg0' := hgN i
          have hg1' := hgN (i+1)
          dsimp [q]
          rw [ht0,ht1]
          omega
      obtain ⟨k,hk⟩ := hdiv (c.supply start+N)
      have hk' := hk k (Nat.le_refl _)
      have hgk : g k = N := by
        dsimp [g]
        omega
      exact ⟨q,hq,k,by simp [q,hgk]⟩

-- Endpoint accounting for FIFO matching: cumulative births B-t exceed
-- cumulative closes at the preceding rung. Therefore the rth close can
-- only match a birth at a strictly earlier rung.
theorem fifo_strict_order (B t t' r : Nat)
    (h : t+t' ≤ B) (hr : r < t') : r < B-t := by omega

#print axioms feasible_monotone
#print axioms upper_cap_liveness
#print axioms fifo_strict_order

end LadderLive65
