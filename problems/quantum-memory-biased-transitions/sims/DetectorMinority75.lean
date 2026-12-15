import Std
set_option warningAsError true
namespace DetectorMinority75

-- Integer-scaled versions of the valuation arithmetic, not formal operator theory.
theorem nonminority_budget (scale A B C x y w : Int)
    (hx : A <= x) (hy : B <= y) (hw : scale <= w)
    (gap : C < scale + A + B) : C < w + x + y := by omega

theorem singular_detector_budget (B C x y : Int)
    (hx : B <= x) (hy : C - B < y) : C < x + y := by omega

theorem boundary_budget (C A b skips : Int)
    (h : C - A - b < skips) : C < skips + A + b := by omega

theorem trace_budget_impossible (scale A B r k pairVal : Int)
    (hB : B <= 2 * scale + r)
    (hgap : -scale < A + B)
    (hpair : pairVal = -k - r)
    (hk : 6 * scale + r <= k)
    (htrace : 2 * A <= pairVal) : False := by omega

theorem complement_test (a b : Int) (ha : a = 0 ∨ a = 1)
    (hb : b = 1 - a) : b = 0 ∨ b = 1 := by omega

theorem selected_test_unit (a b c d : Int)
    (h1 : a + b = 1) (h2 : c + d = 1) : a + b = c + d := by omega

#print axioms nonminority_budget
#print axioms singular_detector_budget
#print axioms boundary_budget
#print axioms trace_budget_impossible
#print axioms complement_test
#print axioms selected_test_unit
-- Centered lattice square-trace obstruction (scaled integer valuations).
theorem diagonal_trace_budget (scale r c : Int)
    (hs : 0 < scale) (hc : scale <= c) : r < 2*c+r := by omega

theorem cross_trace_budget (scale r c d t : Int)
    (hc : scale <= c) (hd : scale <= d)
    (ht : r - 3*scale < t) : r < scale+c+d+t := by omega

theorem normalized_overlap_threshold (scale r t : Int)
    (hs : 0 < scale) (ht : t <= r - 3*scale) :
    t-scale-r <= -4*scale ∧ t-scale-r < -scale := by omega

theorem approximate_cross_budget (scale r c d t eps : Int)
    (hc : scale-eps <= c) (hd : scale-eps <= d)
    (ht : r-3*scale+2*eps < t) : r < scale+c+d+t := by omega

theorem simplex_gap (w a b : Int) (hmin : a = w) (hgap : w+1 <= b) :
    a < b := by omega

#print axioms diagonal_trace_budget
#print axioms cross_trace_budget
#print axioms normalized_overlap_threshold
#print axioms approximate_cross_budget
#print axioms simplex_gap
end DetectorMinority75
