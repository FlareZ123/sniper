import Std

namespace TypedInterpolationAgent43

-- No unit needs to be synthesized in the scaled coefficient field.
theorem local_step_budget (m C : Nat) (hm : 1 ≤ m) :
    2*C + (m-1)*(5*C) + C ≤ 5*m*C := by
  have h : m-1+1 = m := by omega
  calc
    2*C + (m-1)*(5*C) + C ≤ 5*C + (m-1)*(5*C) := by omega
    _ = (m-1+1)*(5*C) := by rw [Nat.add_mul, Nat.one_mul]; omega
    _ = 5*m*C := by rw [h]; ac_rfl

theorem score_arithmetic (e t : Nat) (he : 1 ≤ e) (ht : 1 ≤ t) :
    (e-1)*t + 1 = e + (e-1)*(t-1) := by
  have h₁ : e-1+1=e := by omega
  have h₂ : t-1+1=t := by omega
  calc
    (e-1)*t + 1 = (e-1)*((t-1)+1)+1 := by rw [h₂]
    _ = e + (e-1)*(t-1) := by rw [Nat.mul_add, Nat.mul_one]; omega

-- A purely discrete bound for the exponentially damped matrix-size term.
theorem square_step (t : Nat) (ht : 3 ≤ t) : (t+1)*(t+1) ≤ 2*(t*t) := by
  have h : 3*t ≤ t*t := by exact Nat.mul_le_mul_right t ht
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

theorem square_damping_aux (k : Nat) : (k+3)*(k+3) ≤ 3*2^(k+2) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h : 3 ≤ k+3 := by omega
    have hs := square_step (k+3) h
    have hi := Nat.mul_le_mul_left 2 ih
    calc
      (k+1+3)*(k+1+3) = (k+3+1)*(k+3+1) := by congr 1 <;> omega
      _ ≤ 2*((k+3)*(k+3)) := hs
      _ ≤ 2*(3*2^(k+2)) := hi
      _ = 3*2^(k+1+2) := by
        have ha : k+1+2 = (k+2)+1 := by omega
        calc
          2*(3*2^(k+2)) = 3*(2^(k+2)*2) := by ac_rfl
          _ = 3*2^((k+2)+1) := congrArg (fun x : Nat => 3*x) (Nat.pow_succ 2 (k+2)).symm
          _ = 3*2^(k+1+2) := by rw [ha]

theorem square_damping (t : Nat) (ht : 2 ≤ t) : t*t ≤ 3*2^(t-1) := by
  by_cases h : t=2
  · subst t; decide
  · have hh : t = (t-3)+3 := by omega
    have he : t-1 = (t-3)+2 := by omega
    calc
      t*t = ((t-3)+3)*((t-3)+3) := by congr 1 <;> omega
      _ ≤ 3*2^((t-3)+2) := square_damping_aux (t-3)
      _ = 3*2^(t-1) := by rw [he]

-- Ceiling(log_q N / e) has this safe estimate without real arithmetic.
theorem sample_count (L e : Nat) (_he : 1 ≤ e) (hL : e ≤ L) :
    e * (L/e+1) ≤ 2*L := by
  have h := Nat.mod_add_div L e
  rw [Nat.mul_add, Nat.mul_one]
  omega

-- Score interpolation is additive, not a nested product: no dependence on
-- the number of already fixed groups in the maximum cost of the new sum.
-- Here the groupwise vectors are represented by arbitrary functions on Nat.
theorem triangular_update (old correction target : Nat → Int) (j : Nat)
    (hOld : ∀ i, i < j → old i = target i)
    (hZero : ∀ i, i < j → correction i = 0)
    (hCur : correction j = target j - old j) :
    ∀ i, i ≤ j → old i + correction i = target i := by
  intro i hi
  by_cases h : i = j
  · subst i; omega
  · rw [hOld i (by omega), hZero i (by omega)]; omega

-- Recurrence A_k <= 2 A_(k-1) + M q^k, valid also in the binary case.
theorem recurrence_step (q k M a b : Nat) (hq : 2 ≤ q)
    (ha : a ≤ (1+M*k)*q^k) (hb : b ≤ 2*a + M*q^(k+1)) :
    b ≤ (1+M*(k+1))*q^(k+1) := by
  have h₂ : 2*a ≤ 2*((1+M*k)*q^k) := Nat.mul_le_mul_left 2 ha
  have h₃ : 2*((1+M*k)*q^k) ≤ q*((1+M*k)*q^k) := Nat.mul_le_mul_right _ hq
  calc
    b ≤ 2*a + M*q^(k+1) := hb
    _ ≤ q*((1+M*k)*q^k)+M*q^(k+1) := by omega
    _ = (1+M*(k+1))*q^(k+1) := by
      calc
        q*((1+M*k)*q^k)+M*q^(k+1) = (1+M*k)*q^(k+1)+M*q^(k+1) := by
          congr 1
          rw [Nat.pow_succ]; ac_rfl
        _ = (1+M*k+M)*q^(k+1) := (Nat.add_mul (1+M*k) M (q^(k+1))).symm
        _ = (1+M*(k+1))*q^(k+1) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_assoc]

#print axioms local_step_budget
#print axioms score_arithmetic
#print axioms square_damping
#print axioms sample_count
#print axioms triangular_update
#print axioms recurrence_step
end TypedInterpolationAgent43
