import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace PFJacobiRankStructure90

/-- The Jacobi weight appearing in the exact adjacent-rank increment. -/
def weight (r A : Rat) (m j : Nat) : Rat :=
  r ^ (2*j+3) * (1-r^(m-j)) * (A+1+r^(m-j-1)) /
    (A*A * (1-r) * (1-r))

/-- The scalar bracket controlling the sign of the adjacent-rank increment. -/
def bracket (r E : Rat) (m j : Nat) : Rat :=
  E - 1/r + (1+r)*r^(m-j-1)

def increment (r A : Rat) (m j : Nat) : Rat :=
  weight r A (m+1) j - weight r A m j

/-- Exact rank increment, valid for every admissible pair of indices. -/
theorem rank_step (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr : r ≠ 0) (hA : A ≠ 0) (hr1 : r ≠ 1) :
    increment r A m j =
      r^(m+j+3) / (A*A*(1-r)) * bracket r (A+1) m j := by
  let n := m-j-1
  have hmj : m-j = n+1 := by dsimp [n]; omega
  have hmp : m+1-j = n+2 := by dsimp [n]; omega
  have hexp : m+j+3 = (2*j+3)+(n+1) := by omega
  have hrsub : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact hr1 heq
  have hA2 : A*A ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA h0
    · exact hA h0
  have hd1 : A*A*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA2 h0
    · exact hrsub h0
  have hd2 : A*A*(1-r)*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hd1 h0
    · exact hrsub h0
  simp [increment, weight, bracket, hmj, hmp, hexp]
  grind

/-- The newly appearing terminal Jacobi weight has a closed form. -/
theorem terminal_weight (r A : Rat) (m : Nat)
    (hA : A ≠ 0) (hr1 : r ≠ 1) :
    weight r A (m+1) m = (A+2)*r^(2*m+3)/(A*A*(1-r)) := by
  have hrsub : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact hr1 heq
  have hA2 : A*A ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA h0
    · exact hA h0
  have hd1 : A*A*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA2 h0
    · exact hrsub h0
  have hd2 : A*A*(1-r)*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hd1 h0
    · exact hrsub h0
  simp [weight]
  grind

/-- The bracket's increment in j is an exact positive geometric step. -/
theorem bracket_step (r E : Rat) (m j : Nat)
    (hjm : j+1 < m) :
    bracket r E m (j+1) - bracket r E m j =
      (1+r)*(1-r)*r^(m-j-2) := by
  have hExp : m-(j+1) = m-(j+2)+1 := by omega
  simp [bracket, hExp]
  grind

/-- For 0<r<1, the scalar bracket is strictly increasing in j. -/
theorem bracket_strictly_increasing (r E : Rat) (m j : Nat)
    (hjm : j+1 < m) (hr0 : 0 < r) (hr1 : r < 1) :
    bracket r E m j < bracket r E m (j+1) := by
  have hstep := bracket_step r E m j hjm
  have h1 : 0 < 1+r := by grind
  have h2le : 0 ≤ 1-r := by grind
  have h2ne : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact (Ne.symm (Rat.ne_of_gt hr1)) heq
  have h2 : 0 < 1-r := Rat.lt_of_le_of_ne h2le (Ne.symm h2ne)
  have h3 : 0 < r^(m-j-2) := Rat.pow_pos hr0
  have hp : 0 < (1+r)*(1-r) := Rat.mul_pos h1 h2
  have hprod : 0 < (1+r)*(1-r)*r^(m-j-2) := Rat.mul_pos hp h3
  have hdiff : 0 < bracket r E m (j+1) - bracket r E m j := by rw [hstep]; exact hprod
  grind

/-- The scalar prefactor in the rank-step identity is positive on 0<r<1. -/
theorem prefactor_pos (r A : Rat) (m j : Nat)
    (hr0 : 0 < r) (hr1 : r < 1) (hA : A ≠ 0) :
    0 < r^(m+j+3)/(A*A*(1-r)) := by
  have hA2 : 0 < A*A := by
    rcases Rat.le_total (a:=0) (b:=A) with h | h
    · have hp : 0 < A := Rat.lt_of_le_of_ne h (Ne.symm hA)
      exact Rat.mul_pos hp hp
    · have hn : A < 0 := Rat.lt_of_le_of_ne h hA
      have hp : 0 < -A := by simpa using (Rat.neg_lt_neg_iff.mpr hn)
      have heq : (-A)*(-A) = A*A := by grind
      rw [← heq]
      exact Rat.mul_pos hp hp
  have h1le : 0 ≤ 1-r := by grind
  have h1ne : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact (Ne.symm (Rat.ne_of_gt hr1)) heq
  have h1 : 0 < 1-r := Rat.lt_of_le_of_ne h1le (Ne.symm h1ne)
  have hden : 0 < A*A*(1-r) := Rat.mul_pos hA2 h1
  have hnum : 0 < r^(m+j+3) := Rat.pow_pos hr0
  have hinv : 0 < (A*A*(1-r))⁻¹ := (Rat.inv_pos).2 hden
  change 0 < r^(m+j+3) * (A*A*(1-r))⁻¹
  exact Rat.mul_pos hnum hinv

/-- Multiplication by a positive rational preserves and reflects nonnegativity. -/
theorem mul_nonneg_iff_pos_left (p x : Rat) (hp : 0 < p) :
    0 ≤ p*x ↔ 0 ≤ x := by
  constructor
  · intro h
    rcases Rat.le_total (a:=x) (b:=0) with hle | hge
    · by_cases hx : x = 0
      · simp [hx]
      · have hneg : x < 0 := Rat.lt_of_le_of_ne hle hx
        have hprod : p*x < 0 := by
          have hh := Rat.mul_lt_mul_of_pos_left hneg hp
          simpa using hh
        have hne : p*x ≠ 0 := by intro h0; grind
        have hpos : 0 < p*x := Rat.lt_of_le_of_ne h (Ne.symm hne)
        grind
    · exact hge
  · intro h
    exact Rat.mul_nonneg (Rat.le_of_lt hp) h

/-- The bracket decreases in m by an exact negative geometric step. -/
theorem bracket_rank_step (r E : Rat) (m j : Nat)
    (hjm : j < m) :
    bracket r E (m+1) j - bracket r E m j =
      -(1+r)*(1-r)*r^(m-j-1) := by
  have hExp : m-j = (m-j-1)+1 := by omega
  simp [bracket, hExp]
  grind

/-- For 0<r<1, the scalar bracket is strictly decreasing in m. -/
theorem bracket_strictly_decreasing_in_m (r E : Rat) (m j : Nat)
    (hjm : j < m) (hr0 : 0 < r) (hr1 : r < 1) :
    bracket r E (m+1) j < bracket r E m j := by
  have hstep := bracket_rank_step r E m j hjm
  have h1 : 0 < 1+r := by grind
  have h2le : 0 ≤ 1-r := by grind
  have h2ne : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact (Ne.symm (Rat.ne_of_gt hr1)) heq
  have h2 : 0 < 1-r := Rat.lt_of_le_of_ne h2le (Ne.symm h2ne)
  have h3 : 0 < r^(m-j-1) := Rat.pow_pos hr0
  have hp : 0 < (1+r)*(1-r) := Rat.mul_pos h1 h2
  have hprod : 0 < (1+r)*(1-r)*r^(m-j-1) := Rat.mul_pos hp h3
  have hdiff : bracket r E (m+1) j - bracket r E m j < 0 := by rw [hstep]; grind
  grind

/-- The bracket is invariant under the diagonal shift (m,j) -> (m+1,j+1). -/
theorem bracket_diagonal (r E : Rat) (m j : Nat) :
    bracket r E (m+1) (j+1) = bracket r E m j := by
  have hExp : (m+1)-(j+1)-1 = m-j-1 := by omega
  simp [bracket, hExp]

/-- The adjacent-rank increment scales by r^2 under the same diagonal shift. -/
theorem increment_diagonal_scaling (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr : r ≠ 0) (hA : A ≠ 0) (hr1 : r ≠ 1) :
    increment r A (m+1) (j+1) = r^2 * increment r A m j := by
  rw [rank_step r A (m+1) (j+1) (by omega) hr hA hr1,
      rank_step r A m j hjm hr hA hr1,
      bracket_diagonal]
  have hExp : (m+1)+(j+1)+3 = (m+j+3)+2 := by omega
  simp [hExp, Nat.pow_add]
  grind

/-- Every increment is a positive-power multiple of the first-column increment. -/
theorem increment_from_first_column (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr : r ≠ 0) (hA : A ≠ 0) (hr1 : r ≠ 1) :
    increment r A m j = r^(2*j) * increment r A (m-j) 0 := by
  induction j generalizing m with
  | zero => simp [increment]
  | succ j ih =>
    have hsmall : j < m-1 := by omega
    have hshift := increment_diagonal_scaling r A (m-1) j hsmall hr hA hr1
    have hM : m-1+1 = m := by omega
    rw [hM] at hshift
    have hbase := ih (m-1) hsmall
    have hindex : (m-1)-j = m-(j+1) := by omega
    rw [hshift, hbase, hindex]
    have hpow : 2*(j+1) = 2*j+2 := by omega
    simp [hpow, Nat.pow_add]
    grind

/-- For positive r, the sign of an increment is preserved by diagonal shift. -/
theorem increment_diagonal_sign_iff (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr0 : 0 < r) (hA : A ≠ 0) (hr1 : r ≠ 1) :
    0 ≤ increment r A (m+1) (j+1) ↔ 0 ≤ increment r A m j := by
  rw [increment_diagonal_scaling r A m j hjm (Rat.ne_of_gt hr0) hA hr1]
  exact mul_nonneg_iff_pos_left _ _ (Rat.pow_pos hr0)

/-- The sign of every increment is the sign of the first-column increment at gap m-j. -/
theorem increment_sign_from_first_column (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr0 : 0 < r) (hA : A ≠ 0) (hr1 : r < 1) :
    0 ≤ increment r A m j ↔ 0 ≤ increment r A (m-j) 0 := by
  have hr : r ≠ 0 := Rat.ne_of_gt hr0
  have hrne : r ≠ 1 := Ne.symm (Rat.ne_of_gt hr1)
  rw [increment_from_first_column r A m j hjm hr hA hrne]
  exact mul_nonneg_iff_pos_left _ _ (Rat.pow_pos hr0)

/-- The sign of the adjacent-rank increment is exactly the sign of the bracket. -/
theorem increment_sign_iff (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr0 : 0 < r) (hr1 : r < 1) (hA : A ≠ 0) :
    0 ≤ increment r A m j ↔ 0 ≤ bracket r (A+1) m j := by
  have hr : r ≠ 0 := Rat.ne_of_gt hr0
  have hrne : r ≠ 1 := Ne.symm (Rat.ne_of_gt hr1)
  rw [rank_step r A m j hjm hr hA hrne]
  exact mul_nonneg_iff_pos_left _ _ (prefactor_pos r A m j hr0 hr1 hA)

/-- Once an adjacent-rank increment is nonnegative, every later one is positive. -/
theorem later_increment_positive (r A : Rat) (m j : Nat)
    (hjm : j+1 < m) (hr0 : 0 < r) (hr1 : r < 1) (hA : A ≠ 0)
    (hcurrent : 0 ≤ increment r A m j) :
    0 < increment r A m (j+1) := by
  have hsign := increment_sign_iff r A m j (by omega) hr0 hr1 hA
  have hbracket : 0 ≤ bracket r (A+1) m j := hsign.mp hcurrent
  have hstrict := bracket_strictly_increasing r (A+1) m j hjm hr0 hr1
  have hnext : 0 < bracket r (A+1) m (j+1) := by grind
  have hr : r ≠ 0 := Rat.ne_of_gt hr0
  have hrne : r ≠ 1 := Ne.symm (Rat.ne_of_gt hr1)
  rw [rank_step r A m (j+1) (by omega) hr hA hrne]
  exact Rat.mul_pos (prefactor_pos r A m (j+1) hr0 hr1 hA) hnext

/-- If an increment is nonnegative at rank m+1, it was positive at rank m. -/
theorem earlier_increment_positive_of_later_nonneg (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr0 : 0 < r) (hr1 : r < 1) (hA : A ≠ 0)
    (hlater : 0 ≤ increment r A (m+1) j) :
    0 < increment r A m j := by
  have hsign := increment_sign_iff r A (m+1) j (by omega) hr0 hr1 hA
  have hbracket : 0 ≤ bracket r (A+1) (m+1) j := hsign.mp hlater
  have hdecrease := bracket_strictly_decreasing_in_m r (A+1) m j hjm hr0 hr1
  have hcurrent : 0 < bracket r (A+1) m j := by grind
  have hr : r ≠ 0 := Rat.ne_of_gt hr0
  have hrne : r ≠ 1 := Ne.symm (Rat.ne_of_gt hr1)
  rw [rank_step r A m j hjm hr hA hrne]
  exact Rat.mul_pos (prefactor_pos r A m j hr0 hr1 hA) hcurrent

/-- A nonnegative rank increment forces every strictly later increment to be positive. -/
theorem all_later_increments_positive (r A : Rat) (m : Nat)
    (hr0 : 0 < r) (hr1 : r < 1) (hA : A ≠ 0) :
    ∀ k : Nat, ∀ j : Nat, j < k → k < m →
      0 ≤ increment r A m j → 0 < increment r A m k := by
  intro k
  induction k with
  | zero => intro j hj; omega
  | succ k ih =>
    intro j hj hkm hcurrent
    by_cases hEq : j = k
    · subst j
      exact later_increment_positive r A m k (by omega) hr0 hr1 hA hcurrent
    · have hjk : j < k := by omega
      have hprev : 0 < increment r A m k := ih j hjk (by omega) hcurrent
      exact later_increment_positive r A m k (by omega) hr0 hr1 hA (Rat.le_of_lt hprev)

end PFJacobiRankStructure90

#print axioms PFJacobiRankStructure90.rank_step
#print axioms PFJacobiRankStructure90.terminal_weight
#print axioms PFJacobiRankStructure90.bracket_step
#print axioms PFJacobiRankStructure90.bracket_strictly_increasing
#print axioms PFJacobiRankStructure90.prefactor_pos
#print axioms PFJacobiRankStructure90.mul_nonneg_iff_pos_left
#print axioms PFJacobiRankStructure90.bracket_rank_step
#print axioms PFJacobiRankStructure90.bracket_strictly_decreasing_in_m
#print axioms PFJacobiRankStructure90.bracket_diagonal
#print axioms PFJacobiRankStructure90.increment_diagonal_scaling
#print axioms PFJacobiRankStructure90.increment_from_first_column
#print axioms PFJacobiRankStructure90.increment_diagonal_sign_iff
#print axioms PFJacobiRankStructure90.increment_sign_from_first_column
#print axioms PFJacobiRankStructure90.increment_sign_iff
#print axioms PFJacobiRankStructure90.later_increment_positive
#print axioms PFJacobiRankStructure90.earlier_increment_positive_of_later_nonneg
#print axioms PFJacobiRankStructure90.all_later_increments_positive
