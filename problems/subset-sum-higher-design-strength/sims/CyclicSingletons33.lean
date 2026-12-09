import Lean
import Std

/-! Independent cyclic singleton review: scalar comparison lemmas and
literal finite arithmetic exceptions. The Fourier derivation, divisor
averages, binomial monotonicity/Vandermonde, and classification are analytic.
This file does not use a floating-point or empirical large-order cutoff. -/
namespace CyclicSingletons33

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def phi (d : Nat) : Nat := ((List.range d).filter fun a => Nat.gcd a d == 1).length

def unitCount (n k : Nat) : Nat := ((List.range (k+1)).filter fun a => Nat.gcd a n == 1).length

def errorBudget (N k : Nat) : Nat := ((List.range (k+1)).map fun a =>
  if 2 ≤ a ∧ N % a = 0 then phi (2*a) * choose (N/a-2) ((k-a)/(2*a)) else 0).sum

def failsBound (N k : Nat) : Bool :=
  if 3 ≤ k ∧ k < N then decide (choose (N-2) ((k-1)/2) ≤ errorBudget N k + unitCount (2*N) k)
  else false

def exceptions : List (Nat × Nat) := [(4,3),(6,3),(6,4),(6,5),(8,4)]

-- All small N needed by the analytic proof; exhaustive comparison of
-- literal divisors, totients, unit counts and binomial coefficients.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem exact_small_exceptions :
  ((List.range 15).flatMap fun N =>
    ((List.range N).filter (failsBound N)).map fun k => (N,k)) = exceptions := by decide

-- N=9+t, k=5. The denominator-cleared binomial has positive slack.
theorem k5_slack (t : Nat) : (t+7)*(t+6) = 30 + (t*t+13*t+12) := by grind

-- N=10+t, k=6; 2D > 2(N+13).
theorem k6_slack (t : Nat) : (t+8)*(t+7) = 2*(t+23)+(t*t+13*t+10) := by grind

-- N=10+t, k=7,8; 6D > 6(N+28).
theorem k78_slack (t : Nat) :
    (t+8)*(t+7)*(t+6) = 6*(t+38)+(t^3+21*t^2+140*t+108) := by grind

-- N=10+t, k=9,10. Clear the denominator 24 of D and of
-- (N/2-2)(N/2-3) + 2(N/3-2) + 45.
theorem k910_slack (t : Nat) :
    (t+8)*(t+7)*(t+6)*(t+5) =
      6*(t+6)*(t+4)+16*(t+4)+1080+
      (t^4+26*t^3+245*t^2+990*t+392) := by grind

-- B=8+t; 6 choose(B,3) > 30B.
theorem high_binomial_slack (t : Nat) :
    (t+8)*(t+7)*(t+6) = 30*(t+8)+(t^3+21*t^2+116*t+96) := by grind

-- The two small-degree polynomial positivity assertions used in the
-- even-order coset-discrepancy Vandermonde bound.
theorem second_row_middle (N k : Nat) (hN : 4 ≤ N) (hk : k < N) :
    2*((k-1)/4) ≤ N/2-2+1 := by omega

theorem third_row_middle (N k : Nat) (hN : 4 ≤ N) (hk : k < N) :
    2*((k-1)/3) ≤ (2*N)/3-2+1 := by omega

theorem gap_lower (k : Nat) (hk : 1 ≤ k) :
    k ≤ 6*((k-1)/2-(k-1)/3)+12 := by omega

theorem gap_upper (N k : Nat) (hk : k < N) :
    6*((k-1)/2-(k-1)/3) ≤ N+4 := by omega

theorem ratio_floor (N k : Nat) (hN : 18 ≤ N) (hk : k < N) :
    3*((k-1)/2-(k-1)/3) ≤ 2*(N-(2*N)/3) := by omega

-- The exceptional n=12, k=3 or 4, and k=5 comparisons, clearing
-- the denominator 4 or 2 in M_n. c2 = parity, c3 = -1 or 2,
-- c4 = 0 for odd x, and -2 or 2 for even x.
theorem n12_small (c2 c3 c4 : Int)
    (h3 : c3 = -1 ∨ c3 = 2)
    (h24 : (c2 = -1 ∧ c4 = 0) ∨ (c2 = 1 ∧ (c4 = -2 ∨ c4 = 2))) :
    4*(-4*c2+c4+c2*c3) ≠ c4*c3 ∧
    2*(6*c2+c4+c2*c3) ≠ c4*c3 := by
  rcases h3 with h3 | h3 <;> rcases h24 with h24 | h24
  all_goals rcases h24 with ⟨h2,h4⟩
  all_goals first | (rcases h4 with h4 | h4 <;> subst_vars <;> decide) | (subst_vars; decide)

#print axioms exact_small_exceptions
#print axioms k5_slack
#print axioms k6_slack
#print axioms k78_slack
#print axioms k910_slack
#print axioms high_binomial_slack
#print axioms second_row_middle
#print axioms third_row_middle
#print axioms gap_lower
#print axioms gap_upper
#print axioms ratio_floor
#print axioms n12_small
end CyclicSingletons33
