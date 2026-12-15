import Std

/-! Algebraic core of pair-order and nonlinear visible-age FIFO gauges.
No finite-street numerical claims or native computation axioms. -/
namespace Agent83Gauge
variable {α Q : Type}

def pairScore (w : α → α → Int) : List α → Int
  | [] => 0
  | x :: r => (r.map (w x)).sum + pairScore w r

theorem pair_append (w : α → α → Int) (r : List α) (y : α) :
    pairScore w (r ++ [y]) =
      pairScore w r + (r.map (fun x => w x y)).sum := by
  induction r with
  | nil => simp [pairScore]
  | cons x r ih =>
    simp only [List.cons_append, pairScore, List.map_append, List.map_cons,
      List.map_nil, List.sum_append, List.sum_cons, List.sum_nil, ih]
    omega

theorem pair_fifo (w : α → α → Int) (r : List α) (x y : α) :
    pairScore w (r ++ [y]) - pairScore w (x :: r) =
      (r.map (fun z => w z y)).sum - (r.map (w x)).sum := by
  rw [pair_append]
  simp only [pairScore]
  omega

theorem pair_adjacent (w : α → α → Int) (l r : List α) (a b : α) :
    pairScore w (l ++ b :: a :: r) - pairScore w (l ++ a :: b :: r) =
      w b a - w a b := by
  induction l with
  | nil =>
    simp only [List.nil_append, pairScore, List.map_cons, List.sum_cons]
    omega
  | cons x l ih =>
    simp only [List.cons_append, pairScore, List.map_append, List.map_cons,
      List.sum_append, List.sum_cons]
    omega

def ageScore (v : α → Int) (f : Nat → Int) (i : Nat) : List α → Int
  | [] => 0
  | x :: r => v x * f i + ageScore v f (i+1) r

theorem age_append (v : α → Int) (f : Nat → Int) (r : List α) (i : Nat) (y : α) :
    ageScore v f i (r ++ [y]) =
      ageScore v f i r + v y * f (i+r.length) := by
  induction r generalizing i with
  | nil => simp [ageScore]
  | cons x r ih =>
    simp only [List.cons_append, ageScore, ih, List.length_cons]
    have he : i+1+r.length = i+(r.length+1) := by omega
    rw [he]
    omega

theorem age_difference (v : α → Int) (f : Nat → Int) (r : List α) (i : Nat) :
    ageScore v f (i+1) r - ageScore v f i r =
      ageScore v (fun j => f (j+1) - f j) i r := by
  induction r generalizing i with
  | nil => simp [ageScore]
  | cons x r ih =>
    simp only [ageScore, Int.mul_sub]
    have h := ih (i+1)
    omega

theorem age_fifo (v : α → Int) (f : Nat → Int) (r : List α) (x y : α) :
    ageScore v f 0 (r ++ [y]) - ageScore v f 0 (x :: r) =
      v y * f r.length - v x * f 0 -
        ageScore v (fun j => f (j+1) - f j) 0 r := by
  rw [age_append]
  simp only [ageScore, Nat.zero_add]
  have h := age_difference v f r 0
  change ageScore v f 1 r - ageScore v f 0 r =
    ageScore v (fun j => f (j+1) - f j) 0 r at h
  omega

/-- Greedy assignment exchange on nested admissible sets: earlier rank
has larger weight, so its smaller admissible value minimizes the sum. -/
theorem assignment_exchange (v w a b : Int) (hv : w ≤ v) (ha : a ≤ b) :
    v*a + w*b ≤ v*b + w*a := by
  have h := Int.mul_nonneg (show 0 ≤ v-w by omega) (show 0 ≤ b-a by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  omega

theorem signed_endpoint (lo hi c x : Int) (hlo : lo ≤ c) (hhi : c ≤ hi) :
    min (lo*x) (hi*x) ≤ c*x := by
  by_cases hx : 0 ≤ x
  · have h := Int.mul_le_mul_of_nonneg_right hlo hx
    omega
  · have h := Int.mul_le_mul_of_nonpos_right hhi (show x ≤ 0 by omega)
    omega

def iter (T : (Q → Int) → Q → Int) (g : Q → Int) : Nat → Q → Int
  | 0 => g
  | k+1 => T (iter T g k)

def divisorProduct (d : Nat → Int) : Nat → Int
  | 0 => 1
  | k+1 => divisorProduct d k * d k

theorem divisorProduct_nonneg (d : Nat → Int) (hd : ∀ k, 0 ≤ d k) (k : Nat) :
    0 ≤ divisorProduct d k := by
  induction k with
  | zero => simp [divisorProduct]
  | succ k ih => exact Int.mul_nonneg ih (hd k)

/-- F may be any lifted literal score, including an order-dependent
positive gauge multiplied by a signed projected code. -/
theorem variable_divisor_lift
    (T : (Q → Int) → Q → Int)
    (mono : ∀ a b, (∀ q, a q ≤ b q) → ∀ q, T a q ≤ T b q)
    (hom : ∀ (c : Int), 0 ≤ c → ∀ g q, T (fun x => c*g x) q = c*T g q)
    (F : Nat → Q → Int) (g : Q → Int) (d : Nat → Int)
    (hd : ∀ k, 0 ≤ d k) (start : ∀ q, F 0 q ≤ g q)
    (step : ∀ k q, d k * F (k+1) q ≤ T (F k) q) :
    ∀ k q, divisorProduct d k * F k q ≤ iter T g k q := by
  intro k
  induction k with
  | zero => intro q; simpa [divisorProduct, iter] using start q
  | succ k ih =>
    intro q
    have hc := divisorProduct_nonneg d hd k
    have h1 := Int.mul_le_mul_of_nonneg_left (step k q) hc
    have h2 := mono _ _ ih q
    rw [hom _ hc] at h2
    simpa only [divisorProduct, iter, Int.mul_assoc] using Int.le_trans h1 h2

/-- Rational signed Collatz witness. F need not be nonnegative. -/
theorem signed_rate
    (T : (Q → Int) → Q → Int)
    (mono : ∀ a b, (∀ q, a q ≤ b q) → ∀ q, T a q ≤ T b q)
    (hom : ∀ (c : Int), 0 ≤ c → ∀ g q, T (fun x => c*g x) q = c*T g q)
    (F : Q → Int) (A D : Int) (hA : 0 ≤ A) (hD : 0 ≤ D)
    (rate : ∀ q, A*F q ≤ D*T F q) :
    ∀ k q, A^k * F q ≤ D^k * iter T F k q := by
  intro k
  induction k with
  | zero => intro q; simp [iter]
  | succ k ih =>
    intro q
    have ha : 0 ≤ A^k := Int.pow_nonneg hA
    have hd : 0 ≤ D^k := Int.pow_nonneg hD
    have h1 := Int.mul_le_mul_of_nonneg_left (rate q) ha
    have h2 := mono _ _ ih q
    rw [hom _ ha, hom _ hd] at h2
    have h3 := Int.mul_le_mul_of_nonneg_left h2 hD
    calc
      A^(k+1)*F q = A^k*(A*F q) := by rw [Int.pow_succ, Int.mul_assoc]
      _ ≤ A^k*(D*T F q) := h1
      _ = D*(A^k*T F q) := by
        rw [← Int.mul_assoc, Int.mul_comm (A^k) D, Int.mul_assoc]
      _ ≤ D*(D^k*T (iter T F k) q) := h3
      _ = D^(k+1)*iter T F (k+1) q := by
        simp only [iter, Int.pow_succ]
        rw [← Int.mul_assoc, Int.mul_comm D (D^k)]

#print axioms pair_append
#print axioms pair_fifo
#print axioms pair_adjacent
#print axioms age_append
#print axioms age_difference
#print axioms age_fifo
#print axioms assignment_exchange
#print axioms signed_endpoint
#print axioms divisorProduct_nonneg
#print axioms variable_divisor_lift
#print axioms signed_rate
end Agent83Gauge
