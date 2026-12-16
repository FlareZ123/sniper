import Lean

namespace NonbacktrackingD5

/-- D=4 scalar coefficients and cap anchor, useful for the neighbouring
    threshold case being investigated by another identity. -/
def cap4 : Rat := 1457 / 1665
def rho4 : Rat := 16651 / 73260
def lambda4 : Rat := 19147 / 73260

theorem one_fifth_lt_rho4 : (1 : Rat) / 5 < rho4 := by decide
theorem rho4_lt_lambda4 : rho4 < lambda4 := by decide
theorem cap4_anchor : cap4 = 5 * rho4 - lambda4 := by decide

/-- Exact cap value for the one-port K_6 template. -/
def cap5 : Rat := 88571 / 96954
/-- Exact fixed-D=5 density coefficient from the hub-cap dual. -/
def rho5 : Rat := 572127 / 3070210
/-- Exact fixed-D=5 bridge coefficient from the hub-cap dual. -/
def lambda5 : Rat := 1884041 / 9210630

/-- The two slopes in the candidate line are strictly below the dual slopes. -/
theorem one_sixth_lt_rho5 : (1 : Rat) / 6 < rho5 := by decide

theorem rho5_lt_lambda5 : rho5 < lambda5 := by decide

/-- The cap value is the dual line evaluated at (q,k)=(6,1). -/
theorem rho5_gap_exact :
    rho5 - (1 : Rat) / 6 = (90638 : Rat) / 4605315 := by decide

theorem lambda5_minus_rho5_exact :
    lambda5 - rho5 = (83830 : Rat) / 4605315 := by decide

theorem rho4_gap_exact :
    rho4 - (1 : Rat) / 5 = (1999 : Rat) / 73260 := by decide

theorem lambda4_minus_rho4_exact :
    lambda4 - rho4 = (208 : Rat) / 6105 := by decide

theorem cap5_anchor : cap5 = 6 * rho5 - lambda5 := by decide

/-- After clearing the common denominator 4,605,315, the D=5
    dual-minus-slope margin is exactly
      90,638 (q+k-7) + 83,830 (k-1).
    This is nonnegative for every admissible q+k>=7, k>=1. -/
theorem d5_slope_margin_nonneg (q k : Nat)
    (hW : 7 <= q + k) (hk : 1 <= k) :
    90638 * (q + k - 7) + 83830 * (k - 1) >= 0 := by
  omega

/-- General admissible-size bound for simple templates. -/
theorem augmented_size_general (D q k : Nat)
    (hD : 4 <= D) (hq : 3 <= q) (hk : 1 <= k)
    (hdeg : D * q <= q * (q - 1) + k) :
    D + 2 <= q + k := by
  by_cases hlarge : D + 1 <= q
  · omega
  · have hqle : q <= D := by omega
    let t := D - q
    have ht : D = q + t := by
      dsimp [t]
      omega
    have hq1 : 1 <= q := by omega
    have hprod : q * (q - 1) + q = q * q := by
      calc
        q * (q - 1) + q = q * (q - 1) + q * 1 := by simp
        _ = q * ((q - 1) + 1) := by rw [← Nat.mul_add]
        _ = q * q := by rw [Nat.sub_add_cancel hq1]
    have hdeg' : q * q + q * t <= q * (q - 1) + k := by
      calc
        q * q + q * t = q * (q + t) := by rw [← Nat.mul_add]
        _ = q * D := by rw [← ht]
        _ = D * q := Nat.mul_comm q D
        _ <= q * (q - 1) + k := hdeg
    have hqt : q * t + q <= k := by omega
    have htle : t <= q * t := by
      have hq1' : 1 <= q := by omega
      simpa using Nat.mul_le_mul_right t hq1'
    have hq2 : 2 <= q := by omega
    have hsum : t + 2 <= q * t + q := Nat.add_le_add htle hq2
    have hkbound : t + 2 <= k := le_trans hsum hqt
    omega

/-- For a simple bridgeless non-singleton D=5 template, the degree sum
    gives 5q <= q(q-1)+k. Together with q>=3 and k>=1, this forces q+k>=7. -/
theorem d5_augmented_size (q k : Nat)
    (hq : 3 <= q) (hk : 1 <= k)
    (hdeg : 5 * q <= q * (q - 1) + k) :
    7 <= q + k := by
  by_cases hlarge : 6 <= q
  · omega
    have hcases : q = 3 ∨ q = 4 ∨ q = 5 := by omega
    rcases hcases with hq3 | hq4 | hq5
    · subst q
      omega
    · subst q
      omega
    · subst q
      omega

/-- D=5 cut-charge consequence: a side of size 2, 3, or 4 must have
    at least 8 boundary edges plus stubs. -/
theorem d5_nontrivial_small_side_charge (s boundary stubs : Nat)
    (hslo : 2 <= s) (hshi : s <= 4)
    (hdeg : 5 * s <= s * (s - 1) + boundary + stubs) :
    8 <= boundary + stubs := by
  have hcases : s = 2 ∨ s = 3 ∨ s = 4 := by omega
  rcases hcases with hs2 | hs3 | hs4
  · subst s
    omega
  · subst s
    omega
  · subst s
    omega

/-- The cleared-denominator margin is nonnegative directly from the
    simple-graph degree budget, with no separate q+k hypothesis. -/
theorem d5_margin_from_degree_budget (q k : Nat)
    (hq : 3 <= q) (hk : 1 <= k)
    (hdeg : 5 * q <= q * (q - 1) + k) :
    90638 * (q + k - 7) + 83830 * (k - 1) >= 0 := by
  have hW : 7 <= q + k := d5_augmented_size q k hq hk hdeg
  exact d5_slope_margin_nonneg q k hW hk

/-- D=5 cut-charge consequence: a side of size 2, 3, or 4 must have
    at least 8 boundary edges plus stubs. -/
theorem d5_nontrivial_small_side_charge (s boundary stubs : Nat)
    (hslo : 2 <= s) (hshi : s <= 4)
    (hdeg : 5 * s <= s * (s - 1) + boundary + stubs) :
    8 <= boundary + stubs := by
  have hcases : s = 2 ∨ s = 3 ∨ s = 4 := by omega
  rcases hcases with hs2 | hs3 | hs4
  · subst s
    omega
  · subst s
    omega
  · subst s
    omega

/-- If a nonempty D=5 cut side has at most five boundary edges plus stubs,
    its size is either 1 or at least 5. -/
theorem d5_small_cut_size_dichotomy (s boundary stubs : Nat)
    (hs : 1 <= s) (hcut : boundary + stubs <= 5)
    (hdeg : 5 * s <= s * (s - 1) + boundary + stubs) :
    s = 1 ∨ 5 <= s := by
  by_cases hsingle : s = 1
  · exact Or.inl hsingle
  · have hs2 : 2 <= s := by omega
    by_cases hsmall : s <= 4
    · have hcharge :=
        d5_nontrivial_small_side_charge s boundary stubs hs2 hsmall hdeg
      omega
    · exact Or.inr (by omega)

/-- In a D=5 template, a stub-free 2-edge cut cannot have a side of
    size 2 through 5: its nonempty side has size 1 or at least 6. -/
theorem d5_stubfree_two_cut_size (s : Nat)
    (hs : 1 <= s)
    (hdeg : 5 * s <= s * (s - 1) + 2) :
    s = 1 ∨ 6 <= s := by
  by_cases hsingle : s = 1
  · exact Or.inl hsingle
  · have hs2 : 2 <= s := by omega
    by_cases hsmall : s <= 5
    · have hcases :
        s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 := by omega
      rcases hcases with hs2' | hs3 | hs4 | hs5
      · subst s
        omega
      · subst s
        omega
      · subst s
        omega
      · subst s
        omega
    · exact Or.inr (by omega)

/-- The common-denominator numerator of the D=5 dual-minus-slope
    difference, scaled to denominator 9,210,630. -/
def d5DualMinusSlopeNumerator (q k : Nat) : Int :=
  181276 * (q : Int) + 348936 * (k : Int) - 1436592

/-- Exact factorization of that numerator on admissible parameters. -/
theorem d5_margin_factorization (q k : Nat)
    (hW : 7 <= q + k) (hk : 1 <= k) :
    d5DualMinusSlopeNumerator q k =
      181276 * ((q + k - 7 : Nat) : Int)
        + 167660 * ((k - 1 : Nat) : Int) := by
  unfold d5DualMinusSlopeNumerator
  omega

/-- Hence the common-denominator numerator is nonnegative. -/
theorem d5_scaled_margin_nonneg (q k : Nat)
    (hW : 7 <= q + k) (hk : 1 <= k) :
    0 <= d5DualMinusSlopeNumerator q k := by
  rw [d5_margin_factorization q k hW hk]
  omega

/-- Exact obstruction to extending the same cap-slope line to D=3:
    the triangle with one stub at each vertex has E=16/15, while
    the proposed line gives cap_3+1/4. -/
def cap3 : Rat := 1895 / 2356
def triangle3 : Rat := 16 / 15

theorem d3_triangle_breaks_cap_slope :
    cap3 + (1 : Rat) / 4 < triangle3 := by decide

/-- Closed-form checks for the D=5 and D=3 clique cap expressions. -/
theorem cap5_formula :
    cap5 = (5 : Rat) / 6 + (1296 : Rat) / 16159 := by decide

theorem cap3_formula :
    cap3 = (3 : Rat) / 4 + (32 : Rat) / 589 := by decide

/-- For the D=3 triangle, each non-entrance target has p=(2/3,1/3)
    and p+=(3/5,2/5), giving dot product 8/15. -/
def triangleTargetDot : Rat :=
  (2 : Rat) / 3 * ((3 : Rat) / 5)
    + (1 : Rat) / 3 * ((2 : Rat) / 5)

theorem triangle_target_dot_exact :
    triangleTargetDot = (8 : Rat) / 15 := by decide

theorem triangle_local_value_from_currents :
    1 + 2 * triangleTargetDot - 1 = triangle3 := by decide

/-- Shifted denominator factors at D=4+x. -/
def d2minusShifted (x : Nat) : Nat := x^2 + 7*x + 11
def d3minusShifted (x : Nat) : Nat := x^3 + 12*x^2 + 46*x + 54
def d3plusShifted (x : Nat) : Nat := x^3 + 13*x^2 + 55*x + 74

theorem d2minusShifted_pos (x : Nat) : 0 < d2minusShifted x := by
  unfold d2minusShifted
  omega

theorem d3minusShifted_pos (x : Nat) : 0 < d3minusShifted x := by
  unfold d3minusShifted
  omega

theorem d3plusShifted_pos (x : Nat) : 0 < d3plusShifted x := by
  unfold d3plusShifted
  omega

/-- Shifted coefficient polynomials appearing in the all-D scalar reduction.
    The expansions are written at D=4+x, x>=0. -/
def rhoGapPoly (x : Nat) : Nat :=
  x^7 + 26*x^6 + 286*x^5 + 1728*x^4
    + 6208*x^3 + 13300*x^2 + 15774*x + 7996

def lambdaGapPoly (x : Nat) : Nat :=
  x^6 + 24*x^5 + 239*x^4 + 1261*x^3
    + 3704*x^2 + 5714*x + 3596

def lambdaMinusRhoPoly (x : Nat) : Nat :=
  3*x^5 + 61*x^4 + 484*x^3 + 1865*x^2 + 3474*x + 2496

theorem rhoGapPoly_pos (x : Nat) : 0 < rhoGapPoly x := by
  unfold rhoGapPoly
  omega

theorem lambdaGapPoly_pos (x : Nat) : 0 < lambdaGapPoly x := by
  unfold lambdaGapPoly
  omega

theorem lambdaMinusRhoPoly_pos (x : Nat) : 0 < lambdaMinusRhoPoly x := by
  unfold lambdaMinusRhoPoly
  omega

end NonbacktrackingD5
