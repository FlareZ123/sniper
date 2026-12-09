import Std

/-! Rational finite/truncated algebra for the positive moment construction.
The manuscript proves the complex/real entire-function and Banach-space bridge.
No claim is made that Std contains the required analytic machinery. -/
namespace ExactMoments3

def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | k+1 => psum f k + f k

def Box (x : Nat → Rat) (r : Rat) : Prop :=
  ∀ i, -r ≤ x i ∧ x i ≤ r

def Near (x y : Nat → Rat) (r : Rat) : Prop :=
  ∀ i, -r ≤ x i - y i ∧ x i - y i ≤ r

theorem sum_bounds (f g : Nat → Rat) (h : ∀ i, -g i ≤ f i ∧ f i ≤ g i) (k : Nat) :
    -psum g k ≤ psum f k ∧ psum f k ≤ psum g k := by
  induction k with
  | zero => simp [psum]
  | succ k ih =>
    have hk := h k
    simp only [psum]
    grind

theorem sum_scale (g : Nat → Rat) (r : Rat) (k : Nat) :
    psum (fun j => g j * r) k = psum g k * r := by
  induction k with
  | zero => simp [psum]
  | succ k ih =>
    simp only [psum, ih, Rat.add_mul]

theorem product_bounds (a x b r : Rat) (_hb : 0 ≤ b) (hr : 0 ≤ r)
    (ha : -b ≤ a ∧ a ≤ b) (hx : -r ≤ x ∧ x ≤ r) :
    -(b*r) ≤ a*x ∧ a*x ≤ b*r := by
  by_cases h : 0 ≤ a
  · have l := Rat.mul_le_mul_of_nonneg_left hx.1 h
    have u := Rat.mul_le_mul_of_nonneg_left hx.2 h
    have q := Rat.mul_le_mul_of_nonneg_right ha.2 hr
    grind
  · have hna : 0 ≤ -a := by grind
    have l := Rat.mul_le_mul_of_nonneg_left hx.1 hna
    have u := Rat.mul_le_mul_of_nonneg_left hx.2 hna
    have hh : -a ≤ b := by grind
    have q := Rat.mul_le_mul_of_nonneg_right hh hr
    grind

theorem row_bound (a b x : Nat → Rat) (r c : Rat) (k : Nat)
    (hr : 0 ≤ r) (hb : ∀ j, 0 ≤ b j)
    (ha : ∀ j, -b j ≤ a j ∧ a j ≤ b j) (hx : Box x r)
    (hs : psum b k ≤ c) :
    -(c*r) ≤ psum (fun j => a j*x j) k ∧ psum (fun j => a j*x j) k ≤ c*r := by
  have h := sum_bounds (fun j => a j*x j) (fun j => b j*r)
    (fun j => product_bounds (a j) (x j) (b j) r (hb j) hr (ha j) (hx j)) k
  rw [sum_scale] at h
  have q := Rat.mul_le_mul_of_nonneg_right hs hr
  grind

def iterate (T : (Nat → Rat) → Nat → Rat) : Nat → Nat → Rat
  | 0 => fun _ => 1
  | k+1 => T (iterate T k)

def budget : Nat → Rat
  | 0 => 1/8
  | k+1 => budget k / 16

theorem budget_nonneg (k : Nat) : 0 ≤ budget k := by
  induction k with
  | zero => simp [budget]; grind
  | succ k ih => simp only [budget]; grind

theorem budget_le (k : Nat) : budget k ≤ 1/8 := by
  induction k with
  | zero => simp [budget]
  | succ k ih => simp only [budget]; grind

/-- The row-norm contraction hypotheses, expressed without real completeness. -/
def Contract (T : (Nat → Rat) → Nat → Rat) : Prop :=
  ∀ x y r, 0 ≤ r → Near x y r → Near (T x) (T y) (r/16)

theorem iterates_positive (T : (Nat → Rat) → Nat → Rat) (hT : Contract T)
    (h0 : Near (T (fun _ => 1)) (fun _ => 1) (1/8)) (k : Nat) :
    Near (iterate T k) (fun _ => 1) (1/4) := by
  induction k with
  | zero => intro i; simp [iterate]; grind
  | succ k ih =>
    have hc := hT (iterate T k) (fun _ => 1) (1/4) (by grind) ih
    intro i
    have hci := hc i
    have h0i := h0 i
    simp only [iterate]
    grind

theorem successive_bound (T : (Nat → Rat) → Nat → Rat) (hT : Contract T)
    (h0 : Near (T (fun _ => 1)) (fun _ => 1) (1/8)) (k : Nat) :
    Near (iterate T (k+1)) (iterate T k) (budget k) := by
  induction k with
  | zero => exact h0
  | succ k ih =>
    exact hT (iterate T (k+1)) (iterate T k) (budget k) (budget_nonneg k) ih

/-- A finite tail is at most twice its first geometric budget, uniformly in length. -/
theorem finite_tail_bound (T : (Nat → Rat) → Nat → Rat) (hT : Contract T)
    (h0 : Near (T (fun _ => 1)) (fun _ => 1) (1/8)) (m k : Nat) :
    Near (iterate T (k+m)) (iterate T k) (2*budget k) := by
  induction m generalizing k with
  | zero =>
    intro i
    have h := budget_nonneg k
    simp only [Nat.add_zero]
    grind
  | succ m ih =>
    have hnext := ih (k+1)
    have hs := successive_bound T hT h0 k
    intro i
    have hn := hnext i
    have hsi := hs i
    have h := budget_nonneg k
    have heq : k+(m+1) = k+1+m := by omega
    rw [heq]
    simp only [budget] at hn
    grind

#print axioms sum_bounds
#print axioms sum_scale
#print axioms product_bounds
#print axioms row_bound
#print axioms budget_nonneg
#print axioms budget_le
#print axioms iterates_positive
#print axioms successive_bound
#print axioms finite_tail_bound
end ExactMoments3
