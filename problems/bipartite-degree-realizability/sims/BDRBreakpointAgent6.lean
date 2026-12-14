import Std.Tactic

/-- The increment of min(t,b) is constant on an interval containing no breakpoint b. -/
theorem min_step_constant (p q t b : Nat)
    (hpt : p ≤ t) (htq : t < q)
    (hbreak : b ≤ p ∨ q ≤ b) :
    min (t + 1) b - min t b = if b ≤ p then 0 else 1 := by
  by_cases hb : b ≤ p
  · have hb0 : b ≤ t := by omega
    have hb1 : b ≤ t + 1 := by omega
    simp [Nat.min_eq_right hb0, Nat.min_eq_right hb1, hb]
  · have hbq : q ≤ b := by omega
    have hb0 : t ≤ b := by omega
    have hb1 : t + 1 ≤ b := by omega
    simp [Nat.min_eq_left hb0, Nat.min_eq_left hb1, hb]

/-- A finite integer linear combination of truncated linear functions. -/
def minLinear {α : Type} [Fintype α]
    (coeff : α → Int) (breakpoint : α → Nat) (t : Nat) : Int :=
  ∑ i, coeff i * Int.ofNat (min t (breakpoint i))

/-- If no breakpoint lies strictly between p and q, the first difference of
minLinear is constant throughout that interval. -/
theorem minLinear_step_constant {α : Type} [Fintype α]
    (coeff : α → Int) (breakpoint : α → Nat)
    (p q t : Nat) (hpt : p ≤ t) (htq : t < q)
    (hbreak : ∀ i, breakpoint i ≤ p ∨ q ≤ breakpoint i) :
    minLinear coeff breakpoint (t + 1) =
      minLinear coeff breakpoint t +
        ∑ i, coeff i * (if breakpoint i ≤ p then 0 else 1) := by
  unfold minLinear
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have hbi := hbreak i
  by_cases hb : breakpoint i ≤ p
  · have h0 : min (t + 1) (breakpoint i) = breakpoint i :=
      Nat.min_eq_right (by omega)
    have h1 : min t (breakpoint i) = breakpoint i :=
      Nat.min_eq_right (by omega)
    simp [h0, h1, hb]
  · have hq : q ≤ breakpoint i := by omega
    have h0 : min (t + 1) (breakpoint i) = t + 1 :=
      Nat.min_eq_left (by omega)
    have h1 : min t (breakpoint i) = t :=
      Nat.min_eq_left (by omega)
    simp [h0, h1, hb, Int.natCast_succ, Int.mul_add, Int.one_mul, Int.add_assoc]

/-- On an interval where the first difference is constant, a function's
maximum is attained at one of the endpoints. -/
theorem affine_interval_le
    (f : Nat → Int) (p q : Nat) (c : Int)
    (hstep : ∀ t, p ≤ t → t < q → f (t + 1) = f t + c)
    (hp : f p ≤ 0) (hq : f q ≤ 0) :
    ∀ t, p ≤ t → t ≤ q → f t ≤ 0 := by
  have hformula : ∀ n, p + n ≤ q → f (p + n) = f p + (Int.ofNat n) * c := by
    intro n hn
    induction n with
    | zero => simp
    | succ n ih =>
      have hn' : p + n ≤ q := by omega
      have hs : p + n < q := by omega
      have hs' := hstep (p + n) (by omega) hs
      rw [show p + (n + 1) = (p + n) + 1 by omega, hs']
      rw [ih hn']
      simp [Int.natCast_succ, Int.add_mul, Int.one_mul, Int.add_assoc]
  intro t hpt htq
  have hn : p + (t - p) = t := by omega
  have hq' : p + (q - p) ≤ q := by omega
  have htform : f t = f p + (Int.ofNat (t - p)) * c := by
    calc
      f t = f (p + (t - p)) := by rw [hn]
      _ = f p + (Int.ofNat (t - p)) * c := hformula (t - p) (by omega)
  have hqform : f q = f p + (Int.ofNat (q - p)) * c := by
    have hnq : p + (q - p) = q := by omega
    calc
      f q = f (p + (q - p)) := by rw [hnq]
      _ = f p + (Int.ofNat (q - p)) * c := hformula (q - p) (by omega)
  by_cases hc : 0 ≤ c
  · have hlen : Int.ofNat (t - p) ≤ Int.ofNat (q - p) := by
      apply Int.ofNat_le.mpr
      omega
    have hprod := Int.mul_le_mul_of_nonneg_right hlen hc
    have hle : f t ≤ f q := by
      rw [htform, hqform]
      exact Int.add_le_add_left hprod (f p)
    exact Int.le_trans hle hq
  · have hc' : c ≤ 0 := by omega
    have hprod : Int.ofNat (t - p) * c ≤ 0 :=
      Int.mul_nonpos_of_nonneg_of_nonpos (Int.ofNat_nonneg _) hc'
    have hle : f t ≤ f p := by
      rw [htform]
      calc
        f p + (Int.ofNat (t - p)) * c ≤ f p + 0 := Int.add_le_add_left hprod (f p)
        _ = f p := by simp
    exact Int.le_trans hle hp

/-- A finite min-linear combination is nonpositive between consecutive
breakpoints whenever it is nonpositive at both endpoints. -/
theorem minLinear_nonpos_between_breakpoints {α : Type} [Fintype α]
    (coeff : α → Int) (breakpoint : α → Nat)
    (p q : Nat) (hp : minLinear coeff breakpoint p ≤ 0)
    (hq : minLinear coeff breakpoint q ≤ 0)
    (hbreak : ∀ i, breakpoint i ≤ p ∨ q ≤ breakpoint i) :
    ∀ t, p ≤ t → t ≤ q → minLinear coeff breakpoint t ≤ 0 := by
  let slope : Int := ∑ i, coeff i * (if breakpoint i ≤ p then 0 else 1)
  apply affine_interval_le (minLinear coeff breakpoint) p q slope
  · intro t hpt htq
    exact minLinear_step_constant coeff breakpoint p q t hpt htq hbreak
  · exact hp
  · exact hq
