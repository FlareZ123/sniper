import Std

-- The strict numerical margin in the breadth-one stratification.
theorem high_even_margin (p : Nat) (hp : 3 <= p) : 3 * p - 2 < p * p := by
  have h := Nat.mul_le_mul_right p hp
  omega

theorem high_even_margin_scaled (p n : Nat) (hp : 3 <= p) (hn : 0 < n) :
    (3 * p - 2) * n < (p * p) * n :=
  Nat.mul_lt_mul_of_pos_right (high_even_margin p hp) hn

-- The exponent identity, expressed without truncated subtraction.
theorem high_even_exponents (k : Nat) :
    (k+1)*(k+1)+4 = k*k+1+2*(k+1)+2 := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

-- If p*h <= N and p^2*b <= N, scale the two positive penalties.
theorem high_even_penalties (p N h b : Nat)
    (hh : p*h <= N) (hb : p*p*b <= N) :
    p*p*N + (p-1)*(p*p*h) + (p*p-p)*(p*p*b) <=
    p*p*N + (p-1)*(p*N) + (p*p-p)*N := by
  have h1 : p*p*h <= p*N := by
    simpa [Nat.mul_assoc] using Nat.mul_le_mul_left p hh
  exact Nat.add_le_add (Nat.add_le_add_left (Nat.mul_le_mul_left (p-1) h1) _) (Nat.mul_le_mul_left (p*p-p) hb)

#print axioms high_even_margin
#print axioms high_even_margin_scaled
#print axioms high_even_exponents
#print axioms high_even_penalties
