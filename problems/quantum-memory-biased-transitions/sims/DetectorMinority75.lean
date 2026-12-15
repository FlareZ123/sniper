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
    (hscale : 0 < scale)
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
end DetectorMinority75
