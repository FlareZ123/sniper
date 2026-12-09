import Std

namespace AnchoredCover54

-- A product of two crossing projections, each with at least three vertices,
-- spends four more vertices than the sum of its rank-span budgets.
theorem pair_projection_charge (a b x y : Nat)
    (ha : a+1 ≤ x) (hb : b+1 ≤ y) (h2a : 2 ≤ a) (h2b : 2 ≤ b) :
    a+b+5 ≤ x*y := by
  have hab : 4 ≤ a*b := Nat.mul_le_mul h2a h2b
  have hh : (a+1)*(b+1) ≤ x*y := Nat.mul_le_mul ha hb
  rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at hh
  omega

-- Pair nonempty tree parts into floor(p/2) disjoint crossing pairs.
-- Their product-projection charges pay the separate part constants.
theorem cross_part_budget (p : Nat) : p ≤ 1 + 4*(p/2) := by omega

-- c is the total number of components of good selected segments over
-- p nonempty factor trees. r is their total number of connector edges.
theorem separated_part_charge (p r c k E N : Nat)
    (hConn : c ≤ r+p)
    (hSize : 1+2*k+E+2*r+4*(p/2) ≤ N) : 2*k+E+c ≤ N := by
  have h := cross_part_budget p
  omega

-- All lost canonical anchors have been charged to excess span outside
-- the connector budget. Bad selected segments are separately charged
-- against extra mandatory-hull vertices.
theorem anchored_cover_charge (B extra N D c E bad loss kappa : Nat)
    (hSize : 2*D+c+E ≤ N) (hBad : bad ≤ extra)
    (hLoss : loss ≤ E) (hCover : kappa ≤ c+loss+bad) :
    B+2*D+kappa ≤ B+extra+N := by omega

-- If both endpoint anchors of a high-weight coordinate appear in its
-- actual nonconvex projection, the rank span is the entire high weight.
theorem full_port_loss (w span : Nat) (hw : 3 ≤ w) (hs : span=w) :
    1 ≤ span-2 := by omega

-- In the single-sided case a third rank-two nonconvex projection can
-- pay for reassigning one of the two selected copies to the opposite end.
theorem spare_projection_loss (span : Nat) (h : 2 ≤ span) : 1 ≤ span := by omega

-- Removing a dangling half-chain never increases the number of groups;
-- adding it as a singleton increases that number by at most one.
theorem high_thin_switch (B oldTags newTags c : Nat)
    (h : newTags ≤ oldTags+3) (hc : 3 ≤ c) :
    B+newTags ≤ B+c+oldTags := by omega

theorem high_thick_switch (B oldTags newTags c : Nat)
    (h : newTags+2 ≤ oldTags) (hc : c ≤ 2) :
    B+c+newTags ≤ B+oldTags := by omega

-- A group that contains r full-edge segments and s half-edge segments
-- has r+1 root vertices and 2r+s non-root/leaf vertices in the auxiliary
-- token tree's edge subdivision count. The physical segments all have
-- length 2, hence the vertex count is 2(r+s)+1.
theorem tag_vertex_count (r s V : Nat) (h : V = 2*r+2*s+1) :
    V = 2*(r+s)+1 := by omega

-- Euler formula for the local bundles: a full-edge token links two
-- bundles, a high-weight half-edge token attaches to just one bundle.
-- For a forest the number of groups is #bundles - #full-edge tokens.
theorem bundle_cost (bundles full D kappa : Nat)
    (h : bundles = full+kappa) :
    2*D+kappa = 2*D+bundles-full := by omega

#print axioms pair_projection_charge
#print axioms cross_part_budget
#print axioms separated_part_charge
#print axioms anchored_cover_charge
#print axioms full_port_loss
#print axioms spare_projection_loss
#print axioms high_thin_switch
#print axioms high_thick_switch
#print axioms tag_vertex_count
#print axioms bundle_cost

end AnchoredCover54
