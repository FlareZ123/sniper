import Std

/-! Exact scalar identities underlying the general parabolic numerator sieve.
The rational root theorem, derivative simple-root argument, CRT and analytic
counting are proved in the manuscript, not claimed formalized here. -/

theorem parabolicDifference (x x0 y y0 a b c e f : Int)
    (h : e*f*x*x + f*a*x + e*b*y + c = 0)
    (h0 : e*f*x0*x0 + f*a*x0 + e*b*y0 + c = 0) :
    f*(x-x0)*(e*(x+x0)+a) = -e*b*(y-y0) := by
  have h1 : e*f*x*x + f*a*x + e*b*y = -c := by omega
  have h2 : e*f*x0*x0 + f*a*x0 + e*b*y0 = -c := by omega
  have hh : (e*f*x*x + f*a*x + e*b*y) - (e*f*x0*x0 + f*a*x0 + e*b*y0) = 0 := by omega
  calc
    f*(x-x0)*(e*(x+x0)+a) =
      (e*f*x*x + f*a*x + e*b*y) - (e*f*x0*x0 + f*a*x0 + e*b*y0) - e*b*(y-y0) := by grind
    _ = -e*b*(y-y0) := by rw [hh]; grind

/-- The arithmetic implication used at a prime: if valuations add to at least
an exponent, one reaches its rounded-up half. -/
theorem halfExponent (u v e : Nat) (h : e ≤ u+v) :
    (e+1)/2 ≤ u ∨ (e+1)/2 ≤ v := by omega

/-- Removing the fixed bounded coefficient from a square-divisor valuation. -/
theorem squareExtract (u v w : Nat) (h : 2*u ≤ v+w) :
    2*(u-v) ≤ w := by omega

/-- The weighted degree is i+2j and total degree i+j. This identity shows
why scaling the independent linear coefficient by h balances every leading term. -/
theorem weightedExponent (i j n J : Int) :
    (n-(i+j))+(J-j) = n-(i+2*j)+J := by omega

/-- At the denominator-sieve transition B=h^(3/2), the large-numerator
square-root loss has the target exponent 1/4 (clear denominator 4). -/
theorem largeNumeratorExponent (b : Int) (h : 6 ≤ b) : 4-b/2 ≤ 1 := by omega

#print axioms parabolicDifference
#print axioms halfExponent
#print axioms squareExtract
#print axioms weightedExponent
#print axioms largeNumeratorExponent
