import Std

namespace ResultantBound36

-- At a prime ideal, the maximum exponent accounts for the lcm.
-- The ultrametric difference inequality bounds each other exponent.
theorem other_le_difference (a b d : Nat) (hab : a <= b)
    (hmin : min a b <= d) : a <= d := by
  simpa [Nat.min_eq_left hab] using hmin

theorem paired_sum_le (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 <= p.2) :
    (ps.map Prod.fst).sum <= (ps.map Prod.snd).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp : p.1 <= p.2 := h p (by simp)
    have hps : ∀ q ∈ ps, q.1 <= q.2 := by
      intro q hq
      exact h q (by simp [hq])
    simpa using Nat.add_le_add hp (ih hps)

theorem valuation_product_bound (m : Nat) (ps : List (Nat × Nat))
    (hmax : ∀ p ∈ ps, p.1 <= m)
    (hdiff : ∀ p ∈ ps, min p.1 m <= p.2) :
    m + (ps.map Prod.fst).sum <= m + (ps.map Prod.snd).sum := by
  apply Nat.add_le_add_left
  apply paired_sum_le
  intro p hp
  exact other_le_difference p.1 m p.2 (hmax p hp) (hdiff p hp)

-- A weighted Pascal row, with the natural-number weight u.
-- Its coefficients are binomial(n,i)*u^i; the following verifies the
-- all-order length, total mass, and maximum/average inequality.
def advance (u prev : Nat) : List Nat → List Nat
  | [] => [u * prev]
  | x :: xs => (x + u * prev) :: advance u x xs

theorem advance_length (u prev : Nat) (xs : List Nat) :
    (advance u prev xs).length = xs.length + 1 := by
  induction xs generalizing prev with
  | nil => rfl
  | cons x xs ih => simp [advance, ih, Nat.add_assoc]

theorem advance_sum (u prev : Nat) (xs : List Nat) :
    (advance u prev xs).sum = (u+1) * xs.sum + u*prev := by
  induction xs generalizing prev with
  | nil => simp [advance]
  | cons x xs ih =>
    simp [advance, ih, Nat.mul_add, Nat.add_mul]
    omega

def row (u : Nat) : Nat → List Nat
  | 0 => [1]
  | n+1 => advance u 0 (row u n)

theorem row_length (u n : Nat) : (row u n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [row, advance_length, ih]

theorem row_sum (u n : Nat) : (row u n).sum = (u+1)^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [row, advance_sum, ih, Nat.pow_succ, Nat.mul_comm]

def rowMax : List Nat → Nat
  | [] => 0
  | x :: xs => max x (rowMax xs)

theorem le_rowMax (xs : List Nat) (v : Nat) (hv : v ∈ xs) :
    v <= rowMax xs := by
  induction xs with
  | nil => simp at hv
  | cons x xs ih =>
    simp only [List.mem_cons] at hv
    cases hv with
    | inl he => subst v; exact Nat.le_max_left _ _
    | inr hm => exact Nat.le_trans (ih hm) (Nat.le_max_right _ _)

theorem sum_le_length_mul (xs : List Nat) (m : Nat)
    (h : ∀ v ∈ xs, v <= m) : xs.sum <= xs.length * m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x <= m := h x (by simp)
    have ht : ∀ v ∈ xs, v <= m := by
      intro v hv
      exact h v (by simp [hv])
    simp [Nat.add_mul]
    have hh := Nat.add_le_add hx (ih ht)
    omega

theorem weighted_pascal_average (u n : Nat) :
    (u+1)^n <= (n+1) * rowMax (row u n) := by
  have h := sum_le_length_mul (row u n) (rowMax (row u n))
    (fun v hv => le_rowMax (row u n) v hv)
  simpa [row_sum, row_length] using h

theorem one_more_le_two_pow (n : Nat) : n+1 <= 2^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

theorem shared_factor_envelope (B s : Nat) (hB : B >= 1) (hs : s >= 1) :
    2^s * B <= 2^(s*B) := by
  have h1 : B <= 2^(B-1) := by
    have h := one_more_le_two_pow (B-1)
    omega
  have h2 : B-1 <= s*(B-1) := by
    have h := Nat.mul_le_mul_right (B-1) hs
    simpa using h
  have h3 : 2^(B-1) <= 2^(s*(B-1)) := Nat.pow_le_pow_right (by decide) h2
  calc
    2^s * B <= 2^s * 2^(s*(B-1)) := Nat.mul_le_mul_left _ (Nat.le_trans h1 h3)
    _ = 2^(s + s*(B-1)) := by rw [Nat.pow_add]
    _ = 2^(s*B) := by
      have he : B = 1 + (B-1) := by omega
      conv => rhs; rw [he, Nat.mul_add, Nat.mul_one]

-- A concrete parameter beyond the earlier root/weighted coefficient range:
-- X^3 - 20 X^2 + 1 has A=22, B=2 and weighted coefficient test fails at R=4.
theorem strict_parameter_extension :
    22 <= 2^(3*2) ∧ 22 > 2^2+1 ∧ 20*4^2+1 > 4^3 := by decide

#print axioms valuation_product_bound
#print axioms weighted_pascal_average
#print axioms shared_factor_envelope
#print axioms strict_parameter_extension

end ResultantBound36
