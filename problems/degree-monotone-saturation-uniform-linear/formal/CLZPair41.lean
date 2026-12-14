import Std

namespace CLZPair41

/-- The arithmetic obstruction after deleting two suitably spaced vertices of a
    maximum-degree-two component: every remaining component is too small. -/
theorem degree_two_split (b r m q t : Nat)
    (hb : b >= 2*r+5) (hm : m >= b-r-2) (hm' : m <= b)
    (hq : 2*q <= m-1) (ht : t <= b-m) :
    q < b-r-2 ∧ t < b-r-2 := by omega

/-- Sum of the degree deficits below three. The graph-theoretic hypotheses
    are the bounds on the degree-zero, one and two class sizes. -/
theorem low_degree_density (n r b0 b1 b2 twiceE : Nat)
    (h0 : b0 <= r+3) (h1 : b1 <= r+4) (h2 : b2 <= 2*r+4)
    (hs : twiceE + 3*b0 + 2*b1 + b2 >= 3*n) :
    twiceE + 7*r+21 >= 3*n := by omega

/-- A spanning path after deleting a nonedge with one endpoint in the
    separator may meet at most s remaining components. -/
theorem no_surviving_excess (s c lost : Nat)
    (hs : s >= 1) (hc : c >= s+2) (hl : lost <= 1) :
    c-lost > s := by omega

/-- A tight separator is a clique complete to all nonsingleton components.
    Here t counts their vertices, z counts singleton components. -/
theorem tight_separator_size (b d s t z : Nat)
    (hs : s >= 1) (hb : b = s+t+z)
    (hdegree : s-1+t <= d) (hz : z <= s+1) :
    b <= 2*d+3 := by omega

/-- In a large subcubic pair-deletion-traceable class every degree-two
    triangle tip consumes two distinct degree-three supports. If a higher
    class exists, at most four vertices can have no external neighbor. -/
theorem cubic_upper_interface (b tips supports : Nat)
    (hb : b = tips+supports) (ht : 2*tips <= supports)
    (hs : supports <= 4) : b <= 6 := by omega

/-- A connected traceable degree-two class is a path unless it is an isolated
    cycle. Exactly two edges leave the path, including the singleton case. -/
theorem path_boundary (b internal external : Nat)
    (hb : b >= 1) (hi : internal = b-1)
    (hd : 2*b = 2*internal+external) : external = 2 := by omega

/-- Two unequal bipartition sizes cannot simultaneously permit a spanning
    path after deleting two vertices from either part. -/
theorem bipartite_pair_obstruction (a b : Nat)
    (ha : a >= 2) (hb : b >= 2)
    (hAA : b <= (a-2)+1) (hBB : a <= (b-2)+1) : False := by omega

/-- A noncubic diagonal graph has at most nine degree-three vertices and
    at most three, four, four vertices of degrees zero, one and two. -/
theorem noncubic_density (n b0 b1 b2 b3 twiceE : Nat)
    (h0 : b0 <= 3) (h1 : b1 <= 4) (h2 : b2 <= 4) (h3 : b3 <= 9)
    (hs : twiceE+4*b0+3*b1+2*b2+b3 >= 4*n) :
    twiceE+41 >= 4*n := by omega

#print axioms degree_two_split
#print axioms low_degree_density
#print axioms no_surviving_excess
#print axioms tight_separator_size
#print axioms cubic_upper_interface
#print axioms path_boundary
#print axioms bipartite_pair_obstruction
#print axioms noncubic_density
end CLZPair41
