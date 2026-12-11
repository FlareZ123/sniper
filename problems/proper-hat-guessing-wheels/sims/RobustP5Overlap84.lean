import Std

namespace RobustP5Overlap84

/-- A common seven-element domain leaves six views after excluding one
possible target. One slack plus four occurrences cannot serve these. -/
theorem different_partner_short_overlap (n fx fk : Nat)
    (common : 7 ≤ n) (cover : n ≤ 1 + fx + fk)
    (freq : fx ≤ 4) (slack : fk ≤ 1) : False := by omega

/-- At opposite robust endpoints the exceptional exterior, and the two
columns containing each of two colours, cannot cover seven views. -/
theorem opposite_endpoint_different (n exception a x : Nat)
    (common : 7 ≤ n) (cover : n ≤ exception+a+x)
    (he : exception ≤ 1) (ha : a ≤ 2) (hx : x ≤ 2) : False := by omega

/-- The same separated pair needs each universal endpoint target on all but
one of eight exterior views, exceeding every interior frequency cap. -/
theorem same_pair_interior (n hits : Nat) (palette : n = 8)
    (need : n ≤ hits+1) (freq : hits ≤ 6) : False := by omega

theorem same_pair_opposite (n firstBad secondBad equal : Nat)
    (palette : n = 8) (cover : n ≤ firstBad+secondBad+equal)
    (h1 : firstBad ≤ 2) (h2 : secondBad ≤ 2) (he : equal ≤ 2) : False := by omega

/-- A forced 4-by-4 rectangle at a center must lose a center-observation
column when compared with a tight intermediate: four columns cannot fit the
three required columns, and the fourth would need multiple slack rows. -/
theorem rectangle_column_obstruction (cols req rows slack : Nat)
    (hcol : cols = 4) (hreq : req ≤ 3) (hrow : 3 ≤ rows)
    (need : req < cols → rows ≤ slack) (hslack : slack ≤ 1) : False := by omega

theorem distance_two_capacity (n : Nat) (capacity : 4*n ≤ 9) : n ≤ 2 := by omega

/-- A single rule at a center has 64 views. Ordinary neighbors consume 16
entries each, and neighbors in the adjacent arc consume at least 12 each. -/
theorem combined_degree (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (left : 16*(a-1)+12*b ≤ 64) (right : 16*(b-1)+12*a ≤ 64) : a+b ≤ 5 := by omega

/-- Components of active starts are isolated starts or pairs of consecutive
starts. Their respective covered intervals have lengths five and six. -/
theorem small_rim_start_count (m s d : Nat) (hm : m ≤ 16)
    (packing : 5*s+6*d ≤ m) : s+2*d ≤ 4 := by omega

theorem five_starts_need_seventeen (m s d : Nat)
    (packing : 5*s+6*d ≤ m) (starts : 5 ≤ s+2*d) : 17 ≤ m := by omega

/-- Arithmetic core for the density-forced five arcs. -/
theorem density_tight (v e : Nat) (hv : 0 < v) (hvmax : v ≤ 10)
    (eq : 8*e = 9*v) : v=8 ∧ e=9 := by omega

theorem incidence_equality (v e : Nat) (hv : v ≤ 40) (he : 45 ≤ e)
    (density : 8*e ≤ 9*v) : v=40 ∧ e=45 := by omega

theorem eight_sets_intersect (a b union : Nat) (ha : a=8) (hb : b=8)
    (hu : union ≤ 10) (disjoint : union=a+b) : False := by omega

#print axioms different_partner_short_overlap
#print axioms opposite_endpoint_different
#print axioms same_pair_interior
#print axioms same_pair_opposite
#print axioms rectangle_column_obstruction
#print axioms distance_two_capacity
#print axioms combined_degree
#print axioms small_rim_start_count
#print axioms five_starts_need_seventeen
#print axioms density_tight
#print axioms incidence_equality
#print axioms eight_sets_intersect
end RobustP5Overlap84
