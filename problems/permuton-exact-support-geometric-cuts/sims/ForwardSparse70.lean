import Std

/-! Logical/arithmetic core of sparse forward-jump transport.
    The manuscript supplies the analytic invariant-factor/mean-ergodic,
    odometer suspension, irrational rotation and measure transport bridges.
    This file checks uniform-block and density obstructions, return-time
    gaps in arbitrary finite roof blocks, and nonnegative drift logic. -/
namespace ForwardSparse70

def thick (J : Nat → Prop) : Prop :=
  ∀ L : Nat, 0 < L → ∃ m : Nat, ∀ i : Nat, i < L → J (m+i)

def blockSum (f : Nat → Rat) (m : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => blockSum f m n + f (m+n)

theorem block_zero (f : Nat → Rat) (m L : Nat)
    (h : ∀ i : Nat, i < L → f (m+i)=0) : blockSum f m L=0 := by
  induction L with
  | zero => rfl
  | succ L ih =>
    rw [blockSum, ih (fun i hi => h i (by omega)), h L (by omega)]
    exact Rat.add_zero 0

-- A thick set cannot avoid all positive correlations when some uniform
-- block length has strictly positive total correlation at every start.
theorem thick_correlation (J : Nat → Prop) (f : Nat → Rat)
    (ht : thick J) (hblock : ∃ L : Nat, 0 < L ∧ ∀ m, 0 < blockSum f m L) :
    ∃ n : Nat, J n ∧ f n ≠ 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  obtain ⟨L,hL,hpos⟩ := hblock
  obtain ⟨m,hm⟩ := ht L hL
  have hz : blockSum f m L=0 := block_zero f m L (fun i hi => by
    apply Classical.byContradiction
    intro hne
    exact hn ⟨m+i,hm i hi,hne⟩)
  have hp := hpos m
  rw [hz] at hp
  grind

def blockCount (J : Nat → Bool) (m : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => blockCount J m n + if J (m+n) then 1 else 0

-- If each selected time has a fixed positive square-correlation, the
-- mean-square block cannot be small on a positive-density block.
theorem density_square_bound (J : Nat → Bool) (f : Nat → Rat) (m L : Nat)
    (c : Rat) (h0 : ∀ i, 0 ≤ f i)
    (hc : ∀ i, J i=true → c ≤ f i) :
    (blockCount J m L : Rat)*c ≤ blockSum f m L := by
  induction L with
  | zero => simp [blockCount,blockSum]
  | succ L ih =>
    cases hJ : J (m+L) with
    | false =>
      simp only [blockCount,blockSum,hJ,Bool.false_eq_true,ite_false,Nat.add_zero]
      have hn := h0 (m+L)
      grind
    | true =>
      simp only [blockCount,blockSum,hJ,ite_true,Rat.natCast_add]
      rw [Rat.add_mul]
      norm_cast
      have hn := hc (m+L) hJ
      grind

-- Every q consecutive odometer residues contain the carry residue q-1.
theorem carry_within_cycle (q start L : Nat) (hq : 0 < q) (hL : q ≤ L) :
    ∃ i : Nat, i < L ∧ (start+i)%q=q-1 := by
  have hrem := Nat.mod_lt start hq
  let i := q-1-start%q
  have hi : i < q := by dsimp [i]; omega
  refine ⟨i, by omega, ?_⟩
  have heq : start%q+i=q-1 := by dsimp [i]; omega
  rw [Nat.add_mod, Nat.mod_eq_of_lt hi, heq, Nat.mod_eq_of_lt (by omega)]

def roofSum (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => roofSum a n + a n

theorem term_le_sum (a : Nat → Nat) (L i : Nat) (hi : i < L) : a i ≤ roofSum a L := by
  induction L with
  | zero => omega
  | succ L ih =>
    simp only [roofSum]
    by_cases h : i=L
    · rw [h]; omega
    · have hprev := ih (by omega); omega

theorem roof_sum_bound (a : Nat → Nat) (L lo : Nat)
    (h : ∀ i, i < L → a i ≤ lo) : roofSum a L ≤ L*lo := by
  induction L with
  | zero => simp [roofSum]
  | succ L ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h L (by omega)
    simp only [roofSum, Nat.succ_mul]
    omega

-- A block either contains a high roof, or avoids the large carry and
-- has fewer than q low-roof terms. This proves an entire return-time gap.
theorem roof_gap (a : Nat → Nat) (q start L lo hi : Nat) (hq : 0 < q)
    (hcarry : ∀ i, i < L → (start+i)%q=q-1 → hi ≤ a i)
    (hsmall : ∀ i, i < L → a i < hi → a i ≤ lo) :
    roofSum a L ≤ q*lo ∨ hi ≤ roofSum a L := by
  by_cases hh : hi ≤ roofSum a L
  · exact Or.inr hh
  · have hs : ∀ i, i<L → a i ≤ lo := fun i h =>
      hsmall i h (by have hp := term_le_sum a L i h; omega)
    have hlen : L < q := by
      apply Classical.byContradiction
      intro hn
      obtain ⟨i,hiL,hiC⟩ := carry_within_cycle q start L hq (by omega)
      have hbad := hcarry i hiL hiC
      have hp := term_le_sum a L i hiL
      omega
    exact Or.inl (Nat.le_trans (roof_sum_bound a L lo hs)
      (Nat.mul_le_mul_right lo (by omega)))

theorem interval_excluded (s q lo hi k : Nat)
    (hs : s ≤ q*lo ∨ hi ≤ s) (hk1 : q*lo < k) (hk2 : k < hi) : s ≠ k := by
  intro h; rw [h] at hs; omega

-- Return arcs restricted to a short support interval have strictly
-- positive displacement. Any nonzero labeled positive mass would
-- contribute a strictly positive term to the zero total drift.
theorem zero_drift_forces_zero (w delta : Nat → Rat)
    (hw : ∀ i, 0 ≤ w i) (hd : ∀ i, 0 < delta i)
    (hzero : ∀ i, w i*delta i ≤ 0) : ∀ i, w i=0 := by
  intro i
  have h := hw i
  have hpos := hd i
  by_cases hz : w i=0
  · exact hz
  · have hp : 0 < w i := by grind
    have hb := Rat.mul_pos hp hpos
    have hh := hzero i
    grind

-- Two phases in the same short bin cannot increase if positive
-- differences of size less than delta are forbidden.
theorem phase_monotone (x y a b delta : Rat)
    (hx : a ≤ x ∧ x < b) (hy : a ≤ y ∧ y < b)
    (hlen : b-a ≤ delta) (hno : ¬ (0 < y-x ∧ y-x < delta)) : y ≤ x := by
  grind

#print axioms block_zero
#print axioms thick_correlation
#print axioms density_square_bound
#print axioms carry_within_cycle
#print axioms term_le_sum
#print axioms roof_sum_bound
#print axioms roof_gap
#print axioms interval_excluded
#print axioms zero_drift_forces_zero
#print axioms phase_monotone
end ForwardSparse70
