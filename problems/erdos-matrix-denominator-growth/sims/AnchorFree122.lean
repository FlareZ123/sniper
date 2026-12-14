import Std

namespace AnchorFree122

/-- The gcd of two consecutive continuants can acquire only factors of the
previous gcd and the off-diagonal product. No positivity or coprimality
assumption is needed. -/
theorem gcd_step (a b c d w : Nat) (h : a + c*d = w*b) :
    Nat.gcd a b ∣ c * Nat.gcd b d := by
  have ha := Nat.gcd_dvd_left a b
  have hb := Nat.gcd_dvd_right a b
  have hs : Nat.gcd a b ∣ a + c*d := by
    rw [h]
    exact Nat.dvd_mul_left_of_dvd hb w
  have hd : Nat.gcd a b ∣ c*d := (Nat.dvd_add_iff_right ha).2 hs
  have hm : Nat.gcd a b ∣ Nat.gcd (c*b) (c*d) :=
    Nat.dvd_gcd (Nat.dvd_mul_left_of_dvd hb c) hd
  simpa [Nat.gcd_mul_left] using hm

def couplingProduct (c : Nat → Nat) : Nat → Nat
  | 0 => 1
  | n+1 => c n * couplingProduct c n

/-- Unbounded-length gcd divisibility for the actual continuant recurrence. -/
theorem adjacent_gcd_dvd (p c w : Nat → Nat) (h0 : p 0 = 1)
    (hr : ∀ n, p (n+2) + c n * p n = w n * p (n+1)) (n : Nat) :
    Nat.gcd (p (n+1)) (p n) ∣ couplingProduct c n := by
  induction n with
  | zero => simp [h0, couplingProduct]
  | succ n ih =>
    exact Nat.dvd_trans (gcd_step _ _ _ _ _ (hr n))
      (Nat.mul_dvd_mul_left _ ih)

/-- If the entire coupling product divides 24, no prime outside its support
can divide both consecutive continuants. -/
theorem no_shared_outside24 (a b p : Nat) (h : Nat.gcd a b ∣ 24)
    (hp : ¬ p ∣ 24) : ¬ (p ∣ a ∧ p ∣ b) := by
  intro hab
  exact hp (Nat.dvd_trans (Nat.dvd_gcd hab.1 hab.2) h)

/-- A nonshared prime with exponent e has 2e+1 possible allocations. -/
theorem allocation_bound (e : Nat) : 2*e+1 ≤ 3^e := by
  induction e with
  | zero => decide
  | succ e ih =>
    rw [Nat.pow_succ]
    omega

/-- For the larger alphabet, all old degrees are at least 87 percent of N0. -/
theorem density_bound (k n b : Nat) (hk : k ≥ 2060)
    (hn : n ≥ 3*k+14) (hb : 1000*b ≤ 129*k) :
    87*n ≤ 100*(n-8-3*b) := by omega

/-- The exact order and floor/ceiling alphabet contain at least N/25 symbols. -/
theorem alphabet_bound (n : Nat) (hn : n ≥ 1000000) :
    let k := (n-17)/3
    let a := (k+199)/200
    let b := 129*k/1000
    n ≤ 25*(b-a+1) := by
  dsimp
  omega

/-- The parameter interval is nonempty at all target orders. -/
theorem alphabet_nonempty (n : Nat) (hn : n ≥ 1000000) :
    let k := (n-17)/3
    (k+199)/200 < 129*k/1000 := by
  dsimp
  omega

/-- The concave chord inequality used in the middle flow cut; stated
without division, so its entire content is polynomial arithmetic. -/
theorem chord (a b d t : Rat) (_hab : a ≤ b) (hda : a ≤ d)
    (hdb : d ≤ b) (hta : a ≤ t) (htb : t ≤ b) :
    (b-a)*a + (d-a)*(t-a) ≤ (b-a)*min d t := by
  by_cases h : d ≤ t
  · simp only [Rat.min_def, ite_eq_left h]
    have hp : 0 ≤ (d-a)*(b-t) := Rat.mul_nonneg (by grind) (by grind)
    grind
  · have h' : t ≤ d := by grind
    simp only [Rat.min_def, ite_eq_right h]
    have hp : 0 ≤ (t-a)*(b-d) := Rat.mul_nonneg (by grind) (by grind)
    grind

/-- Cross-multiplied balanced-profile cut bound. D is the common total and
L the selected row sum. The two missing-neighbor allowance is literal. -/
theorem middle_cut (a b k t l d : Rat)
    (hab : a ≤ b) (hta : a ≤ t) (htb : t ≤ b)
    (hl : l ≤ b*t) (hd : l+(k-t)*a ≤ d)
    (hc : t*(b+a+2-t) ≤ k*a) :
    (b-a)*l ≤ (b-a)*(k*a-2*t)+(d-k*a)*(t-a) := by
  have hp : 0 ≤ (b-t)*(b*t-l) := Rat.mul_nonneg (by grind) (by grind)
  have hq : 0 ≤ (t-a)*(d-l-(k-t)*a) := Rat.mul_nonneg (by grind) (by grind)
  have hr : 0 ≤ (b-a)*(k*a-t*(b+a+2-t)) := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- The complete-square middle-cut budget for the chosen wider alphabet. -/
theorem middle_budget (a b k t : Rat)
    (hk : 3000 ≤ k) (ha : k/200 ≤ a) (ha' : a ≤ k/200+1)
    (hb : b ≤ 129*k/1000) (ht : 0 ≤ t) :
    t*(b+a+2-t) ≤ k*a := by
  have hbnd : b+a+2 ≤ 135*k/1000 := by grind
  have hp : 0 ≤ t*(135*k/1000-(b+a+2)) := Rat.mul_nonneg ht (by grind)
  have hq : 0 ≤ (t-135*k/2000)*(t-135*k/2000) := by
    by_cases h : 0 ≤ t-135*k/2000
    · exact Rat.mul_nonneg h h
    · have hp : 0 ≤ -(t-135*k/2000) := by grind
      have hpp := Rat.mul_nonneg hp hp
      grind
  have hr : 0 ≤ k*(a-k/200) := Rat.mul_nonneg (by grind) (by grind)
  have hs : 0 ≤ k*k := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- The degree density permits positive potentials in the equal-minimum gauge. -/
theorem potential_margin : (2/3 : Rat) - ((100/87 : Rat)-2/3)/(37/50) = 46/3219 := by decide +kernel

/-- A full modulus-210 wheel has precisely 48 admissible residues. -/
theorem wheel210 : ((List.range 210).filter (fun n => Nat.gcd n 210 == 1)).length = 48 := by decide

/-- The final linear-loss budget is strictly below 5. -/
theorem final_budget :
    (161/75 : Rat) + 16/10000 + (2001/1000)*(10/9)*(11/10)
        + (69/1100)*(63/10) + 8/10000 < 5 := by decide +kernel

/-- The transition cut t=B+1 is covered by the unused row load. -/
theorem near_full_cut (a b k : Rat) (hk : 3000 ≤ k)
    (ha : k/200 ≤ a) (hb : b ≤ 129*k/1000) :
    2*(b+1) ≤ (k-b-1)*a := by
  have hkb : 0 ≤ k-b-1 := by grind
  have hp := Rat.mul_nonneg hkb (show 0 ≤ a-k/200 by grind)
  have hq := Rat.mul_nonneg (show 0 ≤ k/200 by grind)
    (show 0 ≤ 129*k/1000-b by grind)
  have hr := Rat.mul_nonneg (show 0 ≤ k-3000 by grind) (show 0 ≤ k by grind)
  grind

/-- Taylor terms and exact rational certificates for the logarithmic constants.
The real-analysis bridge is the positive exponential series and the geometric
upper bound on the omitted tail; the computations themselves are kernel checked. -/
def expTerm (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => expTerm x n * x / (n+1 : Nat)

def expLower (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => expLower x n + expTerm x (n+1)

def expUpper (x : Rat) (n : Nat) : Rat :=
  expLower x n + expTerm x (n+1) / (1-x/(n+2 : Nat))

theorem log_constants :
    25 < expLower (161/50) 16 ∧
    3 < expLower (11/10) 8 ∧
    expUpper (8/5) 10 < 5 ∧
    (11/3 : Rat) < expLower (13/10) 12 ∧
    524 < expLower (63/10) 20 ∧
    expUpper (1/2) 8 < 2 ∧
    2 < expLower (7/10) 8 ∧
    13 < expLower (13/5) 12 ∧
    80 < expLower (22/5) 16 ∧
    expUpper 1 10 < 11/4 ∧
    (11/4 : Rat)^13 < 1000000 := by decide +kernel

theorem entropy_constants :
    (2001/1000 : Rat)/(8/5) < 63/50 ∧
    1+(63/25 : Rat)*13/(69/1100) < 524 ∧
    8 < 1+(63/25 : Rat)*13/(23/100) ∧
    (11/4 : Rat)^2 < 8 ∧
    2 > 1+10/13 := by decide +kernel

#print axioms gcd_step
#print axioms adjacent_gcd_dvd
#print axioms no_shared_outside24
#print axioms allocation_bound
#print axioms density_bound
#print axioms alphabet_bound
#print axioms alphabet_nonempty
#print axioms chord
#print axioms middle_cut
#print axioms middle_budget
#print axioms potential_margin
#print axioms wheel210
#print axioms final_budget
#print axioms near_full_cut
#print axioms log_constants
#print axioms entropy_constants

end AnchorFree122
