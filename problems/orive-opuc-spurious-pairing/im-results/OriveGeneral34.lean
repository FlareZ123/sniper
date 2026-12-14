import Std

/-! Supporting algebra for the all-real-exponent interior-Cauchy theorem.
Generic commutative rings and ordered fields, not just numerical samples.
Complex analysis, integration by parts and the MFS asymptotics are proved or
cited in the adjacent manuscript, not formalized here. -/
namespace OriveGeneral34
open Lean.Grind Std

-- A genuinely arbitrary-degree divided-difference certificate.
def diffPow {K : Type} [CommRing K] (t z : K) : Nat → K
  | 0 => 0
  | n+1 => t^n + z * diffPow t z n

theorem diffPow_factor {K : Type} [CommRing K] (t z : K) (n : Nat) :
    (t-z)*diffPow t z n = t^n-z^n := by
  induction n with
  | zero =>
    simp only [diffPow, Semiring.pow_zero, Semiring.mul_zero]
    grind
  | succ n ih =>
    simp only [diffPow, Semiring.pow_succ]
    have h : (t-z)*(t^n+z*diffPow t z n) = (t-z)*t^n+z*((t-z)*diffPow t z n) := by grind
    rw [h, ih]
    grind

attribute [local instance] Semiring.natCast

theorem diffPow_diagonal {K : Type} [CommRing K] (z : K) (n : Nat) :
    diffPow z z (n+1) = ((n+1 : Nat) : K)*z^n := by
  induction n with
  | zero => simp [diffPow, Semiring.pow_zero, Semiring.natCast_one, Semiring.mul_zero,
      Semiring.add_zero, Semiring.one_mul]
  | succ n ih =>
    -- Use the induction hypothesis before unfolding its inner diffPow.
    have h : diffPow z z (n+1+1) = z^(n+1) + z*diffPow z z (n+1) := rfl
    rw [h, ih]
    simp only [Semiring.pow_succ, Semiring.natCast_succ]
    grind

-- Algebraic diagonal cancellation in the integration-by-parts numerator.
theorem determinantDiagonal {K : Type} [CommRing K] (p dp a da b : K) :
    p*(da-da)*p + p*a*dp - a*dp*p + p*(b-b)*p = 0 := by grind

-- Source determinant, with A=z*Q and the polynomial Pearson coefficient B.
-- hf: z*f'/f = g, hH: z*H'/H = h.
theorem partnerInterior {K : Type} [Field K] (z Q P dP H dH n alpha g h : K)
    (hH : z*dH = H*h) :
    z*Q*P*dH-z*Q*dP*H-Q*(-(n+alpha)+2*g)*P*H =
      Q*H*((n+alpha+h-2*g)*P-z*dP) := by grind

-- Exact factoring at a simple root for any polynomial or holomorphic family.
theorem separatedEquation {K : Type} [CommRing K] (n b z lambda k : K) :
    (n+b)*(z-lambda)-z*((z-lambda)*k+1) =
      (n+b-1-z*k)*(z-lambda)-lambda := by grind

-- Universal cluster formula before the analytic limits, with the factor B
-- and product-rule expression dP = B*dp+dB*p.
theorem factorCluster {K : Type} [CommRing K] (n b z B dB p dp : K) :
    (n+b)*(B*p)-z*(B*dp+dB*p) =
      B*((n+b)*p-z*dp)-z*dB*p := by grind

section Ordered
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Real coordinate of a reciprocal in any linearly ordered field, including
-- a model of real numbers; no rational-density assumption.
def realReciprocal (uv : R × R) : R := uv.1 / (uv.1*uv.1+uv.2*uv.2)

theorem reciprocalPositive (u v : R) (hu : 1 ≤ u) :
    0 < realReciprocal (u,v) := by
  have hu0 : 0 < u := Preorder.lt_of_lt_of_le OrderedRing.zero_lt_one hu
  have hsq : 0 < u*u := OrderedRing.mul_pos hu0 hu0
  have hv : 0 ≤ v*v := by
    have hh := OrderedRing.sq_nonneg (a := v)
    rw [Semiring.pow_two] at hh
    exact hh
  have hd : 0 < u*u+v*v := by grind
  rw [realReciprocal, Field.div_eq_mul_inv]
  exact OrderedRing.mul_pos hu0 (Field.IsOrdered.inv_pos_iff.mpr hd)

theorem reciprocalSelf : realReciprocal (R := R) (1,0) = 1 := by
  simp [realReciprocal, Field.div_eq_mul_inv, Semiring.mul_one, Semiring.mul_zero,
    Semiring.add_zero, Field.inv_one]

theorem sumNonneg (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp [List.sum_nil]
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by intro y hy; exact h y (by simp [hy])
    have hs := ih ht
    rw [List.sum_cons]
    grind

theorem sumPositive (xs : List R) (hne : xs ≠ []) (h : ∀ x ∈ xs, 0 < x) : 0 < xs.sum := by
  cases xs with
  | nil => exact False.elim (hne rfl)
  | cons x xs =>
    have hx : 0 < x := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by
      intro y hy
      exact Preorder.le_of_lt (h y (by simp [hy]))
    have hs := sumNonneg xs ht
    rw [List.sum_cons]
    grind

-- Arbitrary finite cluster; formal ordered-field version of the extremal
-- root obstruction, not restricted to rational coordinates.
theorem extremalCluster (others : List (R × R)) (hne : others ≠ [])
    (h : ∀ uv ∈ others, 1 ≤ uv.1) :
    1 < (((1,0) :: others).map realReciprocal).sum := by
  have hn : others.map realReciprocal ≠ [] := by
    cases others with
    | nil => exact False.elim (hne rfl)
    | cons a xs => simp
  have hp : ∀ x ∈ others.map realReciprocal, 0 < x := by
    intro x hx
    obtain ⟨uv, huv, rfl⟩ := List.mem_map.mp hx
    exact reciprocalPositive uv.1 uv.2 (h uv huv)
  have hs := sumPositive (others.map realReciprocal) hn hp
  rw [List.map_cons, List.sum_cons, reciprocalSelf]
  grind
end Ordered

#print axioms diffPow_factor
#print axioms diffPow_diagonal
#print axioms determinantDiagonal
#print axioms partnerInterior
#print axioms separatedEquation
#print axioms factorCluster
#print axioms reciprocalPositive
#print axioms reciprocalSelf
#print axioms sumNonneg
#print axioms sumPositive
#print axioms extremalCluster
end OriveGeneral34
