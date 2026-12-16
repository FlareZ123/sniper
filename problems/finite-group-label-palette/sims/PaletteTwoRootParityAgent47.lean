import Lean

namespace PaletteTwoRootParityAgent47

/--
Corrected parity conservation law for the compressed normal-incidence graph.
There are 2*q odd-degree roots, external normal components of even
incidence degrees, and g direct edges internal to the root set.
halfNormalDegreeSum is the sum of half the external normal degrees;
normalParitySum is the sum of their prescribed red parities.
-/
theorem normal_incidence_parity_identity
    (q halfNormalDegreeSum normalParitySum genuineEdgeCount
      cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 =
      (halfNormalDegreeSum + genuineEdgeCount + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hNormalAggregate : (cOutside + bOutside) % 2 = normalParitySum % 2) :
    (bRoot + bOutside) % 2 =
      (q + cRoot + genuineEdgeCount + halfNormalDegreeSum + normalParitySum) % 2 := by
  omega

/-- If every external normal has degree two and negative prescribed
parity, the total half-degree parity is q + cRoot + g, where g counts
direct genuine edges between roots. -/
theorem degree_two_all_negative_identity
    (q normalCount genuineEdgeCount cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 =
      (normalCount + genuineEdgeCount + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 = normalCount % 2) :
    (bRoot + bOutside) % 2 = (q + cRoot + genuineEdgeCount) % 2 := by
  have h := normal_incidence_parity_identity q normalCount normalCount
    genuineEdgeCount cRoot cOutside bRoot bOutside hRootHalf hTotalColor
    hAllNormalsNegative
  omega

/-- If the genuine root graph has a perfect matching, then cRoot=q mod 2.
The corrected rigid parity budget consequently reduces to the parity of
the number of genuine root edges, not to zero automatically. -/
theorem perfect_matching_parity_budget
    (q normalCount genuineEdgeCount cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 =
      (normalCount + genuineEdgeCount + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 = normalCount % 2)
    (hMatchedColors : cRoot % 2 = q % 2) :
    (bRoot + bOutside) % 2 = genuineEdgeCount % 2 := by
  have h := degree_two_all_negative_identity q normalCount genuineEdgeCount
    cRoot cOutside bRoot bOutside hRootHalf hTotalColor hAllNormalsNegative
  omega

/-- With a perfect genuine matching, an even number of genuine edges
rules out parity-badness in an all-negative degree-two-normal profile. -/
theorem even_genuine_edge_count_excludes_parity_bad
    (q normalCount genuineEdgeCount cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 =
      (normalCount + genuineEdgeCount + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 = normalCount % 2)
    (hMatchedColors : cRoot % 2 = q % 2)
    (hGenuineEven : genuineEdgeCount % 2 = 0)
    (hParityBad : (bRoot + bOutside) % 2 = 1) :
    False := by
  have h := perfect_matching_parity_budget q normalCount genuineEdgeCount
    cRoot cOutside bRoot bOutside hRootHalf hTotalColor
    hAllNormalsNegative hMatchedColors
  omega

/-- The half-degree at one root with 2*r+1 total cross incidences
and 2*l loop incidences. -/
theorem root_half_degree (r l : Nat) :
    (2 * r + 1 + 2 * l) / 2 = r + l := by
  omega

/-- In the two-root simple-graph case with one genuine edge, the corrected
all-negative degree-two-normal identity is compatible with parity-badness.
The external normals number 2*r+lu+lv; the direct genuine edge is separate. -/
theorem rigid_two_root_genuine_parity_compatible
    (r lu lv cRoot cOutside bOutside : Nat)
    (hRootColorsDiffer : cRoot % 2 = 1)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hExternalNormalsNegative : (cOutside + bOutside) % 2 =
      (2 * r + lu + lv) % 2) :
    ((r + lu) + (r + lv) + bOutside) % 2 = 1 := by
  omega

#print axioms normal_incidence_parity_identity
#print axioms degree_two_all_negative_identity
#print axioms perfect_matching_parity_budget
#print axioms even_genuine_edge_count_excludes_parity_bad
#print axioms root_half_degree
#print axioms rigid_two_root_genuine_parity_compatible

end PaletteTwoRootParityAgent47
