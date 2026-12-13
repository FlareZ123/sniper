import Std

/-! Finite algebraic core of the sharp critical-deficit theorem for log divisors.
    Integer weights may be arbitrary common-denominator scalings of nonnegative
    log masses. Analytic/logarithmic and PNT steps remain in the manuscript. -/
namespace NickersonCritical33

-- A prime power p^a contributes a(a+2)(log p)^2 to 12 Var.
def mass (a b : Nat) : Nat := a*b
def var12 (a b : Nat) : Nat := a*(a+2)*b*b

theorem variance_le_three_mass_sq (a b : Nat) (ha : 1 ≤ a) :
    var12 a b ≤ 3 * (mass a b)^2 := by
  have h : a+2 ≤ 3*a := by omega
  have h' := Nat.mul_le_mul_right (b*b) (Nat.mul_le_mul_left a h)
  unfold var12 mass
  grind

theorem repeated_variance_le_two_mass_sq (a b : Nat) (ha : 2 ≤ a) :
    var12 a b ≤ 2 * (mass a b)^2 := by
  have h : a+2 ≤ 2*a := by omega
  have h' := Nat.mul_le_mul_right (b*b) (Nat.mul_le_mul_left a h)
  unfold var12 mass
  grind

theorem single_prime_equality (b : Nat) : var12 1 b = 3*b^2 := by
  unfold var12
  grind

-- Sum of squares has the correct, sharp coefficient one.
def squares (l : List Nat) : Nat := (l.map fun x => x*x).sum

theorem sum_squares_le (l : List Nat) : squares l ≤ l.sum*l.sum := by
  induction l with
  | nil => simp [squares]
  | cons x xs ih =>
    simp [squares] at ih ⊢
    have he : (x+xs.sum)*(x+xs.sum) = x*x+xs.sum*xs.sum+2*x*xs.sum := by grind
    rw [he]
    omega

-- A near-equality in the square bound forces a single large summand.
theorem sum_squares_le_max_times_sum (l : List Nat) (m : Nat)
    (hm : ∀ x ∈ l, x ≤ m) : squares l ≤ m*l.sum := by
  induction l with
  | nil => simp [squares]
  | cons x xs ih =>
    have hx : x ≤ m := hm x (by simp)
    have ht : ∀ y ∈ xs, y ≤ m := fun y hy => hm y (by simp [hy])
    have h1 := Nat.mul_le_mul_right x hx
    have h2 := ih ht
    simp [squares] at h2 ⊢
    rw [Nat.mul_add]
    grind

-- Translate a per-prime mass charge (1 - 1/k) * mass ≤ scaled_loss
-- into the global charge, with no rounding or hidden extra factor.
theorem aggregate_scaled_charge (l : List (Nat × Nat)) (k : Nat)
    (h : ∀ z ∈ l, (k-1)*z.1 ≤ k*z.2) :
    (k-1)*(l.map Prod.fst).sum ≤ k*(l.map Prod.snd).sum := by
  induction l with
  | nil => simp
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht : ∀ w ∈ zs, (k-1)*w.1 ≤ k*w.2 := fun w hw => h w (by simp [hw])
    have h' := ih ht
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.mul_add, Nat.mul_add]
    omega

-- The combined finite optimization inequality includes the heavy-mass charge
-- and the exact contribution of every prime power, including exponent one.
theorem aggregate_variance (l : List (Nat × Nat))
    (h : ∀ z ∈ l, 1 ≤ z.1) :
    (l.map fun z => var12 z.1 z.2).sum ≤
      3 * squares (l.map fun z => mass z.1 z.2) := by
  induction l with
  | nil => simp [squares]
  | cons z zs ih =>
    have hz := variance_le_three_mass_sq z.1 z.2 (h z (by simp))
    have ht : ∀ w ∈ zs, 1 ≤ w.1 := fun w hw => h w (by simp [hw])
    have h' := ih ht
    simp only [List.map_cons, List.sum_cons, squares] at h' ⊢
    rw [Nat.mul_add]
    simp [Nat.pow_succ] at hz
    omega

theorem heavy_variance_budget (l : List (Nat × Nat)) (B : Nat)
    (h : ∀ z ∈ l, 1 ≤ z.1)
    (hb : (l.map fun z => mass z.1 z.2).sum ≤ B) :
    (l.map fun z => var12 z.1 z.2).sum ≤ 3*B^2 := by
  have h1 := aggregate_variance l h
  have h2 := Nat.mul_le_mul_left 3 (sum_squares_le (l.map fun z => mass z.1 z.2))
  have h3 := Nat.mul_le_mul_left 3 (Nat.mul_le_mul hb hb)
  simp [Nat.pow_succ]
  omega

-- Exact centered grid second moment, scaled to avoid division:
-- sum_{j=0}^a (2j-a)^2 = a(a+1)(a+2)/3.
-- To avoid signed absolute values, first check power sums.
theorem sum_range_first (n : Nat) : 2*(List.range n).sum = n*(n-1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.sum_append]
    simp only [List.sum_cons, List.sum_nil, Nat.add_zero, Nat.succ_sub_one]
    cases n with
    | zero => simp
    | succ n =>
      simp only [Nat.succ_sub_one] at ih
      grind

theorem sum_range_second (n : Nat) :
    6*((List.range n).map fun x => x*x).sum = n*(n-1)*(2*n-1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero,
      Nat.succ_sub_one]
    cases n with
    | zero => simp
    | succ n =>
      simp only [Nat.succ_sub_one] at ih
      have he : 2*(n+1)-1=2*n+1 := by omega
      have he2 : 2*(n+1+1)-1=2*n+3 := by omega
      grind

#print axioms variance_le_three_mass_sq
#print axioms repeated_variance_le_two_mass_sq
#print axioms single_prime_equality
#print axioms sum_squares_le
#print axioms sum_squares_le_max_times_sum
#print axioms aggregate_scaled_charge
#print axioms aggregate_variance
#print axioms heavy_variance_budget
#print axioms sum_range_first
#print axioms sum_range_second
end NickersonCritical33
