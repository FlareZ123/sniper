import Std

namespace GenusCurvature79

-- A forest on a path of four vertices is specified by its three retained edges.
-- This is the actual maximum matching size: the two disjoint outer edges,
-- or a single edge, or none. The root is the first endpoint.
def matching4 (a b c : Bool) : Nat :=
  if a && c then 2 else if a || b || c then 1 else 0

def matching3 (b c : Bool) : Nat := if b || c then 1 else 0

def rootIncrement (a b c : Bool) : Nat := matching4 a b c - matching3 b c

def masks : List (Bool × Bool × Bool) :=
  [false, true].flatMap fun a => [false, true].flatMap fun b =>
    [false, true].map fun c => (a,b,c)

def weight (x j : Nat) : Nat :=
  (masks.filter fun (a,b,c) => rootIncrement a b c == j).foldl
    (fun s (a,b,c) => s + x ^ matching4 a b c) 0

-- Literal P4 weights, not a recurrence with unproved state interpretation.
theorem p4_zero (x : Nat) : weight x 0 = 1 + 4*x := by
  simp [weight, masks, rootIncrement, matching4, matching3, Nat.pow_succ]
  omega

theorem p4_one (x : Nat) : weight x 1 = x + 2*x*x := by
  simp [weight, masks, rootIncrement, matching4, matching3, Nat.pow_succ]
  grind

-- A scaled exact bound for the discrepancy between conditional Bernoulli laws.
-- b = a/n, 0 <= a <= n, n>0. Multiplying by n(n+a) removes division.
-- 4 a(n-a) <= n(n+a) follows already from (n-2a)^2 >= 0.
theorem coupling_bound (n a : Int) (hn : 0 ≤ n) (ha : 0 ≤ a) :
    4*a*(n-a) ≤ n*(n+a) := by
  have h : 0 ≤ (n-2*a)^2 := Int.sq_nonneg _
  have hna : 0 ≤ n*a := Int.mul_nonneg hn ha
  grind

-- Ground H logarithmic derivative, clearing denominators for t=a/b, Q=c/d.
-- P=(1+t)Q. The quotient is tQ/(P-1). The leaf contributes a factor two.
theorem ground_derivative (a b c d : Int) (hb : 0 ≤ b) (hq : d ≤ c) :
    a*c ≤ (a+b)*c-b*d := by
  have h : 0 ≤ b*(c-d) := Int.mul_nonneg hb (by omega)
  grind

theorem leaf_barrier_derivative (a b c d : Int) (hb : 0 ≤ b)
    (ht1 : a ≤ b) (hd : 0 ≤ d) (hq : 2*d ≤ c) :
    3*a*c ≤ 2*((a+b)*c-b*d) := by
  have h1 : 0 ≤ c*(b-a) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ b*(c-2*d) := Int.mul_nonneg hb (by omega)
  grind

-- Exact lower variance bound for Bernoulli odds k*x (k=2 or 4).
-- For x=a/b <=1 or >=1 use the corresponding squared denominator bound.
theorem smoothing_small (a b k : Int) (ha : 0 ≤ a) (hab : a ≤ b)
    (hk : k = 2 ∨ k = 4) : (b+k*a)^2 ≤ 8*k*b^2 := by
  have hb : 0 ≤ b := by omega
  have hk0 : 0 ≤ k := by omega
  have hu : 0 ≤ b+k*a := Int.add_nonneg hb (Int.mul_nonneg hk0 ha)
  have huv : b+k*a ≤ (1+k)*b := by
    have h := Int.mul_le_mul_of_nonneg_left hab hk0
    grind
  have hv : 0 ≤ (1+k)*b := Int.mul_nonneg (by omega) hb
  have hs : (b+k*a)*(b+k*a) ≤ ((1+k)*b)*((1+k)*b) :=
    Int.mul_le_mul huv huv hu hv
  have hbb : 0 ≤ b^2 := Int.sq_nonneg b
  rcases hk with h | h <;> subst k <;> grind

theorem smoothing_large (a b k : Int) (hb : 0 ≤ b) (hba : b ≤ a)
    (hk : k = 2 ∨ k = 4) : (b+k*a)^2 ≤ 8*k*a^2 := by
  have ha : 0 ≤ a := by omega
  have hk0 : 0 ≤ k := by omega
  have hu : 0 ≤ b+k*a := Int.add_nonneg hb (Int.mul_nonneg hk0 ha)
  have huv : b+k*a ≤ (1+k)*a := by grind
  have hv : 0 ≤ (1+k)*a := Int.mul_nonneg (by omega) ha
  have hs : (b+k*a)*(b+k*a) ≤ ((1+k)*a)*((1+k)*a) :=
    Int.mul_le_mul huv huv hu hv
  have haa : 0 ≤ a^2 := Int.sq_nonneg a
  rcases hk with h | h <;> subst k <;> grind

-- The exact identity behind relative LC curvature, with no division.
-- d2 = left + right - 2*center; d1 = right-left.
theorem curvature_identity (l c r : Int) :
    4*(c*c-l*r) =
      -4*c*(l+r-2*c) - (l+r-2*c)*(l+r-2*c) + (r-l)*(r-l) := by
  grind

#print axioms p4_zero
#print axioms p4_one
#print axioms coupling_bound
#print axioms ground_derivative
#print axioms leaf_barrier_derivative
#print axioms smoothing_small
#print axioms smoothing_large
#print axioms curvature_identity

end GenusCurvature79
