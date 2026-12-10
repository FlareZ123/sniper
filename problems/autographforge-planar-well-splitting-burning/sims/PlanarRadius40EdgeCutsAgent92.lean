import PlanarRadius40

namespace PlanarRadius40Review
open PlanarRadius40

-- Strengthen the frozen edge-cut checker into an actual partition certificate.
-- The original checker verified coverage and size bounds, but did not require
-- the two residual shores to be subsets of V, duplicate-free, or disjoint from
-- each other and from the deleted set S.
def validEdgeCutStrong (c : EdgeCut) : Bool :=
  let (_,_,S,A,B) := c
  validEdgeCut c &&
  A.all (fun v => vertices.contains v) &&
  B.all (fun v => vertices.contains v) &&
  decide A.Nodup &&
  decide B.Nodup &&
  S.all (fun v => !A.contains v && !B.contains v) &&
  A.all (fun v => !B.contains v)

-- Every edge of the 12-vertex graph has a five-vertex deletion set whose
-- remaining vertices are exactly two disjoint anticomplete shores of size <=4.
theorem literal_edge_minimality_strong :
    vertices.all (fun x => vertices.all (fun y =>
      !(x<y && edge x y) ||
        edgeCuts.any (fun c =>
          c.1==x && c.2.1==y && validEdgeCutStrong c))) = true := by
  decide

#print axioms literal_edge_minimality_strong
end PlanarRadius40Review
