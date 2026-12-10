import Std
namespace GoodPatch90

-- Adjacent vertices v,w have common geodesic exit labels x,y, at depths a,b.
-- Evaluating their distance functions at x and y bounds the exit-label metric.
theorem adjacent_exit_distance (a b d : Nat)
    (hv : a+d <= b+1) (hw : b+d <= a+1) : d <= 1 := by omega

-- If the exit labels are distinct and independent, adjacent vertices cannot
-- realize those two labels.
theorem independent_exit_labels (a b d : Nat)
    (hv : a+d <= b+1) (hw : b+d <= a+1) (hind : d >= 2) : False := by omega

-- In the six-ordinary-vertex nonbirth case, the three paired D leaves and
-- their C partners exhaust the budget. The root side receives three G edges
-- per ordinary matching edge and the D side receives one.
theorem nonbirth_boundary_counts (n : Nat) (hn : n >= 3) (budget : 2*n <= 6) :
    n = 3 ∧ 3*n = 9 := by omega

#print axioms adjacent_exit_distance
#print axioms independent_exit_labels
#print axioms nonbirth_boundary_counts
end GoodPatch90
