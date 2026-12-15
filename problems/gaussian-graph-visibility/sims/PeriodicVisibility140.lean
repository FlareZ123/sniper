import Std

namespace PeriodicVisibility140

/- A quotient of all nonnegative lags by a period. `origin` is phase 0.
   The phase type represents the HALF-OPEN period [0,T).
   `f n p` is the projected height at lag n*T+p.
   The real analytic application supplies `step` by negative drift,
   and `cross` by the IVT between p and T. No axioms are added. -/
theorem descending_chain {P V : Type} [LT V] (f : Nat → P → V)
    (trans : ∀ {a b c : V}, a < b → b < c → a < c)
    (step : ∀ n p, f (n+1) p < f n p) (p : P) (n : Nat) :
    f (n+1) p < f 0 p := by
  induction n with
  | zero => exact step 0 p
  | succ n ih => exact trans (step (n+1) p) ih

def HasReturn {P V : Type} (f : Nat → P → V) (origin : P) : Prop :=
  ∃ n p, (n ≠ 0 ∨ p ≠ origin) ∧ f n p = f 0 origin

def LocalReturn {P V : Type} (f : Nat → P → V) (origin : P) : Prop :=
  ∃ p, p ≠ origin ∧ f 0 p = f 0 origin

theorem one_period_return {P V : Type} [LT V] (f : Nat → P → V) (origin : P)
    (trans : ∀ {a b c : V}, a < b → b < c → a < c)
    (step : ∀ n p, f (n+1) p < f n p)
    (cross : ∀ p, f 0 origin < f 0 p → LocalReturn f origin) :
    HasReturn f origin ↔ LocalReturn f origin := by
  constructor
  · rintro ⟨n, p, pos, eq⟩
    cases n with
    | zero =>
      exact ⟨p, pos.resolve_left (fun h => h rfl), eq⟩
    | succ n =>
      apply cross p
      rw [← eq]
      exact descending_chain f trans step p n
  · rintro ⟨p, ne, eq⟩
    exact ⟨0, p, Or.inr ne, eq⟩

-- If an equal-height witness occurs in the first half-open period, it is
-- also in any observation window containing that period.
def WindowReturn {P V : Type} (f : Nat → P → V) (origin : P)
    (inside : Nat → P → Prop) : Prop :=
  ∃ n p, inside n p ∧ (n ≠ 0 ∨ p ≠ origin) ∧ f n p = f 0 origin

theorem whole_period_window {P V : Type} [LT V] (f : Nat → P → V) (origin : P)
    (trans : ∀ {a b c : V}, a < b → b < c → a < c)
    (step : ∀ n p, f (n+1) p < f n p)
    (cross : ∀ p, f 0 origin < f 0 p → LocalReturn f origin)
    (inside : Nat → P → Prop)
    (whole : ∀ p, p ≠ origin → inside 0 p) :
    WindowReturn f origin inside ↔ HasReturn f origin := by
  constructor
  · rintro ⟨n, p, _, pos, eq⟩
    exact ⟨n, p, pos, eq⟩
  · intro h
    obtain ⟨p, ne, eq⟩ := (one_period_return f origin trans step cross).mp h
    exact ⟨0, p, whole p ne, Or.inr ne, eq⟩

-- Algebra of the exact full-period denominator. The analytic input is the
-- identification of the total mass m*W and visible mass m*V+B.
theorem period_ratio (m W V B : Rat) (hm : m ≠ 0) :
    (m*V+B)/(m*W) = V/W + (B/W)/m := by
  simp only [Rat.div_def, Rat.inv_mul_rev, Rat.add_mul, Rat.mul_assoc]
  have h : m * (V * (W⁻¹ * m⁻¹)) = V * W⁻¹ := by
    rw [← Rat.mul_assoc V, ← Rat.mul_assoc m, Rat.mul_comm m, Rat.mul_assoc,
      Rat.mul_assoc, Rat.mul_inv_cancel _ hm, Rat.mul_one]
  rw [h]

-- Cross-multiplied strict ordering of two exact finite-period ratios.
theorem period_ratio_order (m n W V B : Rat)
    (hm : 0 < m) (hmn : m < n) (hW : 0 < W) (hB : 0 < B) :
    (n*V+B)/(n*W) < (m*V+B)/(m*W) := by
  have hn : 0 < n := by grind
  rw [period_ratio n W V B (Rat.ne_of_gt hn),
    period_ratio m W V B (Rat.ne_of_gt hm), Rat.add_lt_add_left]
  apply (Rat.div_lt_iff hn).2
  have hBW : 0 < B / W := by
    apply (Rat.lt_div_iff hW).2
    simpa using hB
  have hBm : 0 < (B / W) / m := by
    apply (Rat.lt_div_iff hm).2
    simpa using hBW
  have hh := Rat.mul_lt_mul_of_pos_left hmn hBm
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hm)] at hh
  exact hh

-- Exact rational checks of A41's published bounds. No `native_decide`.
theorem original_derivative_margin :
    (-1/10 : Rat) + (19/10)*(7/8) - 1 = 9/16 := by decide +kernel

theorem original_length_margin :
    (4 : Rat)^2 * (1+(11/5)^2) < 10^2 := by decide +kernel

theorem original_density_margin :
    ((1/10 : Rat)^2 + (21/10)^2)/2 < 3 := by decide +kernel

theorem original_probability_margin :
    (1/25 : Rat) / (8*27) = 1/5400 := by decide +kernel

theorem original_deficit_margin :
    (1/5400 : Rat)*(1/100) = 1/540000 := by decide +kernel

theorem original_low_frequency_margin :
    (80000 : Rat) / 100000000000000 < 1/100000000 := by decide +kernel

theorem original_chebyshev_margin :
    (2 : Rat)/10000^2+2/100000000 = 4/100000000 := by decide +kernel

theorem original_strict_separation :
    (1 : Rat)-4/100000000 > 1-1/540000 := by decide +kernel

#print axioms one_period_return
#print axioms whole_period_window
#print axioms period_ratio
#print axioms period_ratio_order
#print axioms original_derivative_margin
#print axioms original_length_margin
#print axioms original_density_margin
#print axioms original_probability_margin
#print axioms original_deficit_margin
#print axioms original_low_frequency_margin
#print axioms original_chebyshev_margin
#print axioms original_strict_separation

end PeriodicVisibility140
