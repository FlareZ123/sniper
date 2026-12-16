import Std

namespace SparseBothMarkers26

def cum (f : Nat → Int) : Nat → Int
  | 0 => f 0
  | k+1 => cum f k + f (k+1)

def step (u d : Nat → Int) (k : Nat) : Int := cum u k - cum d k

def Interval (u : Nat → Int) : Prop :=
  ∀ a b c, a ≤ b → b ≤ c → 0 < u a → 0 < u c → 0 < u b

theorem cumNonpos (f : Nat → Int) (k : Nat)
    (h : ∀ i, i ≤ k → f i ≤ 0) : cum f k ≤ 0 := by
  induction k with
  | zero => simpa [cum] using h 0 (Nat.le_refl _)
  | succ k ih =>
    have h' := ih (fun i hi => h i (by omega))
    have hk := h (k+1) (Nat.le_refl _)
    simp [cum]; omega

theorem cumNonneg (f : Nat → Int) (k : Nat)
    (h : ∀ i, i ≤ k → 0 ≤ f i) : 0 ≤ cum f k := by
  induction k with
  | zero => simpa [cum] using h 0 (Nat.le_refl _)
  | succ k ih =>
    have h' := ih (fun i hi => h i (by omega))
    have hk := h (k+1) (Nat.le_refl _)
    simp [cum]; omega

theorem stepDiff (u d : Nat → Int) (k : Nat) :
    step u d (k+1) = step u d k + u (k+1) - d (k+1) := by
  simp [step, cum]; omega

theorem stepMono (u d : Nat → Int) (a b : Nat) (hab : a ≤ b)
    (h : ∀ i, a < i → i ≤ b → 0 < u i) (hd : ∀ i, d i ≤ 1) :
    step u d a ≤ step u d b := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact Int.le_refl _
  | succ b ih =>
    by_cases hab' : a ≤ b
    · have h' := ih hab' (fun i hai hib => h i hai (by omega))
      have hpos := h (b+1) (by omega) (by omega)
      have hd' := hd (b+1)
      rw [stepDiff]; omega
    · have : a = b+1 := by omega
      subst a
      exact Int.le_refl _

theorem stepAnti (u d : Nat → Int) (a b : Nat) (hab : a ≤ b)
    (h : ∀ i, a < i → i ≤ b → u i ≤ 0) (hd : ∀ i, 0 ≤ d i) :
    step u d b ≤ step u d a := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact Int.le_refl _
  | succ b ih =>
    by_cases hab' : a ≤ b
    · have h' := ih hab' (fun i hai hib => h i hai (by omega))
      have hneg := h (b+1) (by omega) (by omega)
      have hd' := hd (b+1)
      rw [stepDiff]; omega
    · have : a = b+1 := by omega
      subst a
      exact Int.le_refl _

/-- A signed stock sequence need not be nonnegative: its *positive support*
    is still an interval under 0/1 demand. -/
theorem intervalStep (u d : Nat → Int) (hu : Interval u)
    (hd : ∀ i, 0 ≤ d i ∧ d i ≤ 1) : Interval (step u d) := by
  intro a b c hab hbc ha hc
  apply Classical.byContradiction
  intro hb
  have hb' : step u d b ≤ 0 := by omega
  have hex : ∃ i, i ≤ a ∧ 0 < u i := by
    apply Classical.byContradiction
    intro hn
    have hneg : ∀ i, i ≤ a → u i ≤ 0 := by
      intro i hi
      apply Classical.byContradiction
      intro hn'
      exact hn ⟨i,hi,by omega⟩
    have h1 := cumNonpos u a hneg
    have h2 := cumNonneg d a (fun i _ => (hd i).1)
    simp [step] at ha
    omega
  obtain ⟨i,hia,hi⟩ := hex
  have htail : ∀ k, b ≤ k → u k ≤ 0 := by
    intro k hbk
    apply Classical.byContradiction
    intro hk
    have hpos : ∀ t, a < t → t ≤ b → 0 < u t := by
      intro t hat htb
      exact hu i t k (by omega) (by omega) hi (by omega)
    have hm := stepMono u d a b hab hpos (fun t => (hd t).2)
    omega
  have hm := stepAnti u d b c hbc (fun k h1 _ => htail k (by omega)) (fun k => (hd k).1)
  omega

/-- A zero/nonpositive cell preceding a positive cell has no earlier positive
    cell, provided positive support is an interval. -/
theorem beforePositive (u : Nat → Int) (hu : Interval u) (b c : Nat)
    (hbc : b ≤ c) (hb : u b ≤ 0) (hc : 0 < u c) :
    ∀ a, a ≤ b → u a ≤ 0 := by
  intro a hab
  apply Classical.byContradiction
  intro ha
  have := hu a b c hab hbc (by omega) hc
  omega

/-- If a column is nonpositive up to a row bound, all columns to its right
    are nonpositive there (even when other signed stocks are negative). -/
theorem propagate (u d : Nat → Nat → Int)
    (hd : ∀ i j, 0 ≤ d i j)
    (cols : ∀ i j, u i (j+1) = step (fun t => u t j) (fun t => d t (j+1)) i)
    (j K : Nat) (h : ∀ s, s ≤ K → u s j ≤ 0) :
    ∀ t, j ≤ t → ∀ s, s ≤ K → u s t ≤ 0 := by
  intro t hjt
  induction t with
  | zero =>
    have : j = 0 := by omega
    subst j
    exact h
  | succ t ih =>
    by_cases hj : j ≤ t
    · intro s hs
      rw [cols]
      have h1 := cumNonpos (fun r => u r t) s (fun r hr => ih hj r (by omega))
      have h2 := cumNonneg (fun r => d r (t+1)) s (fun r _ => hd r (t+1))
      simp [step]; omega
    · have : j = t+1 := by omega
      subst j
      exact h

/-- Discrete two-endpoint criterion. The two tail bounds are obtained
    analytically from the corresponding biased Kraft endpoint inequalities. -/
theorem allStocksNonnegative (u d : Nat → Nat → Int)
    (hd : ∀ i j, 0 ≤ d i j ∧ d i j ≤ 1)
    (axisR : ∀ j, 0 ≤ u 0 j) (axisC : ∀ i, 0 ≤ u i 0)
    (intR : Interval (u 0)) (intC : Interval (fun i => u i 0))
    (rows : ∀ i j, u (i+1) j = step (u i) (d (i+1)) j)
    (cols : ∀ i j, u i (j+1) = step (fun t => u t j) (fun t => d t (j+1)) i)
    (boundR : ∀ i j, (∀ t, j ≤ t → u i t ≤ 0) → step (u i) (d (i+1)) j ≥ 0)
    (boundC : ∀ i j, (∀ t, i ≤ t → u t j ≤ 0) → step (fun t => u t j) (fun t => d t (j+1)) i ≥ 0) :
    ∀ i j, 0 ≤ u i j := by
  have ir : ∀ i, Interval (u i) := by
    intro i; induction i with
    | zero => exact intR
    | succ i ih =>
      have he : u (i+1) = step (u i) (d (i+1)) := funext (rows i)
      rw [he]; exact intervalStep _ _ ih (hd (i+1))
  have ic : ∀ j, Interval (fun i => u i j) := by
    intro j; induction j with
    | zero => exact intC
    | succ j ih =>
      have he : (fun i => u i (j+1)) = step (fun i => u i j) (fun i => d i (j+1)) := funext (fun i => cols i j)
      rw [he]; exact intervalStep _ _ ih (fun i => hd i (j+1))
  have aux : ∀ n i j, i+j ≤ n → 0 ≤ u i j := by
    intro n
    induction n with
    | zero =>
      intro i j h
      have : i = 0 := by omega
      subst i; exact axisR j
    | succ n ih =>
      intro i j hij
      cases i with
      | zero => exact axisR j
      | succ i =>
        cases j with
        | zero => exact axisC (i+1)
        | succ j =>
          have hp := ih i (j+1) (by omega)
          have hq := ih (i+1) j (by omega)
          have hrec : u (i+1) (j+1) = u i (j+1) + u (i+1) j - d (i+1) (j+1) := by
            rw [rows i (j+1), stepDiff, ← rows i j]; omega
          apply Classical.byContradiction
          intro hn
          have hneg : u (i+1) (j+1) < 0 := by omega
          have hmax := (hd (i+1) (j+1)).2
          have hpz : u i (j+1) = 0 := by omega
          have hqz : u (i+1) j = 0 := by omega
          have exR : ∃ t, j+1 ≤ t ∧ 0 < u i t := by
            apply Classical.byContradiction
            intro hno
            have ht : ∀ t, j+1 ≤ t → u i t ≤ 0 := by
              intro t ht
              apply Classical.byContradiction
              intro hpos
              exact hno ⟨t,ht,by omega⟩
            have hb := boundR i (j+1) ht
            rw [← rows i (j+1)] at hb; omega
          have exC : ∃ s, i+1 ≤ s ∧ 0 < u s j := by
            apply Classical.byContradiction
            intro hno
            have ht : ∀ s, i+1 ≤ s → u s j ≤ 0 := by
              intro s hs
              apply Classical.byContradiction
              intro hpos
              exact hno ⟨s,hs,by omega⟩
            have hb := boundC (i+1) j ht
            -- boundC is at row i+1 of column j+1.
            rw [← cols (i+1) j] at hb; omega
          obtain ⟨t,ht,hpos⟩ := exR
          obtain ⟨s,hs,hpos'⟩ := exC
          have hlead : ∀ a, a ≤ i+1 → u a j ≤ 0 :=
            beforePositive _ (ic j) (i+1) s hs (by omega) hpos'
          have hbad := propagate u d (fun i j => (hd i j).1) cols j (i+1) hlead t (by omega) i (by omega)
          omega
  intro i j; exact aux (i+j) i j (Nat.le_refl _)

#print axioms cumNonpos
#print axioms cumNonneg
#print axioms stepDiff
#print axioms stepMono
#print axioms stepAnti
#print axioms intervalStep
#print axioms beforePositive
#print axioms propagate
#print axioms allStocksNonnegative

end SparseBothMarkers26
