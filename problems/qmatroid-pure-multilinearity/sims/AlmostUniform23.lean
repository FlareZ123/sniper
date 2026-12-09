import Std

/-! Formal power series coefficient operator for multiplication by 1-a*t.
This verifies the infinite coefficient-cancellation step used in the
rank-distribution obstruction. No finite-size bound on Q or the factor list. -/
namespace AlmostUniform23

def diff (a : Int) (f : Nat → Int) : Nat → Int
  | 0 => f 0
  | k+1 => f (k+1) - a * f k

def applyFactors : List Int → (Nat → Int) → Nat → Int
  | [], f => f
  | a::as, f => diff a (applyFactors as f)

def seq (Q : Int) (k : Nat) : Int := Q^k - 1

def unit : Nat → Int
  | 0 => 1
  | _+1 => 0

def shift (f : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => f k

def scale (c : Int) (f : Nat → Int) : Nat → Int := fun k => c * f k

theorem diff_comm (a b : Int) (f : Nat → Int) : diff a (diff b f) = diff b (diff a f) := by
  funext k
  cases k with
  | zero => rfl
  | succ k =>
    cases k with
    | zero => simp [diff]; omega
    | succ k => simp [diff, Int.mul_sub, Int.mul_left_comm]; omega

theorem diff_shift (a : Int) (f : Nat → Int) : diff a (shift f) = shift (diff a f) := by
  funext k
  cases k with
  | zero => rfl
  | succ k => cases k <;> simp [diff, shift]

theorem diff_scale (a c : Int) (f : Nat → Int) : diff a (scale c f) = scale c (diff a f) := by
  funext k
  cases k with
  | zero => rfl
  | succ k => simp [diff, scale, Int.mul_sub, Int.mul_left_comm]

theorem factors_shift (as : List Int) (f : Nat → Int) : applyFactors as (shift f) = shift (applyFactors as f) := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [applyFactors, ih, diff_shift]

theorem factors_scale (as : List Int) (c : Int) (f : Nat → Int) : applyFactors as (scale c f) = scale c (applyFactors as f) := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [applyFactors, ih, diff_scale]

theorem factors_diff (as : List Int) (a : Int) (f : Nat → Int) : applyFactors as (diff a f) = diff a (applyFactors as f) := by
  induction as with
  | nil => rfl
  | cons b as ih => simp only [applyFactors, ih]; exact diff_comm b a _

theorem endpoint_cancel (Q : Int) : diff Q (diff 1 (seq Q)) = shift (scale (Q-1) unit) := by
  funext k
  cases k with
  | zero => simp [diff, seq, shift]
  | succ k =>
    cases k with
    | zero => simp [diff, seq, shift, scale, unit, Int.pow_succ]
    | succ k =>
      simp [diff, seq, shift, scale, unit, Int.pow_succ, Int.mul_sub, Int.mul_comm]
      omega

theorem all_width_n_minus_one_coefficients (Q : Int) (middle : List Int) :
    applyFactors (1 :: middle ++ [Q]) (seq Q) =
      shift (scale (Q-1) (applyFactors middle unit)) := by
  change diff 1 (applyFactors (middle ++ [Q]) (seq Q)) = _
  have append_last : ∀ (xs : List Int) (f : Nat → Int), applyFactors (xs ++ [Q]) f = applyFactors xs (diff Q f) := by
    intro xs f
    induction xs with
    | nil => rfl
    | cons a xs ih => simp only [List.cons_append, applyFactors, ih]
  rw [append_last]
  rw [← factors_diff middle 1 (diff Q (seq Q)), diff_comm 1 Q, endpoint_cancel, factors_shift, factors_scale]

#print axioms diff_comm
#print axioms endpoint_cancel
#print axioms all_width_n_minus_one_coefficients
end AlmostUniform23

namespace AlmostUniform23

def dilate (q : Int) (f : Nat → Int) : Nat → Int := fun k => q^k * f k

def mid (q : Int) : Nat → List Int
  | 0 => []
  | n+1 => q :: (mid q n).map (q * ·)

def gauss (q : Int) : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => q^(k+1)*gauss q n (k+1) + gauss q n k

def weight (q : Int) : Nat → Int
  | 0 => 1
  | k+1 => -(q^(k+1)) * weight q k

theorem diff_dilate (q a : Int) (f : Nat → Int) :
    diff (q*a) (dilate q f) = dilate q (diff a f) := by
  funext k
  cases k with
  | zero => rfl
  | succ k => simp [diff, dilate, Int.pow_succ, Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem dilate_unit (q : Int) : dilate q unit = unit := by
  funext k
  cases k <;> simp [dilate, unit]

theorem factors_dilate (q : Int) (as : List Int) (f : Nat → Int) :
    applyFactors (as.map (q * ·)) (dilate q f) = dilate q (applyFactors as f) := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [List.map_cons, applyFactors, ih, diff_dilate]

theorem mid_coefficient (q : Int) (n k : Nat) :
    applyFactors (mid q n) unit k = weight q k * gauss q n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [mid, applyFactors, unit, weight, gauss]
  | succ n ih =>
    have h : applyFactors ((mid q n).map (q * ·)) unit = dilate q (applyFactors (mid q n) unit) := by
      rw [← factors_dilate, dilate_unit]
    cases k with
    | zero => simp [mid, applyFactors, h, diff, dilate, weight, gauss, ih]; cases n <;> rfl
    | succ k =>
      simp only [mid, applyFactors, h, diff, dilate, ih, weight, gauss]
      rw [Int.pow_succ]
      grind

theorem weight_nonzero (q : Int) (hq : q ≠ 0) (k : Nat) : weight q k ≠ 0 := by
  induction k with
  | zero => simp [weight]
  | succ k ih => simp [weight, Int.mul_eq_zero, ih, Int.pow_ne_zero hq]

theorem gauss_nonnegative (q : Int) (hq : 0 ≤ q) (n k : Nat) : 0 ≤ gauss q n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [gauss]
  | succ n ih =>
    cases k with
    | zero => simp [gauss]
    | succ k => exact Int.add_nonneg (Int.mul_nonneg (Int.pow_nonneg hq) (ih _)) (ih _)

theorem gauss_positive (q : Int) (hq : 0 ≤ q) (n k : Nat) (hk : k ≤ n) : 0 < gauss q n k := by
  induction n generalizing k with
  | zero =>
    have he : k = 0 := by omega
    subst k
    simp [gauss]
  | succ n ih =>
    cases k with
    | zero => simp [gauss]
    | succ k =>
      have h := ih k (by omega)
      have h2 := Int.mul_nonneg (Int.pow_nonneg (m := k+1) hq) (gauss_nonnegative q hq n (k+1))
      simp only [gauss]; omega

theorem gauss_gt_one (q : Int) (hq : 0 < q) (n k : Nat) (hk : 0 < k) (hkn : k < n) : 1 < gauss q n k := by
  cases n with
  | zero => omega
  | succ n =>
    cases k with
    | zero => omega
    | succ k =>
      have h1 := gauss_positive q (by omega) n (k+1) (by omega)
      have h2 := gauss_positive q (by omega) n k (by omega)
      have h3 := Int.pow_pos (m := k+1) hq
      have h4 := Int.mul_pos h3 h1
      simp only [gauss]; omega

/- The rank-n coefficient of the putative code is zero. Its uniform part is
   the coefficient on the left; t exceptional spaces contribute the displayed
   correction. This forces the Gaussian count, not just its nonvanishing. -/
theorem forced_exception_count (q Q : Int) (middleCount k : Nat) (hq : q ≠ 0) (hQ : Q ≠ 1) (t : Int)
    (h : applyFactors (1 :: mid q middleCount ++ [Q]) (seq Q) (k+1)
         - (Q-1)*weight q k*t = 0) : t = gauss q middleCount k := by
  rw [all_width_n_minus_one_coefficients] at h
  simp only [shift, scale, mid_coefficient] at h
  have hz : (Q-1)*weight q k*(gauss q middleCount k - t) = 0 := by
    rw [Int.mul_sub, Int.mul_assoc (Q-1) (weight q k) (gauss q middleCount k)]; exact h
  have h1 : (Q-1) ≠ 0 := by omega
  have h2 := weight_nonzero q hq k
  simp [Int.mul_eq_zero, h1, h2] at hz
  omega

theorem single_exception_impossible (q Q : Int) (middleCount k : Nat) (hq : 1 < q) (hQ : Q ≠ 1)
    (hk : 0 < k) (hkn : k < middleCount) :
    applyFactors (1 :: mid q middleCount ++ [Q]) (seq Q) (k+1)
         - (Q-1)*weight q k ≠ 0 := by
  intro h
  have h' : applyFactors (1 :: mid q middleCount ++ [Q]) (seq Q) (k+1)
         - (Q-1)*weight q k*1 = 0 := by simpa using h
  have hh := forced_exception_count q Q middleCount k (by omega) hQ 1 h'
  have hg := gauss_gt_one q (by omega) middleCount k hk hkn
  omega

#print axioms mid_coefficient
#print axioms gauss_gt_one
#print axioms forced_exception_count
#print axioms single_exception_impossible
end AlmostUniform23
