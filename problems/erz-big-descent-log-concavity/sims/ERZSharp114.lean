import Std

namespace ERZSharp114

-- A kernel-checked version of the three ranges in the odd-index bound.
-- D=d-k, L=(k+1)/2, k=2L-1, and S is the normalized column sum.

theorem small_range (D L k S : Rat) (_hD : 0 < D) (hL : 1 <= L)
    (hk : k = 2*L-1) (hs : L+1 <= S) (hr : D <= L^2+2) :
    D+k <= S^2 := by
  have h1 : 0 <= S-(L+1) := by grind
  have h2 : 0 <= S+(L+1) := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind

theorem intermediate_range (D L k S : Rat) (_hD : 0 < D) (hL : 2 <= L)
    (hk : k = 2*L-1) (hs : 2*L <= S) (hr : D < 2*k*L) :
    D+k < S^2 := by
  have h1 : 0 <= S-2*L := by grind
  have h2 : 0 <= S+2*L := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have he : 2*k*L+k = 4*L^2-1 := by grind
  grind

theorem second_coefficient (L : Rat) (hL : 2 <= L) :
    12*(L-1) <= L*(L+1)*(L+2) := by
  have hsq : 0 <= L^2 := Rat.pow_nonneg (by grind)
  have h1 : 0 <= (L-2)*(L^2+5*L) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- A doubled and cleared form of the large-D estimate, independent of
-- the binomial products furnishing the input lower bound on S.
theorem large_range (D k z Q : Rat) (hD : 0 < D) (hk : 0 <= k)
    (hz : 0 <= z) (hr : 2*z <= D) (hq : 4*(k+2*z) <= Q^2) :
    D^2*(D+k) <= (D+Q^2)*(D-z)^2 := by
  have h1 : 0 <= D-2*z := by grind
  have h2 : 0 <= 3*D-2*z := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 : D^2 <= 4*(D-z)^2 := by grind
  have h5 : 0 <= (D-z)^2 := Rat.pow_nonneg (by grind)
  have h6 := Rat.mul_le_mul_of_nonneg_right hq h5
  have h7 : 0 <= k+2*z := by grind
  have h8 := Rat.mul_le_mul_of_nonneg_left h4 h7
  have h9 : 0 <= D*z^2 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg hz)
  grind

-- k=1, Q=3, S=(3D+2)/(D+1), w_h/w_{h+1}=(D+2)/(D+1).
theorem first_index (D : Rat) (hD : 0 < D) :
    9*D*(D+1)*(D+2) < (D+9)*(3*D+2)^2 := by
  have h1 : 0 <= D^2 := Rat.pow_nonneg (by grind)
  have h2 : (D+9)*(3*D+2)^2 - 9*D*(D+1)*(D+2) = 2*(33*D^2+47*D+18) := by grind
  grind

-- The strict final margin after multiplying by the positive denominators.
theorem final_margin (D Q : Rat) (_hD : 0 < D) (_hQ : 0 < Q) :
    D*Q^2+Q^2+D < (D+1)*(Q^2+1) := by grind

-- Q_k(1)=F_(k+3); prove the needed odd-index Fibonacci estimate in all orders.
def fib : Nat -> Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1)+fib n

theorem fib_double_step (n : Nat) : 2*fib (n+2) <= fib (n+4) := by
  simp only [fib]
  omega

theorem fib_odd_bound (L : Nat) (hL : 2 <= L) : 4*L <= fib (2*L+2) := by
  induction L with
  | zero => omega
  | succ L ih =>
    by_cases h : L=1
    · subst L; decide
    · have hL' : 2<=L := by omega
      have hh := ih hL'
      have hs := fib_double_step (2*L)
      have he : 2*(L+1)+2=2*L+4 := by omega
      rw [he]
      omega

theorem fib_square_bound (L : Nat) (hL : 2<=L) :
    4*((2*(L : Rat)-1)*(2*(L : Rat)+1)) <= (fib (2*L+2) : Rat)^2 := by
  have h := fib_odd_bound L hL
  have h1 := Rat.natCast_le_natCast.mpr h
  push_cast at h1
  have hL' : (2 : Rat) <= (L : Rat) := Rat.natCast_le_natCast.mpr hL
  have hp : 0 <= (fib (2*L+2) : Rat)-4*(L : Rat) := by grind
  have hq : 0 <= (fib (2*L+2) : Rat)+4*(L : Rat) := by grind
  have hh := Rat.mul_nonneg hp hq
  grind

-- Cassini at z=1, as a genuinely all-order integer identity.
def q : Nat -> Int
  | 0 => 2
  | 1 => 3
  | n+2 => q (n+1) + q n

def sign : Nat -> Int
  | 0 => 1
  | n+1 => -sign n

theorem cassini_all (n : Nat) : q (n+1)^2-q n*q (n+2)=sign (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : q (n+3)=q (n+2)+q (n+1) := rfl
    have he' : q (n+2)=q (n+1)+q n := rfl
    change q (n+2)^2-q (n+1)*q (n+3)= -sign (n+1)
    grind

#print axioms small_range
#print axioms intermediate_range
#print axioms second_coefficient
#print axioms large_range
#print axioms first_index
#print axioms final_margin
#print axioms fib_double_step
#print axioms fib_odd_bound
#print axioms fib_square_bound
#print axioms cassini_all
end ERZSharp114
