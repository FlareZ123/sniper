import Std

namespace Smoothing105

/-- The actual recurrence in A83: n-th floor g n, step budget 1/n. -/
def smooth (g : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => max (g (n+1)) (smooth g n - 1 / ((n+1 : Nat) : Rat))

theorem step_bounds (g : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, 0 ≤ g n) (hm : ∀ n, g (n+1) ≤ g n) :
    ∀ n, 0 ≤ smooth g n ∧ g n ≤ smooth g n ∧ smooth g n ≤ 1 := by
  intro n
  induction n with
  | zero => simp [smooth]; constructor <;> grind
  | succ n ih =>
    have hp : (0 : Rat) ≤ 1 / ((n+1 : Nat) : Rat) := by
      have hp : 0 < (((n+1 : Nat)) : Rat) := Rat.natCast_pos.mpr (by omega)
      have h := (Rat.lt_div_iff hp).2 (show (0:Rat) * ((n+1 : Nat) : Rat) < 1 by grind)
      exact Rat.le_of_lt h
    change 0 ≤ max (g (n+1)) (smooth g n - 1 / ((n+1 : Nat) : Rat)) ∧
      g (n+1) ≤ max (g (n+1)) (smooth g n - 1 / ((n+1 : Nat) : Rat)) ∧
      max (g (n+1)) (smooth g n - 1 / ((n+1 : Nat) : Rat)) ≤ 1
    have hnext := hm n
    have hnon := hg (n+1)
    grind

theorem monotone_step (g : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, 0 ≤ g n) (hm : ∀ n, g (n+1) ≤ g n) (n : Nat) :
    smooth g (n+1) ≤ smooth g n ∧
    smooth g n - 1 / ((n+1 : Nat) : Rat) ≤ smooth g (n+1) := by
  have hb := step_bounds g h0 hg hm n
  have hnext := hm n
  have hp : (0 : Rat) ≤ 1 / ((n+1 : Nat) : Rat) := by
    have hp : 0 < (((n+1 : Nat)) : Rat) := Rat.natCast_pos.mpr (by omega)
    have h := (Rat.lt_div_iff hp).2 (show (0:Rat) * ((n+1 : Nat) : Rat) < 1 by grind)
    exact Rat.le_of_lt h
  simp only [smooth]
  grind

/-- If the old smoothed value exceeds the next floor by more than the step,
    the step is exactly the full decrement. -/
theorem full_decrement (g : Nat → Rat) (n : Nat)
    (h : g (n+1) ≤ smooth g n - 1 / ((n+1 : Nat) : Rat)) :
    smooth g (n+1) = smooth g n - 1 / ((n+1 : Nat) : Rat) := by
  change max (g (n+1)) (smooth g n - 1 / ((n+1 : Nat) : Rat)) = _
  rw [Rat.max_def, ite_eq_left h]

/-- Finite monotone sequence comparison. -/
theorem monotone_between (f : Nat → Rat) (h : ∀ n, f (n+1) ≤ f n)
    (a b : Nat) (hab : a ≤ b) : f b ≤ f a := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hab
  induction k with
  | zero => simp
  | succ k ih => have hh := h (a+k); simp only [Nat.add_succ]; exact Rat.le_trans hh (ih (by omega))

/-- Lower bound for reciprocal step on an entire dyadic block. -/
theorem reciprocal_block (m i : Nat) (hm : 0 < m) (hi : i < m) :
    1 / (2 * (m : Rat)) ≤ 1 / ((m+i+1 : Nat) : Rat) := by
  have p : 0 < (2 * (m : Rat)) := by
    have := Rat.natCast_pos.mpr hm; grind
  have q : 0 < ((m+i+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
  have c : ((m+i+1 : Nat) : Rat) ≤ 2 * (m : Rat) := by
    have h : m+i+1 ≤ 2*m := by omega
    have h' := Rat.natCast_le_natCast.mpr h
    grind
  have invp : 0 ≤ 1 / (2 * (m : Rat)) := Rat.le_of_lt ((Rat.lt_div_iff p).mpr (by grind))
  have eqp := @Rat.div_mul_cancel 1 (2 * (m : Rat)) (by grind)
  have eqq := @Rat.div_mul_cancel 1 ((m+i+1 : Nat) : Rat) (by grind)
  have h := Rat.mul_le_mul_of_nonneg_left c invp
  by_cases hn : 1 / (2 * (m : Rat)) ≤ 1 / ((m+i+1 : Nat) : Rat)
  · exact hn
  · have hlt : 1 / ((m+i+1 : Nat) : Rat) < 1 / (2 * (m : Rat)) := by grind
    have hmul := (Rat.mul_lt_mul_right q).mpr hlt
    grind

/-- Over m steps from m, the floor at m wins or the value drops by 1/2. -/
theorem block_drop (g : Nat → Rat) (hm : ∀ n, g (n+1) ≤ g n)
    (m k : Nat) (hp : 0 < m) (hk : k ≤ m) :
    smooth g (m+k) ≤ max (g m) (smooth g m - (k : Rat) * (1 / (2 * (m : Rat)))) := by
  induction k with
  | zero => simp [Rat.max_def]; grind
  | succ k ih =>
    have hki : k ≤ m := by omega
    have hklt : k < m := by omega
    have hh := ih hki
    have hfloor := monotone_between g hm m (m+k+1) (by omega)
    have hstep := reciprocal_block m k hp hklt
    have hpos : 0 ≤ 1 / (2 * (m : Rat)) := by
      have hden : 0 < 2 * (m : Rat) := by have := Rat.natCast_pos.mpr hp; grind
      exact Rat.le_of_lt ((Rat.lt_div_iff hden).mpr (by grind))
    rw [Nat.add_succ, smooth, Rat.max_def, Rat.max_def]
    rw [Rat.max_def] at hh
    split at hh <;> split <;> split <;> grind

/-- Explicit convergence modulus in terms of the floor: two dyadic blocks suffice. -/
theorem smoothing_fourfold (g : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, 0 ≤ g n) (hm : ∀ n, g (n+1) ≤ g n)
    (m : Nat) (hp : 0 < m) : smooth g (4*m) ≤ g m := by
  have e1 := block_drop g hm m m hp (by omega)
  have e2 := block_drop g hm (m+m) (m+m) (by omega) (by omega)
  have h1 : (m : Rat) * (1 / (2 * (m : Rat))) = 1/2 := by
    have hden : 0 < 2 * (m : Rat) := by have := Rat.natCast_pos.mpr hp; grind
    have he := @Rat.div_mul_cancel 1 (2 * (m : Rat)) (by grind)
    grind
  have h2 : ((m+m : Nat) : Rat) * (1 / (2 * ((m+m : Nat) : Rat))) = 1/2 := by
    have hden : 0 < 2 * ((m+m : Nat) : Rat) := by have := Rat.natCast_pos.mpr (show 0 < m+m by omega); grind
    have he := @Rat.div_mul_cancel 1 (2 * ((m+m : Nat) : Rat)) (by grind)
    grind
  rw [h1] at e1
  rw [h2] at e2
  have hf := monotone_between g hm m (m+m) (by omega)
  have hb := step_bounds g h0 hg hm m
  have hgm := hg m
  have hi : 4*m = m+m+(m+m) := by omega
  rw [hi]
  rw [Rat.max_def] at e1 e2
  split at e1 <;> split at e2 <;> grind

/-- A rational epsilon definition, equivalent to real convergence for
    these nonnegative rational sequences under the ordinary embedding. -/
def tendsZero (f : Nat → Rat) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ N : Nat, ∀ n : Nat, N ≤ n → f n < ε

theorem smoothing_zero_iff (g : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, 0 ≤ g n) (hm : ∀ n, g (n+1) ≤ g n) :
    tendsZero (smooth g) ↔ tendsZero g := by
  constructor
  · intro h ε he
    obtain ⟨N,hN⟩ := h ε he
    refine ⟨N, fun n hn => ?_⟩
    have hb := (step_bounds g h0 hg hm n).2.1
    have hc := hN n hn
    grind
  · intro h ε he
    obtain ⟨N,hN⟩ := h ε he
    refine ⟨4*(N+1), fun n hn => ?_⟩
    have hb := monotone_between (smooth g) (fun k => (monotone_step g h0 hg hm k).1) (4*(N+1)) n hn
    have hc := smoothing_fourfold g h0 hg hm (N+1) (by omega)
    have hd := hN (N+1) (by omega)
    grind

/-- The selected path increments including the initial root contribution. -/
def pathSum (g : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => pathSum g n + (smooth g (n+1) - smooth g n)

def pathAbsSum (g : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => pathAbsSum g n + (smooth g (n+1) - smooth g n).abs

theorem path_telescopes (g : Nat → Rat) (n : Nat) : pathSum g n = smooth g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [pathSum,ih]; grind

theorem path_absolute_telescopes (g : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, 0 ≤ g n) (hm : ∀ n, g (n+1) ≤ g n) (n : Nat) :
    pathAbsSum g n = 2 - smooth g n ∧ pathAbsSum g n ≤ 2 := by
  induction n with
  | zero => simp [pathAbsSum,smooth]; constructor <;> grind
  | succ n ih =>
    have hn := (monotone_step g h0 hg hm n).1
    have hpos := (step_bounds g h0 hg hm (n+1)).1
    have hnon : smooth g (n+1) - smooth g n ≤ 0 := by grind
    simp only [pathAbsSum,Rat.abs_of_nonpos hnon,ih.1]
    constructor <;> grind

/-- The paired full sequence has these even/odd finite partial sums. -/
def pairedSum (b : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => pairedSum b n + (if n % 2 = 0 then b (n/2) else -b (n/2))

theorem pair_partial_sums (b : Nat → Rat) (k : Nat) :
    pairedSum b (2*k) = 0 ∧ pairedSum b (2*k+1) = b k := by
  induction k with
  | zero => simp [pairedSum]; grind
  | succ k ih =>
    have he : 2*(k+1) = 2*k+1+1 := by omega
    have hodd : (2*k+1)%2 ≠ 0 := by omega
    have hd : (2*k+1)/2 = k := by omega
    have hz : pairedSum b (2*(k+1)) = 0 := by
      rw [he,pairedSum,ih.2,ite_eq_right hodd,hd]
      grind
    refine ⟨hz,?_⟩
    have hm : (2*(k+1))%2 = 0 := by omega
    have hd' : (2*(k+1))/2 = k+1 := by omega
    rw [pairedSum,hz,ite_eq_left hm,hd']
    grind

#print axioms smoothing_zero_iff
#print axioms path_telescopes
#print axioms path_absolute_telescopes
#print axioms pair_partial_sums
#print axioms monotone_between
#print axioms reciprocal_block
#print axioms block_drop
#print axioms smoothing_fourfold
#print axioms step_bounds
#print axioms monotone_step
#print axioms full_decrement
end Smoothing105
