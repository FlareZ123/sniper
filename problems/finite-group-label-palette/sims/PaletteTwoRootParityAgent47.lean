import Lean

namespace PaletteTwoRootParityAgent47

/--
General parity conservation law for a compressed normal-incidence graph.
There are 2*q odd-degree roots. The sum of half the normal incidence
degrees is halfNormalDegreeSum, and the sum of their prescribed red
parities is normalParitySum. The remaining variables are aggregate
colour and half-degree parities on the roots and on all normal components.
-/
theorem normal_incidence_parity_identity
    (q halfNormalDegreeSum normalParitySum cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 = (halfNormalDegreeSum + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hNormalAggregate : (cOutside + bOutside) % 2 = normalParitySum % 2) :
    (bRoot + bOutside) % 2 =
      (q + cRoot + halfNormalDegreeSum + normalParitySum) % 2 := by
  omega

/-- If every normal has degree two and negative prescribed parity, then
half-degree parity is determined only by half the root count and the
root elementary-colour sum. -/
theorem degree_two_all_negative_identity
    (q normalCount cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 = (normalCount + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 = normalCount % 2) :
    (bRoot + bOutside) % 2 = (q + cRoot) % 2 := by
  have h := normal_incidence_parity_identity q normalCount normalCount
    cRoot cOutside bRoot bOutside hRootHalf hTotalColor hAllNormalsNegative
  omega

/-- Once a perfect matching of genuine root comparisons gives
cRoot = q mod 2, an all-negative degree-two reserve is incompatible
with parity-badness. -/
theorem perfect_matching_excludes_parity_bad
    (q normalCount cRoot cOutside bRoot bOutside : Nat)
    (hRootHalf : bRoot % 2 = (normalCount + q) % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 = normalCount % 2)
    (hMatchedColors : cRoot % 2 = q % 2)
    (hParityBad : (bRoot + bOutside) % 2 = 1) :
    False := by
  have h := degree_two_all_negative_identity q normalCount cRoot cOutside
    bRoot bOutside hRootHalf hTotalColor hAllNormalsNegative
  omega

/-- The half-degree at one root with 2*r+1 cross incidences
and 2*l loop incidences. -/
theorem root_half_degree (r l : Nat) :
    (2 * r + 1 + 2 * l) / 2 = r + l := by
  omega

/-- The two-root rigid-reserve identity. There are 2*r+1 cross normals
and lu+lv loop normals. Every normal has degree two and negative
prescribed parity in the original gauge. -/
theorem rigid_two_root_degree_parity
    (r lu lv delta cRoot cOutside bOutside : Nat)
    (hRootColor : cRoot % 2 = delta % 2)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 =
      (2 * r + 1 + lu + lv) % 2) :
    ((r + lu) + (r + lv) + bOutside) % 2 = (delta + 1) % 2 := by
  omega

/-- If the two roots are joined by a genuine edge, their elementary
colours differ, so the rigid reserve forces even total half-degree
parity, contradicting the odd parity-bad hypothesis. -/
theorem rigid_two_root_excludes_genuine_parity_bad
    (r lu lv cRoot cOutside bOutside : Nat)
    (hRootColorsDiffer : cRoot % 2 = 1)
    (hTotalColor : (cRoot + cOutside) % 2 = 0)
    (hAllNormalsNegative : (cOutside + bOutside) % 2 =
      (2 * r + 1 + lu + lv) % 2)
    (hParityBad : ((r + lu) + (r + lv) + bOutside) % 2 = 1) :
    False := by
  have h := rigid_two_root_degree_parity r lu lv 1 cRoot cOutside bOutside
    hRootColorsDiffer hTotalColor hAllNormalsNegative
  omega

#print axioms normal_incidence_parity_identity
#print axioms degree_two_all_negative_identity
#print axioms perfect_matching_excludes_parity_bad
#print axioms root_half_degree
#print axioms rigid_two_root_degree_parity
#print axioms rigid_two_root_excludes_genuine_parity_bad

end PaletteTwoRootParityAgent47
