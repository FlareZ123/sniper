import Std

set_option warningAsError true

/- Rank conditioning: exponent from the rank probability and the extension
   factor equals the difference of the two centered square exponents. -/
theorem rank_weight_exp (M d e : Int) :
    -(M-e)*(d-e)+e*(d-e)+(d-e)*(d-e) = -(d-e)*(M-d-e) := by
  grind

theorem centered_square_exp (M d e : Int) :
    4*(-(d-e)*(M-d-e)) = (2*d-M)*(2*d-M)-(2*e-M)*(2*e-M) := by
  grind

theorem deficiency_exp (M d t : Int) :
    -(d-(d-t))*(M-d-(d-t)) = -t*(M-2*d+t) := by
  grind

/- On the subcritical half, the rank penalty at a boundary rank e is
   minimized at the smallest allowed target dimension b. -/
theorem boundary_penalty_monotone (M d e b : Int)
    (hbd : b ≤ d) (hd : 2*d ≤ M) :
    (b-e)*(M-b-e) ≤ (d-e)*(M-d-e) := by
  have h1 : 0 ≤ d-b := by omega
  have h2 : 0 ≤ M-d-b := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : (d-e)*(M-d-e)-(b-e)*(M-b-e) = (d-b)*(M-d-b) := by grind
  omega

/- The three low-rank estimates for exterior, symmetric or mixed tensors.
   Multiply by 4 to avoid fractions in the dimension bound. -/
theorem lowrank_two (n M : Int) (hn : 96 ≤ n) (hM : n*(n-1) ≤ 2*M) :
    4*(5*n+11-M) ≤ -n*n := by
  have h1 : 0 ≤ n*(n-22) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ n*(n-24) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem lowrank_one (n M : Int) (hn : 96 ≤ n) (hM : n*(n-1) ≤ 2*M) :
    2*n*n+16*n+40-8*M ≤ -n*n := by
  have h1 : 0 ≤ n*(n-24) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem lowrank_zero (n M : Int) (hn : 96 ≤ n) (hM : n*(n-1) ≤ 2*M) :
    4*(n*n-3*M+9) ≤ -n*n := by
  have h1 : 0 ≤ n*(n-8) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem full_lowrank_one (n : Int) (hn : 96 ≤ n) :
    4*(3*n+5-n*n) ≤ -n*n := by
  have h1 : 0 ≤ n*(n-8) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem full_lowrank_zero (n : Int) (hn : 96 ≤ n) :
    4*(-n*n+4) ≤ -n*n := by
  have h1 : 0 ≤ n*(n-1) := Int.mul_nonneg (by omega) (by omega)
  grind

/- If the central rank is accessible and M >= n(n-1)/2, the boundary
   exponent loss dominates the trivial upper bound q^(n^2). -/
theorem upper_boundary_penalty (n M : Int)
    (hn : 96 ≤ n) (hM : n*(n-1) ≤ 2*M) :
    4*n*n-(M-4)*(M-4)+1 ≤ -n*n := by
  have h1 : 0 ≤ n*(n-26) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 12*n ≤ M-4 := by grind
  have h3 : 0 ≤ (M-4-12*n)*(M-4+12*n) := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0 ≤ n*(n-1) := Int.mul_nonneg (by omega) (by omega)
  grind

/- Tail of the central rank window: the exponent penalty is at least
   5M^2/64 when |e-M/2| >= 3M/8 and the reference is within M/4. -/
theorem central_window_penalty (M a b : Int)
    (hM : 0 ≤ M) (ha : 3*M ≤ 8*a) (hb : 0 ≤ b) (hb' : 4*b ≤ M) :
    5*M*M ≤ 64*(a*a-b*b) := by
  have h1 : 0 ≤ (8*a-3*M)*(8*a+3*M) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (M-4*b)*(M+4*b) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem negligible_tail (M : Int) (hM : 16 ≤ M) :
    64*M+8*M ≤ 5*M*M := by
  have h : 0 ≤ M*(5*M-72) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem ambient_tail_dominates (n M : Int) (hn : 96 ≤ n)
    (hM : n*(n-1) ≤ 2*M) : 8*(n-25) ≤ M := by
  have h : 0 ≤ n*(n-17) := Int.mul_nonneg (by omega) (by omega)
  grind
