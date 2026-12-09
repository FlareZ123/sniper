import Std

/-! Exact rational bookkeeping for the normalized moment-system proof.
The analytic Gaussian, infinite sums, and Banach-space bridge are in the
manuscript; this file does not model real or complex entire functions. -/
namespace EntireCell21

def absQ (x : Rat) : Rat := if x < 0 then -x else x

theorem absQ_nonneg (x : Rat) : 0 ≤ absQ x := by
  unfold absQ
  split <;> grind

theorem absQ_le_iff (x r : Rat) : absQ x ≤ r ↔ -r ≤ x ∧ x ≤ r := by
  unfold absQ
  split <;> grind

theorem absQ_add_le (x y : Rat) : absQ (x+y) ≤ absQ x + absQ y := by
  have hx := (absQ_le_iff x (absQ x)).mp Rat.le_refl
  have hy := (absQ_le_iff y (absQ y)).mp Rat.le_refl
  apply (absQ_le_iff _ _).mpr
  grind

theorem absQ_mul_le (x y : Rat) (r s : Rat)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (hx : absQ x ≤ r) (hy : absQ y ≤ s) :
    absQ (x*y) ≤ r*s := by
  have hab : absQ (x*y) = absQ x * absQ y := by
    by_cases hx0 : x < 0
    · by_cases hy0 : y < 0
      · have hn : 0 ≤ (-x) * (-y) := Rat.mul_nonneg (by grind) (by grind)
        have he : (-x) * (-y) = x*y := by rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg]
        have hp : ¬ x*y < 0 := by grind
        simp [absQ, hx0, hy0, hp, he]
      · have hn : 0 ≤ (-x) * y := Rat.mul_nonneg (by grind) (by grind)
        have he : (-x) * y = -(x*y) := Rat.neg_mul _ _
        by_cases hp : x*y < 0
        · simp [absQ, hx0, hy0, hp, he]
        · have hz : x*y = 0 := by grind
          simp [absQ, hx0, hy0, hp, he, hz]
    · by_cases hy0 : y < 0
      · have hn : 0 ≤ x * (-y) := Rat.mul_nonneg (by grind) (by grind)
        have he : x * (-y) = -(x*y) := Rat.mul_neg _ _
        by_cases hp : x*y < 0
        · simp [absQ, hx0, hy0, hp, he]
        · have hz : x*y = 0 := by grind
          simp [absQ, hx0, hy0, hp, he, hz]
      · have hn : 0 ≤ x*y := Rat.mul_nonneg (by grind) (by grind)
        have hp : ¬ x*y < 0 := by grind
        simp [absQ, hx0, hy0, hp]
  rw [hab]
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hx (absQ_nonneg y))
    (Rat.mul_le_mul_of_nonneg_left hy hr)

/-- A finite row with nonnegative entrywise bounds is bounded by the
    row sum times a uniform coefficient bound. -/
def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => psum f n + f n

theorem row_bound (a c b : Nat → Rat) (n : Nat) (R : Rat)
    (hR : 0 ≤ R) (hb : ∀ j, 0 ≤ b j)
    (ha : ∀ j, absQ (a j) ≤ b j) (hc : ∀ j, absQ (c j) ≤ R) :
    absQ (psum (fun j => a j * c j) n) ≤ psum b n * R := by
  induction n with
  | zero => simp [psum, absQ]
  | succ n ih =>
    simp only [psum]
    have h1 := absQ_add_le (psum (fun j => a j * c j) n) (a n * c n)
    have h2 := absQ_mul_le (a n) (c n) (b n) R (hb n) hR (ha n) (hc n)
    grind

/-- Scalar bound used to keep the real coefficients strictly positive.
    If e ≤ 1/32 and d ≤ 1/32 + 2e, then the total displacement
    of the exact inverse from a nominal coefficient in [1,3] is < 1. -/
theorem positive_inverse_margin (e D delta : Rat)
    (he : 0 ≤ e) (hsmall : e ≤ 1/32)
    (hD : 0 ≤ D) (hDmax : D ≤ 1/32 + 2*e)
    (hdelta : 0 ≤ delta) (hineq : (1-e)*delta ≤ D + 3*e) :
    delta < 1 := by
  by_cases h : delta < 1
  · exact h
  have h1 : 1 ≤ delta := by grind
  have h2 : 1-e ≤ (1-e)*delta := by
    have hnon : 0 ≤ 1-e := by grind
    have hp := Rat.mul_le_mul_of_nonneg_left h1 hnon
    simpa using hp
  grind

theorem coefficient_positive (t c delta : Rat)
    (ht : 1 ≤ t) (hd : delta < 1) (hc : absQ (c-t) ≤ delta) : 0 < c := by
  have h := (absQ_le_iff _ _).mp hc
  grind

/-- The nonzero sample criterion and exact cell prescription telescope
    for every finite endpoint after the first. -/
def target (s : Nat → Rat) (j : Nat) : Rat :=
  if j = 0 then s 0 + s 1 else s (j+1)

theorem exact_prefix (s : Nat → Rat) (n : Nat) :
    psum (target s) (n+1) = psum s (n+2) := by
  induction n with
  | zero => simp [psum, target, Rat.zero_add]
  | succ n ih =>
    change psum (target s) (n+1) + target s (n+1) = psum s (n+2) + s (n+2)
    rw [ih]
    have h : n+1 ≠ 0 := by omega
    simp [target, h]

#print axioms absQ_nonneg
#print axioms absQ_le_iff
#print axioms absQ_add_le
#print axioms absQ_mul_le
#print axioms row_bound
#print axioms positive_inverse_margin
#print axioms coefficient_positive
#print axioms exact_prefix
end EntireCell21
