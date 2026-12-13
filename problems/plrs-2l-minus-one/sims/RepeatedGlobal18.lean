import Std

namespace RepeatedGlobal18

-- A finite sum, used for both projection and support counting.
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

def countN (f : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => countN f n + if f n then 1 else 0

theorem sumN_zero (f : Nat → Int) (n : Nat)
    (h : ∀ i, i < n → f i = 0) : sumN f n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, ih (fun i hi => h i (by omega)), h n (by omega)]
    omega

theorem countN_pos_of_hit (f : Nat → Bool) (n i : Nat)
    (hi : i < n) (hf : f i = true) : 1 ≤ countN f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [countN]
    by_cases h : i = n
    · subst i
      simp [hf]
    · have hlt : i < n := by omega
      have := ih hlt
      omega

-- Nonzero projection of each fiber forces a nonzero entry in that fiber.
theorem projection_hit (f weight : Nat → Int) (q : Nat)
    (h : sumN (fun i => weight i * f i) q ≠ 0) :
    ∃ i, i < q ∧ f i ≠ 0 := by
  by_cases hn : ∃ i, i < q ∧ f i ≠ 0
  · exact hn
  · exfalso
    apply h
    apply sumN_zero
    intro i hi
    have hz : f i = 0 := by
      by_cases hne : f i = 0
      · exact hne
      · exact False.elim (hn ⟨i, hi, hne⟩)
    simp [hz]

def sumNatN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumNatN f n + f n

theorem sumNatN_lower (f : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → 1 ≤ f i) : n ≤ sumNatN f n := by
  induction n with
  | zero => simp [sumNatN]
  | succ n ih =>
    rw [sumNatN]
    have hp := ih (fun i hi => h i (by omega))
    have hq := h n (by omega)
    omega

-- Exact support fraction lower bound on a rectangular product: a nonzero
-- weighted projection on each outside fiber gives at least 1/M of all points,
-- when the inside fiber has size q <= M.  The analytic ANOVA decomposition
-- supplies the nonzero projection premise.
theorem fiber_support (f : Nat → Nat → Int) (weight : Nat → Int)
    (n q M : Nat) (hq : q ≤ M)
    (h : ∀ o, o < n → sumN (fun i => weight i * f o i) q ≠ 0) :
    q * n ≤ M * sumNatN (fun o => countN (fun i => decide (f o i ≠ 0)) q) n := by
  have hc : ∀ o, o < n → 1 ≤ countN (fun i => decide (f o i ≠ 0)) q := by
    intro o ho
    obtain ⟨i, hi, hne⟩ := projection_hit (f o) weight q (h o ho)
    exact countN_pos_of_hit _ q i hi (by simp [hne])
  exact Nat.le_trans (Nat.mul_le_mul_right n hq) (Nat.mul_le_mul_left M (sumNatN_lower _ n hc))

-- A lower bound -eps and a shift error of eps imply the absolute-value bound
-- used for each term of the sampled leading-coefficient finite difference.
theorem sample_abs (x y eps : Int) (_he : 0 ≤ eps) (hx : -eps ≤ x)
    (_hy : -eps ≤ y) (hd1 : y - x ≤ eps) (hd2 : x - y ≤ eps) :
    (if 0 ≤ y then y else -y) ≤ x + 3 * eps := by
  split <;> omega

-- Integer-scaled mass and sample budget arithmetic; no divisions required.
theorem budget_gate (g M : Int) (hg : 1 ≤ g) (hM : M = 4*g+4) :
    3*g + 3 ≤ M ∧ 3*g+1 < M+1 := by omega

theorem selector_deficit (g M K : Int) (hg : 1 ≤ g)
    (hM : M = 4*g+4) (hK : K = 16*(M+1)) : 16*(3*g)+1 < K := by omega

#print axioms projection_hit
#print axioms fiber_support
#print axioms sample_abs
#print axioms budget_gate
#print axioms selector_deficit

end RepeatedGlobal18
