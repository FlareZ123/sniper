import Std

namespace Theta31

-- All finite algebra uses exact rational arithmetic; the analytic argument is separate.
def sumRange (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumRange f n + f n

def prodRange (f : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => prodRange f n * f n

-- Finite sum of shift differences, no monotonicity needed for identity.
theorem sumAppend (f : Nat → Rat) (m k : Nat) :
    sumRange f (m+k) = sumRange f m + sumRange (fun i => f (m+i)) k := by
  induction k with
  | zero => simp [sumRange, Rat.add_zero]
  | succ k ih =>
    rw [Nat.add_succ, sumRange, ih, sumRange, Rat.add_assoc]

theorem sumSub (f g : Nat → Rat) (m : Nat) :
    sumRange (fun i => f i - g i) m = sumRange f m - sumRange g m := by
  induction m with
  | zero => simp [sumRange, Rat.sub_self]
  | succ m ih =>
    simp only [sumRange, ih]
    grind

theorem sumShift (f : Nat → Rat) (m k : Nat) :
    sumRange (fun i => f i - f (i+k)) m =
      sumRange f k - sumRange (fun i => f (m+i)) k := by
  have h := sumAppend f m k
  have h' := sumAppend f k m
  rw [Nat.add_comm k m, h] at h'
  simp only [Nat.add_comm k] at h'
  rw [sumSub]
  grind

-- Monotone nonnegative shifted sequence loses at most its initial block.
theorem sumRange_nonneg (f : Nat → Rat) (h : ∀ i, 0 ≤ f i) (m : Nat) :
    0 ≤ sumRange f m := by
  induction m with
  | zero => simp [sumRange]
  | succ m ih => exact Rat.add_nonneg ih (h m)

theorem sumRange_le (f g : Nat → Rat) (h : ∀ i, i < m → f i ≤ g i) :
    sumRange f m ≤ sumRange g m := by
  induction m with
  | zero => simp [sumRange]
  | succ m ih =>
    simp only [sumRange]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h m (by omega)
    exact Rat.le_trans ((Rat.add_le_add_right).2 h1) ((Rat.add_le_add_left).2 h2)

theorem sumShift_bound (f : Nat → Rat) (hf : ∀ i, 0 ≤ f i) (m k : Nat) :
    sumRange (fun i => f i - f (i+k)) m ≤ sumRange f k := by
  rw [sumShift]
  have h := sumRange_nonneg (fun i => f (m+i)) (fun i => hf _) k
  grind

-- Weighted multiplicative coefficient comparison, product of nonnegative terms.
theorem prod_nonneg (f : Nat → Rat) (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ prodRange f n := by
  induction n with
  | zero => change (0 : Rat) ≤ 1; decide
  | succ n ih => exact Rat.mul_nonneg (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem prod_le (f g : Nat → Rat) (hf : ∀ i, i < n → 0 ≤ f i)
    (h : ∀ i, i < n → f i ≤ g i) : prodRange f n ≤ prodRange g n := by
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
    simp only [prodRange]
    have a := ih (fun i hi => hf i (by omega)) (fun i hi => h i (by omega))
    have b := h n (by omega)
    have c := prod_nonneg f (n:=n) (fun i hi => hf i (by omega))
    have d := Rat.le_trans (hf n (by omega)) b
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left b c) (Rat.mul_le_mul_of_nonneg_right a d)

theorem pow_le (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (k : Nat) : x^k ≤ y^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hxy (Rat.pow_nonneg hx))
      (Rat.mul_le_mul_of_nonneg_right ih (Rat.le_trans hx hxy))

def natSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => natSum f n + f n

theorem pow_add (x : Rat) (m n : Nat) : x^(m+n) = x^m * x^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem prod_const_pow (x : Rat) (w : Nat → Nat) (n : Nat) :
    prodRange (fun i => x^(w i)) n = x^(natSum w n) := by
  induction n with
  | zero => simp [prodRange, natSum]
  | succ n ih => rw [prodRange, natSum, ih, pow_add]

theorem weighted_sandwich (v : Nat → Rat) (w : Nat → Nat) (n : Nat) (lo hi : Rat)
    (hl : 0 ≤ lo) (h : ∀ i, i < n → lo ≤ v i ∧ v i ≤ hi) :
    lo^(natSum w n) ≤ prodRange (fun i => v i ^ w i) n ∧
      prodRange (fun i => v i ^ w i) n ≤ hi^(natSum w n) := by
  constructor
  · rw [← prod_const_pow]
    exact prod_le _ _ (fun i _ => Rat.pow_nonneg hl) (fun i hi => pow_le lo (v i) hl (h i hi).1 _)
  · rw [← prod_const_pow]
    exact prod_le _ _ (fun i hi => Rat.pow_nonneg (Rat.le_trans hl (h i hi).1))
      (fun i hi => pow_le (v i) _ (Rat.le_trans hl (h i hi).1) (h i hi).2 _)

-- Exact triangular exponent of the shifted Laurent coefficient product.
theorem triangular (k : Nat) : 2 * natSum (fun i => i+1) k = k*(k+1) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [natSum]; grind

-- Integer exponent for squared coefficients on the geometric-mean circle.
theorem squared_exponent (k : Nat) : (k+1) + 2 * natSum (fun i => i+1) k = (k+1)*(k+1) := by
  rw [triangular]; grind

-- Each shifted coefficient is trapped between two samples of a monotone model.
theorem right_error_bound (g e : Nat → Rat) (k m : Nat)
    (hg : ∀ i, 0 ≤ g i) (h : ∀ i, g (i+k) ≤ e i ∧ e i ≤ g i) :
    sumRange (fun i => g i - e i) m ≤ sumRange g k := by
  have h1 := sumRange_le (m:=m) (fun i => g i - e i) (fun i => g i - g (i+k)) (by
    intro i hi; have hh := (h i).1; grind)
  exact Rat.le_trans h1 (sumShift_bound g hg m k)

theorem left_error_bound (g e : Nat → Rat) (k m : Nat)
    (hg : ∀ i, 0 ≤ g i) (h : ∀ i, g (i+k) ≤ e i ∧ e i ≤ g i) :
    sumRange (fun i => e i - g (i+k)) m ≤ sumRange g k := by
  have h1 := sumRange_le (m:=m) (fun i => e i - g (i+k)) (fun i => g i - g (i+k)) (by
    intro i hi; have hh := (h i).2; grind)
  exact Rat.le_trans h1 (sumShift_bound g hg m k)

-- Negative Laurent offsets absent before the first index contribute an initial block.
theorem missing_bound (g : Nat → Rat) (k : Nat) (hg : ∀ i, g (i+1) ≤ g i) :
    sumRange (fun i => g (i+1)) k ≤ sumRange g k := by
  exact sumRange_le _ _ (fun i _ => hg i)

theorem total_error_bound (g eR eL : Nat → Rat) (k mR mL : Nat)
    (hg : ∀ i, 0 ≤ g i)
    (hr : ∀ i, g (i+k) ≤ eR i ∧ eR i ≤ g i)
    (hl : ∀ i, g (i+k) ≤ eL i ∧ eL i ≤ g i) :
    sumRange (fun i => g i - eR i) mR +
    sumRange (fun i => eL i - g (i+k)) mL +
    sumRange g k ≤ 3 * sumRange g k := by
  have a := right_error_bound g eR k mR hg hr
  have b := left_error_bound g eL k mL hg hl
  grind

-- A bad block of k missing circles has k+1 zeros, at most 2k if k>0.
theorem bad_block (k : Nat) (h : 0 < k) : k+1 ≤ 2*k := by omega

theorem bad_blocks (ks : List Nat) (h : ∀ k ∈ ks, 0 < k) :
    (ks.map (fun k => k+1)).sum ≤ 2 * ks.sum := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    simp only [List.map_cons, List.sum_cons]
    have hk := h k (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    have hh := bad_block k hk
    omega

#print axioms sumShift
#print axioms right_error_bound
#print axioms left_error_bound
#print axioms total_error_bound
#print axioms bad_blocks
#print axioms sumShift_bound
#print axioms prod_le
#print axioms weighted_sandwich
#print axioms triangular
#print axioms squared_exponent
end Theta31
