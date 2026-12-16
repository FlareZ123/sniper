import Std
namespace PrimeKrawtchouk87

-- Krawtchouk second argument is positive, and its normalization is
-- >= 1/(d-1), precisely in the range needed for our induction.
theorem k2_lower (d D : Int) (_hd : 0 < d) (hD : 2*d <= D*D) :
    d <= D*D-d := by omega

-- The cubic Krawtchouk value is at most the second one in magnitude:
-- multiply by the positive denominator d(d-1)(d-2).
theorem k3_comparison (d D : Int) (hd : 4 <= d)
    (hD : 0 <= D) (hD' : D <= d-2) (h : 2*d <= D*D) :
    -(d-2)*(D*D-d) <= D*(D*D-3*d+2) ∧
    D*(D*D-3*d+2) <= (d-2)*(D*D-d) := by
  have h1 := Int.mul_nonneg (show 0 <= d-2-D by omega) (show 0 <= D*D-d by omega)
  have h2 := Int.mul_nonneg hD (show 0 <= 2*d-2 by omega)
  have h3 := Int.mul_nonneg hD (show 0 <= D*D-2*d+1 by omega)
  grind

-- For d>=16, C(d,4)/(d-1)^2 >= d^2/32 after cancellation.
theorem binomial_four (d : Int) (hd : 16 <= d) :
    3*d*(d-1) <= 4*(d-2)*(d-3) := by
  have h := Int.mul_nonneg (show 0 <= d-16 by omega) (show 0 <= d-1 by omega)
  grind

-- In the boundary regime of the induction, sqrt(2d) <= d/8.
theorem root_bound (d : Int) (hd : 256 <= d) :
    128*d <= d*d := by
  have h := Int.mul_nonneg (show 0 <= d-128 by omega) (show 0 <= d by omega)
  grind

-- Exact scalar step in the endpoint-probability argument:
-- p0 <= (1-p0)/(2N-1) gives p0 <= 1/(2N).
theorem endpoint_probability (n p : Rat) (_hn : 1 <= n)
    (h : p*(2*n-1) <= 1-p) : p*(2*n) <= 1 := by grind

-- Sharp coefficient envelope for a probability mixture, after
-- clearing denominators. Here x^2 denotes the normalized target.
theorem mixture_bound (n p u : Rat) (_hn : 1 <= n)
    (hp : 2*n*p <= 1) (hu : u <= 1) :
    (2*n-1)*p+(1-p)*(2*n*u-1) <= (2*n-1)*u := by
  have h := Rat.mul_nonneg (show 0 <= 1-2*n*p by grind) (show 0 <= 1-u by grind)
  grind

-- Central-gap weight ratio simplifies as stated.
theorem central_ratio (n k : Rat) :
    (n-k)*(2*k+2)*(2*k+1) = (k+1)*(2*n-2*k)*(2*k+1) := by grind

-- Noncentral regime joins the central window for N>=65.
theorem window_overlap (n k : Int) (hn : 65 <= n) (hk : 0 <= k)
    (h : k*k < n) : 3*k <= n := by
  by_cases hg : 3*k <= n
  · exact hg
  · have h1 : 22 <= k := by omega
    have h2 := Int.mul_nonneg (show 0 <= k-3 by omega) (show 0 <= k by omega)
    grind

#print axioms k2_lower
#print axioms k3_comparison
#print axioms binomial_four
#print axioms root_bound
#print axioms endpoint_probability
#print axioms mixture_bound
#print axioms central_ratio
#print axioms window_overlap
end PrimeKrawtchouk87
