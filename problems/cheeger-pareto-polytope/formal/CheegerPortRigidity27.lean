import Std

namespace CheegerPortRigidity27

/- Integer-scaled scalar cores only. The graph cuts and tree arguments
   supplying these inequalities are analytic in the manuscript. -/

theorem three_complement_cuts_force_zero
    (r r0 r1 r2 : Int)
    (hnonneg : 0 ≤ r)
    (hsum : r0 + r1 + r2 = r)
    (h0 : r ≤ 2 * r0) (h1 : r ≤ 2 * r1) (h2 : r ≤ 2 * r2) :
    r = 0 := by
  omega

theorem positive_component_contradiction
    (r r0 r1 r2 : Int)
    (hpositive : 0 < r)
    (hsum : r0 + r1 + r2 = r)
    (h0 : r ≤ 2 * r0) (h1 : r ≤ 2 * r1) (h2 : r ≤ 2 * r2) :
    False := by
  omega

theorem three_strict_triangle_rows
    (a b c : Int)
    (h0 : 1 ≤ a + b - c)
    (h1 : 1 ≤ a + c - b)
    (h2 : 1 ≤ b + c - a) :
    3 ≤ a + b + c := by
  omega

theorem q_component_ports_one_each
    (a b c : Int)
    (hsum : a + b + c = 3)
    (h0 : 1 ≤ a + b - c)
    (h1 : 1 ≤ a + c - b)
    (h2 : 1 ≤ b + c - a) :
    a = 1 ∧ b = 1 ∧ c = 1 := by
  omega

theorem boolean_ports_cannot_split
    (a b c : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1) (hc : 0 ≤ c ∧ c ≤ 1)
    (h0 : c ≤ a + b) (h1 : b ≤ a + c) (h2 : a ≤ b + c)
    (k0 : 1 - c ≤ (1 - a) + (1 - b))
    (k1 : 1 - b ≤ (1 - a) + (1 - c))
    (k2 : 1 - a ≤ (1 - b) + (1 - c)) :
    a = b ∧ b = c := by
  omega

theorem balanced_p_ports
    (r a b c : Int)
    (hsum : a + b + c = r)
    (h0 : r - 2 * a ≤ 1) (h1 : r - 2 * b ≤ 1) (h2 : r - 2 * c ≤ 1)
    (k0 : (6 - r) - 2 * (2 - a) ≤ 1)
    (k1 : (6 - r) - 2 * (2 - b) ≤ 1)
    (k2 : (6 - r) - 2 * (2 - c) ≤ 1) :
    r = 3 ∧ a = 1 ∧ b = 1 ∧ c = 1 := by
  omega

theorem hub_equal_color_counts
    (a12 a13 a14 a23 a24 a34 : Int)
    (h1 : a12 + a13 + a14 = a12 + a13 + a23)
    (h2 : a12 + a13 + a14 = a12 + a13 + a24)
    (h3 : a12 + a13 + a14 = a12 + a14 + a23)
    (h4 : a12 + a13 + a14 = a13 + a14 + a23)
    (h5 : a12 + a13 + a14 = a13 + a14 + a34) :
    a12 = a13 ∧ a13 = a14 ∧ a14 = a23 ∧ a23 = a24 ∧ a24 = a34 := by
  omega

theorem connected_p_improved_edge_bound
    (n edges internalEdges m g components : Nat)
    (hedges : edges = internalEdges + 18 * m)
    (hforest : n ≤ internalEdges + components)
    (hcomp : components ≤ 6 * g + 5) :
    n + 18 * m ≤ edges + 6 * g + 5 := by
  omega

theorem divisibility_case_edge_bound
    (n edges m : Nat)
    (hbound : n + 18 * m ≤ edges + 6 * m + 5) :
    n + 12 * m ≤ edges + 5 := by
  omega

#print axioms three_complement_cuts_force_zero
#print axioms positive_component_contradiction
#print axioms three_strict_triangle_rows
#print axioms q_component_ports_one_each
#print axioms boolean_ports_cannot_split
#print axioms balanced_p_ports
#print axioms hub_equal_color_counts
#print axioms connected_p_improved_edge_bound
#print axioms divisibility_case_edge_bound

end CheegerPortRigidity27
