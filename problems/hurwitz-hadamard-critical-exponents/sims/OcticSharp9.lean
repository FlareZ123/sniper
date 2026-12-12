import Std

namespace OcticSharp9

theorem square_nonnegative (x : Int) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  . exact Int.pow_nonneg hx
  . have h : 0 <= (-x)^2 := Int.pow_nonneg (by omega)
    grind

-- Homogenized cubic discriminant divided by the positive factor b^2.
def disc (B T N : Int) : Int :=
  N^4 - 4*B*N^3 - 4*T*N^3 + 18*B*T*N^2 - 27*B^2*T^2

theorem disc_boundary (B N : Int) :
    disc B (4*B-N) N = -(3*B-N)^2*(4*B-N)*(12*B+5*N) := by
  simp only [disc]
  grind

theorem disc_derivative_boundary (B N : Int) :
    -4*N^3 + 18*B*N^2 - 54*B^2*(4*B-N) =
      -2*(3*B-N)*(36*B^2+3*B*N-2*N^2) := by
  grind

theorem disc_difference (B T N : Int) :
    disc B (4*B-N) N - disc B T N =
      (4*B-N-T)*(-2*(3*B-N)*(36*B^2+3*B*N-2*N^2)
                    +27*B^2*(4*B-N-T)) := by
  simp only [disc]
  grind

-- The exact real-domain argument uses the same polynomial identities.
-- This integer statement proves it for any common rational denominator.
theorem tradeoff (B T N : Int) (hN : 0 < N) (hB : 0 < B)
    (hT : 0 <= T) (hb : 3*B <= N) (hd : 0 <= disc B T N) :
    4*B <= N+T := by
  apply Classical.byContradiction
  intro hn
  have hD : 0 < 4*B-N-T := by omega
  have hb4 : 0 < 4*B-N := by omega
  have hb3 : 0 <= N-3*B := by omega
  have hbN : 0 < 4*B+N := by omega
  have hs : 0 < B*B := Int.mul_pos hB hB
  have hx : 0 < (4*B-N)*(4*B+N) := Int.mul_pos hb4 hbN
  have hbn : 0 < B*N := Int.mul_pos hB hN
  have hpoly : 0 < 36*B^2+3*B*N-2*N^2 := by grind
  have hp0 : 0 <= -2*(3*B-N) := by omega
  have hp1 : 0 <= (-2*(3*B-N))*(36*B^2+3*B*N-2*N^2) :=
    Int.mul_nonneg hp0 (by omega)
  have hs27 : 0 < 27*B^2 := by grind
  have hp2 : 0 < 27*B^2*(4*B-N-T) := Int.mul_pos hs27 hD
  have hp3 : 0 < (4*B-N-T)*(-2*(3*B-N)*(36*B^2+3*B*N-2*N^2)
                    +27*B^2*(4*B-N-T)) := Int.mul_pos hD (by omega)
  have hq0 : 0 <= (3*B-N)^2 := square_nonnegative _
  have hq1 : 0 <= (3*B-N)^2*(4*B-N) := Int.mul_nonneg hq0 (by omega)
  have hq2 : 0 <= (3*B-N)^2*(4*B-N)*(12*B+5*N) :=
    Int.mul_nonneg hq1 (by omega)
  have hbound := disc_boundary B N
  have hdiff := disc_difference B T N
  grind

-- Elimination of the quadratic equation X*v^2-v+T=0.
theorem root_remainder (b X v T W : Int) (h : X*v^2 = v-T) :
    X*(-b*X*v^3 + v^2 - v + W) =
      (1-b+b*T*X-X)*v-(1-b)*T+X*W := by
  grind

-- Positive factor in the final rational lower bound, clearing all denominators.
theorem endpoint_factor (t n : Int) :
    162*n*(3*n-t)*(n-t)+9*(11*n+3*t)*(n+t)*t
      +36*n*(11*n+3*t)*t-40*n*n*(11*n+3*t) =
        (3*t-n)^2*(3*t+46*n) := by
  grind

theorem endpoint_nonnegative (t n : Int) (hn : 0 < n) (ht : 0 <= t) :
    0 <= 162*n*(3*n-t)*(n-t)+9*(11*n+3*t)*(n+t)*t
      +36*n*(11*n+3*t)*t-40*n*n*(11*n+3*t) := by
  rw [endpoint_factor]
  have hs : 0 <= (3*t-n)^2 := square_nonnegative _
  exact Int.mul_nonneg hs (by omega)

-- Evaluations of the one-residue factor at the original two roots.
theorem quadratic_bracket (a r c : Int) :
    ((-r)^2+(a+r+c)*(-r)+a*r = -c*r) /\
    ((-a)^2+(a+r+c)*(-a)+a*r = -c*a) := by
  constructor <;> grind

theorem threshold_comparisons : 27 > 24 /\ 9 < 12 := by decide

#print axioms disc_boundary
#print axioms disc_derivative_boundary
#print axioms disc_difference
#print axioms tradeoff
#print axioms root_remainder
#print axioms endpoint_factor
#print axioms endpoint_nonnegative
#print axioms quadratic_bracket
#print axioms threshold_comparisons
end OcticSharp9
