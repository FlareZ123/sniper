import Std

/-- Extension-count induction, clearing the denominators of the ratio bound.
If (2N+8E)k <= N^2 and N a_(k-1) <= 2k a_k, then
N a_k <= 2(k+1)a_(k+1), from the extension count. -/
theorem ratio_step (N k E x y z : Nat)
    (hN : 0 < N)
    (hbound : (2*N+8*E)*k <= N*N)
    (hr : N*x <= 2*k*y)
    (he : N*y <= (k+1)*z+k*y+2*E*x) :
    N*y <= 2*(k+1)*z := by
  have h1 := Nat.mul_le_mul_right y hbound
  have h2 := Nat.mul_le_mul_left (4*E) hr
  have h3 := Nat.mul_le_mul_left (2*N) he
  have h4 : N*(N*y) <= N*(2*(k+1)*z) := by grind
  exact Nat.le_of_mul_le_mul_left h4 hN

/-- For D >= 2k+2 the negative branch bound can be dominated by a
third of the leading binomial row when k >= 4, using adjacent rows. -/
theorem three_branch_ratio (k : Nat) (hk : 4 <= k) :
    3*(k+2) <= 2*(2*k+1) := by omega

theorem coarse_mid_decay : 2*3^3 < (4 : Nat)^3 := by decide

theorem coarse_central_decay : 16*9^5 < (16 : Nat)^5 := by decide

theorem p2q_reverse_base : 2*30^2*3^29 < (4 : Nat)^29 := by decide

theorem p2q_reverse_step (A : Nat) (hA : 30 <= A) :
    3*(A+1)^2 < 4*A^2 := by
  have h := Nat.mul_le_mul_right A hA
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  grind

theorem prime_ratio_start : (64 : Nat)*26^4 <= 2^25 := by decide

theorem prime_ratio_induction (X : Nat) (hX : 26 <= X) :
    (X+1)^4 <= 2*X^4 := by
  have h : (X+1)*26 <= 27*X := by omega
  have h2 := Nat.pow_le_pow_left h 4
  have h3 : 27^4 <= 2*26^4 := by decide
  have h4 := Nat.mul_le_mul_right (X^4) h3
  have h5 : (X+1)^4*26^4 <= (2*X^4)*26^4 := by
    simp only [Nat.mul_pow] at h2
    grind
  exact Nat.le_of_mul_le_mul_right h5 (by decide)

/-- All four inequalities needed to place central indices in the middle
third follow from the coarse D condition. -/
theorem coarse_window (D h L : Nat) (hh : 3 <= h) (_hL : 1 <= L)
    (hD : 2*(max h L+2)^2 <= D) :
    8*(h+3) <= D ∧ 2*(h+3) <= D ∧ 3*(L+1) <= D := by
  have hh1 : h+2 <= max h L+2 := by omega
  have hL1 : L+2 <= max h L+2 := by omega
  have hhs := Nat.pow_le_pow_left hh1 2
  have hLs := Nat.pow_le_pow_left hL1 2
  have hhs' : 2*(h+2)^2 <= D := by omega
  have hLs' : 2*(L+2)^2 <= D := by omega
  have hs : 3*3 <= h*h := Nat.mul_le_mul hh hh
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at hhs' hLs'
  grind

#print axioms ratio_step
#print axioms three_branch_ratio
#print axioms coarse_mid_decay
#print axioms coarse_central_decay
#print axioms p2q_reverse_base
#print axioms p2q_reverse_step
#print axioms prime_ratio_start
#print axioms prime_ratio_induction
#print axioms coarse_window
