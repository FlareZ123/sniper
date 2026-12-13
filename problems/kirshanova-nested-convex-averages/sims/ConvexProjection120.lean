import Std

namespace ConvexProjection120

/-- Pascal coefficients, represented in the exact ordered field of rationals. -/
def choose : Nat → Nat → Rat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

/-- Probability of at least k successes in n independent Bernoulli(r) trials.
    For 1 ≤ k ≤ n this is the normalized integral of
    t^(k-1) (1-t)^(n-k) over [0,r] (proved analytically in the manuscript). -/
def tail (r : Rat) : Nat → Nat → Rat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => r * tail r n k + (1-r) * tail r n (k+1)

private theorem add_le_add {a b c d : Rat} (h : a ≤ b) (h' : c ≤ d) :
    a+c ≤ b+d := by
  exact Rat.le_trans (Rat.add_le_add_right.mpr h) (Rat.add_le_add_left.mpr h')

theorem choose_nonneg (n k : Nat) : 0 ≤ choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose] <;> decide +kernel
  | succ n ih =>
    cases k with
    | zero => simp [choose] <;> decide +kernel
    | succ k =>
      change 0 ≤ choose n k + choose n (k+1)
      have h := add_le_add (ih k) (ih (k+1))
      simpa only [Rat.zero_add] using h

theorem tail_nonneg (r : Rat) (h0 : 0 ≤ r) (h1 : r ≤ 1) (n k : Nat) :
    0 ≤ tail r n k := by
  have hs : 0 ≤ 1-r := (Rat.le_iff_sub_nonneg r 1).mp h1
  induction n generalizing k with
  | zero => cases k <;> simp [tail] <;> decide +kernel
  | succ n ih =>
    cases k with
    | zero => simp [tail] <;> decide +kernel
    | succ k =>
      change 0 ≤ r * tail r n k + (1-r) * tail r n (k+1)
      have h := add_le_add (Rat.mul_nonneg h0 (ih k)) (Rat.mul_nonneg hs (ih (k+1)))
      simpa only [Rat.zero_add] using h

/-- All orders, all cutoffs, exact rational union bound. -/
theorem beta_tail_bound (r : Rat) (h0 : 0 ≤ r) (h1 : r ≤ 1) (n k : Nat) :
    tail r n k ≤ choose n k * r^k := by
  have hs : 0 ≤ 1-r := (Rat.le_iff_sub_nonneg r 1).mp h1
  have hs1 : 1-r ≤ 1 := by
    grind
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => simp [choose, tail] <;> decide +kernel
    | succ k => simp [tail, choose]
  | succ n ih =>
    cases k with
    | zero => simp [tail, choose]
    | succ k =>
      change r * tail r n k + (1-r) * tail r n (k+1) ≤
        (choose n k + choose n (k+1)) * r^(k+1)
      have ha := Rat.mul_le_mul_of_nonneg_left (ih k) h0
      have hb := Rat.mul_le_mul_of_nonneg_left (ih (k+1)) hs
      have hc : 0 ≤ choose n (k+1) * r^(k+1) :=
        Rat.mul_nonneg (choose_nonneg n (k+1)) (Rat.pow_nonneg h0)
      have hd := Rat.mul_le_mul_of_nonneg_right hs1 hc
      have he := add_le_add ha (Rat.le_trans hb hd)
      rw [Rat.one_mul] at he
      rw [Rat.add_mul]
      have eq : r * (choose n k * r^k) = choose n k * r^(k+1) := by
        rw [Rat.pow_succ]
        grind
      rw [eq] at he
      exact he

/-- Rational constants of the independent reconstruction of the original witness. -/
theorem polygon_inner_rectangle : (1:Rat)/2 - 7/64*(3/4) ≥ 2/5 ∧
    (3/4:Rat)^2+(2/5:Rat)^2 < 1 := by decide +kernel

theorem polygon_strict_reversal : (6/5:Rat)/(9/2) > 1/4 := by decide +kernel

theorem gaussian_profile_gap : (1/4:Rat)*(1/2)*(1/2)*(7/8-8/17) = 55/2176 := by decide +kernel

theorem gaussian_transverse_loss : (55:Rat)/2176 > 9/20000 := by decide +kernel

#print axioms choose_nonneg
#print axioms tail_nonneg
#print axioms beta_tail_bound
#print axioms polygon_inner_rectangle
#print axioms polygon_strict_reversal
#print axioms gaussian_profile_gap
#print axioms gaussian_transverse_loss

end ConvexProjection120
