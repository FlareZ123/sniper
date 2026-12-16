import Std

-- A winding bound after normalizing all arguments by pi.
-- At both endpoints: 2*N = -2*A + V, with A the upper-line
-- argument change and V the sum of vertical-side variations.
theorem total_count_transfer (n0 n1 A0 A1 V0 V1 C D : Rat)
    (h0 : 2*n0 = -2*A0 + V0) (h1 : 2*n1 = -2*A1 + V1)
    (ha : A1-A0 <= C) (hv0 : V0 <= D) (hv1 : -D <= V1) :
    n0-n1 <= C+D := by grind

-- W = F+i F' winds clockwise by a half turn at every simple
-- real root, apart from bounded endpoint errors.
theorem real_count_transfer (r0 r1 B0 B1 E0 E1 C D : Rat)
    (h0 : r0 = -B0 + E0) (h1 : r1 = -B1 + E1)
    (hb : B0-B1 <= C) (he0 : -D <= E0) (he1 : E1 <= D) :
    r1-r0 <= C+2*D := by grind

-- Subtract real counts from total counts: the nonreal count
-- may increase between endpoints by at most the two flux budgets.
theorem nonreal_count_transfer (n0 n1 r0 r1 C1 C2 : Rat)
    (hn : n0-n1 <= C1) (hr : r1-r0 <= C2) :
    n0-r0 <= n1-r1+C1+C2 := by grind

-- Distance comparison when transferring the logarithmic derivative
-- and reciprocal-square mass from a high line to a real center.
theorem distance_ratio (d D Y delta : Rat)
    (hd : delta <= d) (hdelta : 0 < delta) (hY : 0 <= Y)
    (h : D <= d+Y) :
    delta*D <= (delta+Y)*d := by
  have h1 : 0 <= Y*(d-delta) := Rat.mul_nonneg hY (by grind)
  have h2 : 0 <= delta*(d+Y-D) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Three exceptional subsets of a test interval of length R cannot
-- exhaust it under the chosen union-bound budgets.
theorem good_side_budget (R s1 s2 s3 : Rat) (hR : 0 < R)
    (h1 : 8*s1 <= R) (h2 : 8*s2 <= R) (h3 : 4*s3 <= R) :
    s1+s2+s3 < R := by grind

#print axioms total_count_transfer
#print axioms real_count_transfer
#print axioms nonreal_count_transfer
#print axioms distance_ratio
#print axioms good_side_budget
