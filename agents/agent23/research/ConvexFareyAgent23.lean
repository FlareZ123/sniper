import Lean

/-- Convexity on [0,1], stated in barycentric form over exact rationals. -/
def ConvexOnUnit (f : Rat → Rat) : Prop :=
  ∀ x y θ : Rat,
    0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 1 →
    0 ≤ θ → θ ≤ 1 →
    f (θ * x + (1 - θ) * y) ≤ θ * f x + (1 - θ) * f y

/--
At a rational Farey cut of denominator b, the prefix orbit contains the
complete b-grid. For convex f with f(0)=0, its grid moment b*f(1/b)
decreases with b. Thus among internal Farey cuts, the least denominator
gives the largest convex gap-moment.
-/
theorem convex_grid_moment_antitone
    (f : Rat → Rat) (hconv : ConvexOnUnit f) (hzero : f 0 = 0)
    (n m : Rat) (hn0 : 0 < n) (hn1 : 1 ≤ n) (hm0 : 0 < m) (hnm : n ≤ m) :
    m * f (1 / m) ≤ n * f (1 / n) := by
  have hn_ne : n ≠ 0 := fun h => Rat.ne_of_lt hn0 h.symm
  have hm_ne : m ≠ 0 := fun h => Rat.ne_of_lt hm0 h.symm
  have hnum : m * (n / m) = n := by
    rw [Rat.div_def]
    calc
      m * (n * m⁻¹) = (m * n) * m⁻¹ := by rw [Rat.mul_assoc]
      _ = (n * m) * m⁻¹ := by rw [Rat.mul_comm m n]
      _ = n * (m * m⁻¹) := by rw [Rat.mul_assoc]
      _ = n := by rw [Rat.mul_inv_cancel m hm_ne, Rat.mul_one]
  have htheta0 : 0 ≤ n / m := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg (Rat.le_of_lt hn0) (Rat.le_of_lt (Rat.inv_pos.mpr hm0))
  have htheta1 : n / m ≤ 1 := by
    apply Rat.le_of_mul_le_mul_left (c := m) _ hm0
    calc
      m * (n / m) = n := hnum
      _ ≤ m := hnm
      _ = m * 1 := by rw [Rat.mul_one]
  have hx0 : 0 ≤ 1 / n := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr hn0))
  have hx1 : 1 / n ≤ 1 := by
    apply Rat.le_of_mul_le_mul_left (c := n) _ hn0
    calc
      n * (1 / n) = 1 := by rw [Rat.div_def, Rat.one_mul, Rat.mul_inv_cancel n hn_ne]
      _ ≤ n * 1 := by rw [Rat.mul_one]; exact hn1
  have hconvex := hconv (1 / n) 0 (n / m) hx0 hx1 (by decide) (by decide) htheta0 htheta1
  rw [hzero] at hconvex
  have hprod : n / m * (1 / n) = 1 / m := by
    rw [Rat.div_def, Rat.div_def]
    calc
      n * m⁻¹ * (1 * n⁻¹) = n * m⁻¹ * n⁻¹ := by rw [Rat.one_mul]
      _ = (n * n⁻¹) * m⁻¹ := by rw [Rat.mul_assoc, Rat.mul_comm m⁻¹ n⁻¹, ← Rat.mul_assoc]
      _ = m⁻¹ := by rw [Rat.mul_inv_cancel n hn_ne, Rat.one_mul]
      _ = 1 / m := by rw [Rat.div_def, Rat.one_mul]
  have heq : n / m * (1 / n) + (1 - n / m) * 0 = 1 / m := by
    rw [hprod, Rat.mul_zero, Rat.add_zero]
  rw [heq] at hconvex
  have hmul := Rat.mul_le_mul_of_nonneg_left hconvex (Rat.le_of_lt hm0)
  have hleft : m * (n / m * f (1 / n)) = n * f (1 / n) := by
    calc
      m * (n / m * f (1 / n)) = (m * (n / m)) * f (1 / n) := by rw [Rat.mul_assoc]
      _ = n * f (1 / n) := by rw [hnum]
  have hmul2 : m * f (1 / m) ≤ m * (n / m * f (1 / n)) := by
    simpa [Rat.mul_zero, Rat.add_zero] using hmul
  rw [hleft] at hmul2
  exact hmul2

#print axioms convex_grid_moment_antitone


/-- Length of the interval between the end of the odd chain and the first odd-chain point. -/
def twoChainFreeInterval (δ E : Rat) : Rat :=
  let X := (1 + δ) / 2
  (if E ≤ X then E else X) - (if 0 ≤ X + E - 1 then X + E - 1 else 0)

/--
For step drift δ≤1/8 and even-chain extent E in [1/4,3/4], the
odd-chain-free interval has length at least 1/4 (hence at least 2δ).
-/
theorem two_chain_free_interval_ge_quarter
    (δ E : Rat) (hδ0 : 0 ≤ δ) (hδ8 : δ ≤ 1 / 8)
    (hE0 : 1 / 4 ≤ E) (hE1 : E ≤ 3 / 4) :
    1 / 4 ≤ twoChainFreeInterval δ E := by
  have hX0 : (1 : Rat) / 2 ≤ (1 + δ) / 2 := by grind
  have hX1 : (1 + δ) / 2 ≤ 9 / 16 := by grind
  unfold twoChainFreeInterval
  dsimp
  by_cases h1 : E ≤ (1 + δ) / 2
  · by_cases h2 : 0 ≤ (1 + δ) / 2 + E - 1
    · simp [h1, h2]
      grind
    · simp [h1, h2]
      grind
  · by_cases h2 : 0 ≤ (1 + δ) / 2 + E - 1
    · simp [h1, h2]
      grind
    · simp [h1, h2]
      grind

theorem two_chain_free_interval_ge_two_delta
    (δ E : Rat) (hδ0 : 0 ≤ δ) (hδ8 : δ ≤ 1 / 8)
    (hE0 : 1 / 4 ≤ E) (hE1 : E ≤ 3 / 4) :
    2 * δ ≤ twoChainFreeInterval δ E := by
  have hδ : 2 * δ ≤ (1 : Rat) / 4 := by grind
  exact le_trans hδ (two_chain_free_interval_ge_quarter δ E hδ0 hδ8 hE0 hE1)

#print axioms two_chain_free_interval_ge_two_delta
