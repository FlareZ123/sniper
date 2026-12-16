import Std

/- Arithmetic certificates for the odd-power reflection identities.
   The graph-theoretic and Smith steps are proved in the manuscript. -/
namespace ReflectionFold83

-- N = 2(r-1)+e, e = 0 or 1. The first orbit is indexed 0.
theorem cycle_connected_orbit (r a e i : Int)
    (hr : 1 <= r) (ha : 1 <= a) (he : e = 0 ∨ e = 1)
    (hi : 0 <= i ∧ i < r) :
    (2*i <= 2*a-1 ∨ 2*(r-1)+e-2*i <= 2*a-1) ↔
    (i < a ∨ r-a <= i) := by omega

theorem cycle_middle_separation (r a e i j : Int)
    (ha : 1 <= a) (he : e = 0 ∨ e = 1)
    (hi : a <= i ∧ i < r-a) (hj : a <= j ∧ j < r-a) :
    2*a-1 < i+j ∧ 2*a-1 < 2*(r-1)+e-i-j := by omega

theorem cycle_quotient_distance (r e i j : Int)
    (he : e = 0 ∨ e = 1) (hi : 0 <= i ∧ i < r)
    (hj : i <= j ∧ j < r) :
    j-i <= i+j ∧ j-i <= 2*(r-1)+e-i-j := by omega

-- m = 2s-1 or 2s, and s = ceil(m/2).
theorem path_connected_orbit (m s a i : Int)
    (hm : m = 2*s-1 ∨ m = 2*s) (ha : 1 <= a)
    (hi : 0 <= i ∧ i < s) :
    (m-1-2*i <= 2*a-1) ↔ s-a <= i := by omega

theorem path_left_separation (m s a i j : Int)
    (hm : m = 2*s-1 ∨ m = 2*s) (ha : 1 <= a)
    (hi : 0 <= i ∧ i < s-a) (hj : 0 <= j ∧ j < s-a) :
    2*a-1 < m-1-i-j := by omega

theorem path_quotient_distance (m s i j : Int)
    (hm : m = 2*s-1 ∨ m = 2*s)
    (hi : 0 <= i ∧ i < s) (hj : i <= j ∧ j < s) :
    j-i <= m-1-i-j := by omega

theorem middle_orbit_condition (m s a i : Int)
    (hm : m = 2*s-1 ∨ m = 2*s) (hi : 0 <= i ∧ i < s) :
    (a <= i ∧ i < m-a ∧ a <= m-1-i ∧ m-1-i < m-a) ↔ a <= i := by omega

theorem fold_decreases (m s : Int) (hm : m = 2*s-1 ∨ m = 2*s)
    (h : 2 <= m) : 1 <= s ∧ s < m := by omega

#print axioms cycle_connected_orbit
#print axioms cycle_middle_separation
#print axioms cycle_quotient_distance
#print axioms path_connected_orbit
#print axioms path_left_separation
#print axioms path_quotient_distance
#print axioms middle_orbit_condition
#print axioms fold_decreases
end ReflectionFold83
