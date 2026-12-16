import Std

set_option maxHeartbeats 2000000

-- All quantities here are exact natural-number numerator/denominator products.
-- j is the binomial coefficient index, and L is the recurrence step.
def A : Nat → Nat
  | 0 => 5
  | j+1 => A j * ((2*(j+1)-1)^2+4)
def B : Nat → Nat
  | 0 => 1
  | j+1 => B j * (2*(j+1)-1)^2

-- Exact polynomial inequality behind the squared telescoping comparison.
theorem local_factor (j : Nat) (hj : 2 ≤ j) :
    ((2*j-1)^2+4)*(j^2-1)^2 ≤ (2*j-1)^2*j^4 := by
  obtain ⟨k, rfl⟩ : ∃ k, j = k+2 := ⟨j-2, by omega⟩
  have h1 : 2*(k+2)-1 = 2*k+3 := by omega
  have h2 : (k+2)^2-1 = k^2+4*k+3 := by
    have he : (k+2)^2 = k^2+4*k+4 := by grind
    omega
  rw [h1,h2]
  have he : (2*k+3)^2*(k+2)^4 = ((2*k+3)^2+4)*(k^2+4*k+3)^2 + (4*k^4+24*k^3+54*k^2+60*k+27) := by grind
  rw [he]
  omega

-- A n / B n = squared modulus ratio at degree n+1.
theorem telescope (n : Nat) (hn : 1 ≤ n) :
    A n * (n+1)^2 ≤ 100 * n^2 * B n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n = 0
    · subst n; decide
    · have hp : 1 ≤ n := by omega
      have h := ih hp
      let a := (2*(n+1)-1)^2+4
      let b := (2*(n+1)-1)^2
      have hloc := local_factor (n+1) (by omega)
      have he : (n+1)^2-1 = n*(n+2) := by
        have he' : (n+1)^2 = n*(n+2)+1 := by grind
        omega
      rw [he] at hloc
      change a * (n*(n+2))^2 ≤ b*(n+1)^4 at hloc
      have step1 := Nat.mul_le_mul_right (a*(n+2)^2) h
      have step2 := Nat.mul_le_mul_right (100*B n) hloc
      apply Nat.le_of_mul_le_mul_right (c := (n+1)^2) _ (by exact Nat.pow_pos (by omega))
      change (A n*a)*(n+2)^2*(n+1)^2 ≤ 100*(n+1)^2*(B n*b)*(n+1)^2
      calc
        _ = (A n*(n+1)^2)*(a*(n+2)^2) := by grind
        _ ≤ (100*n^2*B n)*(a*(n+2)^2) := step1
        _ = (a*(n*(n+2))^2)*(100*B n) := by grind
        _ ≤ (b*(n+1)^4)*(100*B n) := step2
        _ = _ := by grind

theorem all_degree_ratio (n : Nat) : A n ≤ 100 * B n := by
  by_cases hn : n=0
  · subst n; decide
  · have h := telescope n (by omega)
    have hp : n^2 ≤ (n+1)^2 := Nat.pow_le_pow_left (by omega) 2
    apply Nat.le_of_mul_le_mul_right (c := (n+1)^2) _ (Nat.pow_pos (by omega))
    calc
      A n*(n+1)^2 ≤ 100*n^2*B n := h
      _ = (100*B n)*n^2 := by grind
      _ ≤ (100*B n)*(n+1)^2 := Nat.mul_le_mul_left _ hp

#print axioms local_factor
#print axioms telescope
#print axioms all_degree_ratio

-- Gaussian integer numerators: the degree n+1 complex binomial coefficient
-- has absolute numerator given by this recurrence after multiplication by
-- 2^(n+1)*(n+1)!; a global minus sign has no effect on the norm.
def gaussNum : Nat → Int × Int
  | 0 => (1,2)
  | n+1 => let (a,b) := gaussNum n
           let c : Int := (2 : Int)*(Int.ofNat n+1)-1
           (a*c+2*b,b*c-2*a)

def realNum : Nat → Nat
  | 0 => 1
  | n+1 => realNum n*(2*(n+1)-1)

def normSq (p : Int × Int) : Int := p.1^2+p.2^2

theorem gaussian_identity (a b c : Int) :
    (a*c+2*b)^2+(b*c-2*a)^2 = (a^2+b^2)*(c^2+4) := by grind

theorem real_num_square (n : Nat) : realNum n ^ 2 = B n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [realNum,B]
    rw [← ih]
    grind

theorem norm_exact (n : Nat) : normSq (gaussNum n) = Int.ofNat (A n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [gaussNum,normSq,A] at *
    rw [gaussian_identity, ih]
    simp only [Int.ofNat_eq_natCast, Int.natCast_mul, Int.natCast_add, Int.natCast_pow]
    -- simp has rewritten the outer product; rewrite the inner subtraction.
    rw [Int.ofNat_sub (by omega)]
    simp

theorem actual_gaussian_bound (n : Nat) :
    normSq (gaussNum n) ≤ 100 * (Int.ofNat (realNum n))^2 := by
  rw [norm_exact]
  simp only [Int.ofNat_eq_natCast]
  rw [← Int.natCast_pow, real_num_square]
  have h := all_degree_ratio n
  omega

-- The three-step shift of the real binomial coefficients, after clearing
-- the common factor 8 from the product of their three denominators.
theorem shift_three (j : Nat) (hj : 1 ≤ j) :
    5*(j+1)*(j+2)*(j+3) ≤ 8*(2*j-1)*(2*j+1)*(2*j+3) := by
  obtain ⟨k,rfl⟩ : ∃ k, j=k+1 := ⟨j-1, by omega⟩
  have he : 2*(k+1)-1 = 2*k+1 := by omega
  rw [he]
  have h : 8*(2*k+1)*(2*(k+1)+1)*(2*(k+1)+3) = 5*(k+1+1)*(k+1+2)*(k+1+3) + (59*k^3+243*k^2+238*k) := by grind
  rw [h]
  omega

#print axioms gaussian_identity
#print axioms real_num_square
#print axioms norm_exact
#print axioms actual_gaussian_bound
#print axioms shift_three
