import Std

/-! Finite algebraic part of the Pritsker symmetric-means proof.
The recursive elementary coefficient counts selections of distinct list positions,
not distinct values.  All variables here are natural-number weights.  The paper
uses the same polynomial identities and order inequalities over nonnegative reals.
Rational weights follow by common-denominator homogeneity, and real weights by
continuity; neither analytic passage nor the trace-duality input is formalized here.
-/
namespace ClippedMeans7

def es : List Nat → Nat → Nat
  | _, 0 => 1
  | [], _ + 1 => 0
  | x :: xs, k + 1 => es xs (k + 1) + x * es xs k

def moment : List Nat → Nat → Nat
  | _, 0 => 0
  | [], _ + 1 => 0
  | x :: xs, k + 1 => moment xs (k + 1) + x * moment xs k + x * x * es xs k

@[simp] theorem es_zero (xs : List Nat) : es xs 0 = 1 := by cases xs <;> rfl
@[simp] theorem moment_zero (xs : List Nat) : moment xs 0 = 0 := by cases xs <;> rfl

theorem es_one (xs : List Nat) : es xs 1 = xs.sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [es, ih, Nat.add_comm]

/-- Exact elementary-symmetric recurrence, including the contribution from
    already selected positions. -/
theorem moment_identity (xs : List Nat) (k : Nat) :
    xs.sum * es xs k = (k + 1) * es xs (k + 1) + moment xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [es, moment]
  | cons x xs ih =>
    cases k with
    | zero => simp [es_one]
    | succ k =>
      have a := ih (k + 1)
      have b := ih k
      simp only [List.sum_cons, es, moment]
      simp only [Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc] at *
      -- use both lower-degree identities after multiplication by x
      have bx := congrArg (fun t : Nat => x * t) b
      simp only [Nat.mul_add, ← Nat.mul_assoc] at bx
      grind

/-- If all coordinates are at most R, the weight of all already selected
    positions is at most kR times the elementary coefficient. -/
theorem moment_cap (xs : List Nat) (k R : Nat)
    (h : ∀ x ∈ xs, x ≤ R) : moment xs k ≤ k * R * es xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [es, moment]
  | cons x xs ih =>
    have hx : x ≤ R := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ R := fun y hy => h y (by simp [hy])
    cases k with
    | zero => simp
    | succ k =>
      have a := ih (k + 1) ht
      have b := Nat.mul_le_mul_left x (ih k ht)
      have c := Nat.mul_le_mul_right (x * es xs k) hx
      simp only [es, moment]
      simp only [Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc] at *
      grind

/-- Kernel-checked clipped-coefficient inequality, in a subtraction-free form. -/
theorem clipped_recurrence (xs : List Nat) (k R : Nat)
    (h : ∀ x ∈ xs, x ≤ R) :
    xs.sum * es xs k ≤ (k + 1) * es xs (k + 1) + k * R * es xs k := by
  rw [moment_identity]
  exact Nat.add_le_add_left (moment_cap xs k R h) _

/-- All selections of k distinct list positions, retaining repeated weight
    values if those occur at different positions. -/
def selections : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _ + 1 => []
  | x :: xs, k + 1 => selections xs (k + 1) ++ (selections xs k).map (fun ys => x :: ys)

theorem sum_map_mul (xs : List Nat) (x : Nat) :
    (xs.map (fun y => x * y)).sum = x * xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih => simp [ih, Nat.mul_add]

/-- The recursive coefficient really is the elementary symmetric sum, with
    selections taken by positions rather than by distinct weight values. -/
theorem es_selection_sum (xs : List Nat) (k : Nat) :
    es xs k = ((selections xs k).map List.prod).sum := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons x xs ih =>
    cases k with
    | zero => rfl
    | succ k =>
      simp only [es, selections, List.map_append, List.sum_append, List.map_map]
      rw [ih (k + 1), ih k]
      rw [← sum_map_mul]
      simp [List.map_map, Function.comp_def]

/-- Every recursively selected sublist has exactly k positions. -/
theorem selection_length (xs : List Nat) (k : Nat) (ys : List Nat)
    (h : ys ∈ selections xs k) : ys.length = k := by
  induction xs generalizing k ys with
  | nil => cases k <;> simp [selections] at h <;> simp [h]
  | cons x xs ih =>
    cases k with
    | zero => simp [selections] at h; simp [h]
    | succ k =>
      simp only [selections, List.mem_append, List.mem_map] at h
      rcases h with ha | ⟨zs, hz, heq⟩
      · exact ih (k + 1) ys ha
      · rw [← heq]
        simp [ih k zs hz]

def fact : Nat → Nat
  | 0 => 1
  | k + 1 => (k + 1) * fact k

theorem clipped_step (xs : List Nat) (k R T : Nat)
    (h : ∀ x ∈ xs, x ≤ R) (hT : T + k * R ≤ xs.sum) :
    T * es xs k ≤ (k + 1) * es xs (k + 1) := by
  have a := Nat.mul_le_mul_right (es xs k) hT
  rw [Nat.add_mul] at a
  have b := clipped_recurrence xs k R h
  omega

/-- Iteration of the exact clipped recurrence, before normalization by the
    number of ordered distinct selections. -/
theorem ordered_lower (xs : List Nat) (m R T : Nat)
    (h : ∀ x ∈ xs, x ≤ R) (hT : ∀ k < m, T + k * R ≤ xs.sum) :
    T ^ m ≤ fact m * es xs m := by
  induction m with
  | zero => simp [fact]
  | succ k ih =>
    have a := ih (fun i hi => hT i (by omega))
    have b := clipped_step xs k R T h (hT k (by omega))
    rw [Nat.pow_succ, fact]
    calc
      T ^ k * T ≤ (fact k * es xs k) * T := Nat.mul_le_mul_right T a
      _ = fact k * (T * es xs k) := by ac_rfl
      _ ≤ fact k * ((k + 1) * es xs (k + 1)) := Nat.mul_le_mul_left _ b
      _ = (k + 1) * fact k * es xs (k + 1) := by ac_rfl

/-- Exact natural-weight polynomial inequality underlying the real clipped
    normalized lower bound in the manuscript. -/
theorem clipped_power (xs : List Nat) (m R : Nat) (hm : 0 < m)
    (h : ∀ x ∈ xs, x ≤ R) :
    (xs.sum - (m - 1) * R) ^ m ≤ fact m * es xs m := by
  by_cases hs : (m - 1) * R ≤ xs.sum
  · apply ordered_lower xs m R _ h
    intro k hk
    have a := Nat.mul_le_mul_right R (show k ≤ m - 1 by omega)
    omega
  · rw [Nat.sub_eq_zero_of_le (by omega)]
    cases m with
    | zero => omega
    | succ k => simp

/-- Pascal binomial counts and falling factorials; defined here because this
    file uses only Lean Std, not Mathlib. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n (k + 1) + choose n k

def fall : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => (n + 1) * fall n k

theorem selection_count (xs : List Nat) (k : Nat) :
    (selections xs k).length = choose xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons x xs ih =>
    cases k with
    | zero => rfl
    | succ k => simp [selections, choose, ih]

theorem fall_step (n k : Nat) : fall n (k+1) = (n-k) * fall n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [fall]
  | succ n ih =>
    cases k with
    | zero => simp [fall]
    | succ k =>
      simp only [fall, Nat.succ_sub_succ_eq_sub]
      rw [ih k]
      ac_rfl

theorem fall_zero (n k : Nat) (h : n < k) : fall n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp [fall] at *
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [fall, ih k (by omega)]

theorem fact_choose (n k : Nat) : fact k * choose n k = fall n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose, fact, fall]
  | succ n ih =>
    cases k with
    | zero => rfl
    | succ k =>
      have a := ih (k+1)
      have b := ih k
      simp only [choose, Nat.mul_add]
      rw [a]
      rw [fact, Nat.mul_assoc, b, fall_step, fall]
      by_cases h : k ≤ n
      · have hh : n-k+(k+1)=n+1 := by omega
        rw [← Nat.add_mul, hh]
      · rw [fall_zero n k (by omega)]
        simp

theorem fall_le_pow (n k : Nat) : fall n k ≤ n^k := by
  induction n generalizing k with
  | zero => cases k <;> simp [fall]
  | succ n ih =>
    cases k with
    | zero => exact Nat.le_refl _
    | succ k =>
      simp only [fall, Nat.pow_succ]
      calc
        (n+1)*fall n k ≤ (n+1)*n^k := Nat.mul_le_mul_left _ (ih k)
        _ ≤ (n+1)*(n+1)^k := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) k)
        _ = (n+1)^k*(n+1) := by ac_rfl

/-- The normalized clipped inequality itself with denominators cleared.
    Since the selection count is choose(length,k), this is exactly
    (sum-(m-1)R)_+^m / n^m <= es_m / choose(n,m) when 1<=m<=n. -/
theorem normalized_clipped (xs : List Nat) (m R : Nat) (hm : 0 < m)
    (h : ∀ x ∈ xs, x ≤ R) :
    choose xs.length m * (xs.sum - (m-1)*R)^m ≤ xs.length^m * es xs m := by
  calc
    _ ≤ choose xs.length m * (fact m * es xs m) :=
      Nat.mul_le_mul_left _ (clipped_power xs m R hm h)
    _ = (fact m * choose xs.length m) * es xs m := by ac_rfl
    _ = fall xs.length m * es xs m := by rw [fact_choose]
    _ ≤ xs.length^m * es xs m := Nat.mul_le_mul_right _ (fall_le_pow _ _)

def bulk (xs : List (Nat × Nat)) : List Nat := xs.map Prod.fst

def full (xs : List (Nat × Nat)) : List Nat := xs.map (fun p => p.1 + p.2)

/-- The coefficient of exactly one tail coordinate in degree k+1. -/
def linearTail : List (Nat × Nat) → Nat → Nat
  | [], _ => 0
  | (_b,c) :: xs, 0 => linearTail xs 0 + c
  | (b,c) :: xs, k + 1 => linearTail xs (k + 1) + b * linearTail xs k + c * es (bulk xs) (k + 1)

/-- All terms with two or more tail coordinates are nonnegative. -/
theorem mixed_lower (xs : List (Nat × Nat)) (k : Nat) :
    es (bulk xs) (k + 1) + linearTail xs k ≤ es (full xs) (k + 1) := by
  induction xs generalizing k with
  | nil => simp [bulk, full, es, linearTail]
  | cons p xs ih =>
    obtain ⟨b,c⟩ := p
    cases k with
    | zero =>
      have a := ih 0
      simp only [bulk, full, List.map_cons, es, linearTail, es_zero, Nat.mul_one] at *
      omega
    | succ k =>
      have a := ih (k + 1)
      have bb := ih k
      have b1 := Nat.mul_le_mul_left b bb
      have c1 := Nat.mul_le_mul_left c bb
      simp only [bulk, full, List.map_cons, es, linearTail, Nat.add_mul, Nat.mul_add] at *
      grind

/-- Enumerate every marked tail coordinate together with the bulk list with
    that exact position deleted. -/
def punctures : List (Nat × Nat) → List (Nat × List Nat)
  | [] => []
  | (b,c) :: xs => (c, bulk xs) :: (punctures xs).map (fun p => (p.1, b :: p.2))

theorem sum_map_add_pair (xs : List (Nat × List Nat)) (f g : Nat × List Nat → Nat) :
    (xs.map (fun p => f p + g p)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih => simp only [List.map_cons, List.sum_cons, ih]; ac_rfl

/-- linearTail is the explicit sum c_j e_k(b with position j deleted), not
    merely an unspecified lower bound. -/
theorem linearTail_punctures (xs : List (Nat × Nat)) (k : Nat) :
    linearTail xs k = ((punctures xs).map (fun p => p.1 * es p.2 k)).sum := by
  induction xs generalizing k with
  | nil => simp [linearTail, punctures]
  | cons p xs ih =>
    obtain ⟨b,c⟩ := p
    cases k with
    | zero =>
      simp [linearTail, punctures, ih 0, List.map_map, Function.comp_def, Nat.add_comm]
    | succ k =>
      simp only [linearTail, punctures, List.map_cons, List.sum_cons, List.map_map, Function.comp_def, es]
      rw [ih (k + 1), ih k]
      have hh := sum_map_add_pair (punctures xs) (fun p => p.1 * es p.2 (k+1)) (fun p => b * (p.1 * es p.2 k))
      simp only [← sum_map_mul, List.map_map, Function.comp_def] at *
      -- identify the pointwise expansion under the sum
      have eq : ((punctures xs).map (fun p => p.1 * (es p.2 (k+1) + b * es p.2 k))) =
          ((punctures xs).map (fun p => p.1 * es p.2 (k+1) + b * (p.1 * es p.2 k))) := by
        apply List.map_congr_left
        intro p hp
        simp [Nat.mul_add, Nat.mul_left_comm]
      rw [eq, hh]
      ac_rfl

/-- Explicit marked-position inequality used for fixed-rank stability. -/
theorem mixed_puncture_lower (xs : List (Nat × Nat)) (k : Nat) :
    es (bulk xs) (k + 1) + ((punctures xs).map (fun p => p.1 * es p.2 k)).sum ≤
      es (full xs) (k + 1) := by
  rw [← linearTail_punctures]
  exact mixed_lower xs k

end ClippedMeans7

#print axioms ClippedMeans7.es_one
#print axioms ClippedMeans7.moment_identity
#print axioms ClippedMeans7.moment_cap
#print axioms ClippedMeans7.clipped_recurrence

#print axioms ClippedMeans7.es_selection_sum
#print axioms ClippedMeans7.selection_length
#print axioms ClippedMeans7.clipped_step
#print axioms ClippedMeans7.ordered_lower
#print axioms ClippedMeans7.clipped_power
#print axioms ClippedMeans7.mixed_lower
#print axioms ClippedMeans7.linearTail_punctures
#print axioms ClippedMeans7.mixed_puncture_lower

#print axioms ClippedMeans7.selection_count
#print axioms ClippedMeans7.fact_choose
#print axioms ClippedMeans7.fall_le_pow
#print axioms ClippedMeans7.normalized_clipped
