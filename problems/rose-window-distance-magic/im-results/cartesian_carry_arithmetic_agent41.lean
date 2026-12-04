import Std

-- Only the integer congruence deductions are formalized; the tile identities
-- and geometric floor-coordinate definitions are proved in the accompanying note.

theorem odd_mul_cancel_mod4 (a b : Int) (ha : a % 2 = 1)
    (h : (a*b) % 4 = 0) : b % 4 = 0 := by
  have ha4 : a % 4 = 1 ∨ a % 4 = 3 := by omega
  have h' : (a % 4 * (b % 4)) % 4 = 0 := by
    rw [← Int.mul_emod]
    exact h
  rcases ha4 with ha4 | ha4 <;> rw [ha4] at h' <;> omega

theorem even_mul_mod4 (a b : Int) (ha : a % 2 = 0) (hb : b % 2 = 0) :
    (a*b) % 4 = 0 := by
  have ha4 : a % 4 = 0 ∨ a % 4 = 2 := by omega
  have hb4 : b % 4 = 0 ∨ b % 4 = 2 := by omega
  rw [Int.mul_emod]
  rcases ha4 with ha4 | ha4 <;> rcases hb4 with hb4 | hb4 <;> simp [ha4,hb4]

theorem no_wrap_trade_congruence (s e o : Int) (hs : s % 2 = 1)
    (hLinear : (2*o) % 4 = 0)
    (hSquare : (s*e + (s+1)*o) % 4 = 0) : e % 4 = 0 ∧ o % 2 = 0 := by
  have ho : o % 2 = 0 := by omega
  have hse : (s+1) % 2 = 0 := by omega
  have hterm := even_mul_mod4 (s+1) o hse ho
  have hprod : (s*e) % 4 = 0 := by omega
  exact ⟨odd_mul_cancel_mod4 s e hs hprod,ho⟩

-- R1 and R2 are the first and second floor-coordinate sums. When L
-- is even, R1 = (L-1)*R2 + b*L modulo 4; when odd, R1 = L*R2
-- modulo 4. These identities follow from the finite row counts.
theorem floor_moment_cancel (l b r1 r2 : Int)
    (hParity : l % 2 = b % 2)
    (hEven : l % 2 = 0 → (r1 - ((l-1)*r2 + b*l)) % 4 = 0)
    (hOdd : l % 2 = 1 → (r1 - l*r2) % 4 = 0)
    (hR1 : r1 % 4 = 0) : r2 % 4 = 0 := by
  by_cases he : l % 2 = 0
  · have hb : b % 2 = 0 := by omega
    have hl : (l-1) % 2 = 1 := by omega
    have hterm := even_mul_mod4 b l hb he
    have hprod : ((l-1)*r2) % 4 = 0 := by
      have hh := hEven he
      omega
    exact odd_mul_cancel_mod4 (l-1) r2 hl hprod
  · have ho : l % 2 = 1 := by omega
    have hprod : (l*r2) % 4 = 0 := by
      have hh := hOdd ho
      omega
    exact odd_mul_cancel_mod4 l r2 ho hprod

-- If the six counts all equal h, the two odd types on a given side
-- contribute 2h, whose weighted sum term is zero modulo 4.
theorem no_wrap_equal_count_mod4 (s h r2 : Int) (hs : s % 2 = 1)
    (hR2 : r2 % 4 = 0)
    (hSquare : (s*h + (s+1)*(2*h) - r2) % 4 = 0) : h % 4 = 0 := by
  have ha : (s+1) % 2 = 0 := by omega
  have hb : (2*h) % 2 = 0 := by omega
  have hterm := even_mul_mod4 (s+1) (2*h) ha hb
  have hprod : (s*h) % 4 = 0 := by omega
  exact odd_mul_cancel_mod4 s h hs hprod

#print axioms no_wrap_trade_congruence
#print axioms floor_moment_cancel
#print axioms no_wrap_equal_count_mod4
