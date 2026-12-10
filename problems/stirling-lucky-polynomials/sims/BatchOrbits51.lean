import Std

namespace BatchOrbits51

def oddProd : Nat → Nat
  | 0 => 1
  | n+1 => oddProd n * (2*n+1)

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => factorial n * (n+1)

theorem factorial_le_oddProd (n : Nat) : factorial n ≤ oddProd n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [factorial, oddProd]
    exact Nat.mul_le_mul ih (by omega)

theorem even_endpoint_count (m c s : Nat) (h : 2*m+c=2*s) :
    m ≤ s ∧ c=2*(s-m) := by omega

theorem batch_factor_increment (G p s : Nat) (h : s ≤ p) :
    G+p+s = G+2*s+(p-s) := by omega

theorem delayed_crossing_increment (A s c prior : Nat) (h : prior ≤ c) :
    A+c+2*s = A+2*s+prior+(c-prior) := by omega

def triangular : Nat → Nat
  | 0 => 0
  | n+1 => triangular n + n

theorem triangular_twice (n : Nat) : 2 * triangular n = n*(n-1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ k =>
      simp only [triangular] at ih ⊢
      simp only [Nat.succ_sub_one] at ih ⊢
      rw [Nat.mul_add, ih]
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega

theorem local_inflation_budget (p c : Nat) :
    p*(p-1) + 2*p*c ≤ (p+c)*(p+c) := by
  have h := Nat.mul_le_mul_left p (Nat.sub_le p 1)
  calc
    p*(p-1) + 2*p*c ≤ p*p+2*p*c := Nat.add_le_add_right h _
    _ ≤ p*p+2*p*c+c*c := Nat.le_add_right _ _
    _ = (p+c)*(p+c) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.two_mul, Nat.mul_comm c p]
      omega

theorem aggregate_budget (p c : Nat) :
    2 * (triangular p + p*c) ≤ (p+c)*(p+c) := by
  rw [Nat.mul_add, triangular_twice, ← Nat.mul_assoc]
  exact local_inflation_budget p c

theorem oddProd_shift_upper (m r : Nat) :
    oddProd (m+r) ≤ oddProd m * (2*(m+r))^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.add_succ, oddProd, Nat.pow_succ, ← Nat.mul_assoc]
    apply Nat.mul_le_mul
    · apply Nat.le_trans ih
      apply Nat.mul_le_mul_left
      exact Nat.pow_le_pow_left (by omega) r
    · omega

theorem interlacing_blocks {a b c d : Nat} {f : Nat → Nat}
    (ordered : ∀ i j, f i < f j → i < j)
    (h₁ : f a < f c) (h₂ : f c < f b) (h₃ : f b < f d) :
    a < c ∧ c < b ∧ b < d :=
  ⟨ordered _ _ h₁, ordered _ _ h₂, ordered _ _ h₃⟩

#print axioms factorial_le_oddProd
#print axioms even_endpoint_count
#print axioms batch_factor_increment
#print axioms delayed_crossing_increment
#print axioms triangular_twice
#print axioms local_inflation_budget
#print axioms aggregate_budget
#print axioms oddProd_shift_upper
#print axioms interlacing_blocks
end BatchOrbits51
