import Std

namespace BlockCompact34

-- Clearing denominators in the two endpoint cases of the analytic compact
-- cluster inequality. All variables are integers; the graph lemma uses
-- positive rational denominators 2*j*(p+1).
theorem endpoint_large (C p j : Int) (hj : 2 <= j)
    (hjp : j <= p+1) (hC : p+1 <= C) :
    2*C <= j*(C-j+2) := by
  have h1 : 0 <= j-2 := by omega
  have h2 : 0 <= C-j := by omega
  have h3 := Int.mul_nonneg h1 h2
  grind

theorem endpoint_small (C p j : Int) (hj : 2 <= j)
    (hjp : j <= p+1) (hC : C <= p+1) :
    2*C*(p+1) <= 2*C*j+j*(p+1)*(p+1-j) := by
  have h1 : 0 <= p+1-j := by omega
  have h2 : 0 <= j*(p+1)-2*C := by
    have h3 := Int.mul_nonneg (show 0 <= j-2 by omega) (show 0 <= p+1 by omega)
    grind
  have h3 := Int.mul_nonneg h1 h2
  grind

-- Integer wedge moment: c(c-1) >= 2kc-k(k+1).
theorem wedge_moment (c k : Int) : 2*k*c-k*(k+1) <= c*(c-1) := by
  by_cases h : k < c
  · have h1 : 0 <= c-k := by omega
    have h2 : 0 <= c-k-1 := by omega
    have h3 := Int.mul_nonneg h1 h2
    grind
  · have h1 : 0 <= k-c := by omega
    have h2 : 0 <= k+1-c := by omega
    have h3 := Int.mul_nonneg h1 h2
    grind

-- Summed label identity rearrangement, using formal variables for sums.
theorem compact_sum (C r N B A L : Int)
    (h : C*(N+1) <= A+L) (hl : L=r*N-B) :
    (C-r)*N+B+C <= A := by grind

end BlockCompact34

namespace BlockCompact34

-- Algebra behind the degree-two quotient packing bound.  Lf, B, A, S
-- count leaves, branches, large and small degree-two quotient clusters.
-- q is original order.  Use doubled coefficients to avoid rationals.
theorem run_pack_s1 (q N Lf B A S : Int)
    (hleaf : B+2 <= Lf) (hlarge : 0 <= A)
    (hsmall : S <= A+Lf+B-1)
    (hsize : 8*Lf+B+7*A+S <= q)
    (hnodes : N+1 = Lf+B+A+S) :
    11*N+46 <= 4*q := by omega

theorem run_pack_s2 (q N Lf B A S : Int)
    (hleaf : B+2 <= Lf) (hlarge : 0 <= A)
    (hsmall : S <= 2*(A+Lf+B-1))
    (hsize : 8*Lf+B+6*A+S <= q)
    (hnodes : N+1 = Lf+B+A+S) :
    13*N+69 <= 6*q := by omega

-- The exact rational aggregate bound for all q>=26; the term -1/q
-- is omitted, making this a conservative integer-cleared check.
theorem high7_large (q : Int) (hq : 26 <= q) :
    -2284604929*q + 58253034392 <= 0 := by omega

end BlockCompact34

#print axioms BlockCompact34.endpoint_large
#print axioms BlockCompact34.endpoint_small
#print axioms BlockCompact34.wedge_moment
#print axioms BlockCompact34.compact_sum
#print axioms BlockCompact34.run_pack_s1
#print axioms BlockCompact34.run_pack_s2
#print axioms BlockCompact34.high7_large
