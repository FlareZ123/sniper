import Std.Tactic

namespace NBD7MixedCluster36

-- Exact hub/cap credit identity and the rational scalar bounds used in the proof.
theorem hub_credit : (13127871 + 5*13806045 : Int)*7 = 6*95851112 := by decide

theorem exterior_linear_price : (79 : Int)*95851112 < 13806045*1470 := by decide

theorem exterior_tail_price : (95851112 : Int) < 13806045*15 := by decide

theorem root_credit_price : (95851112 : Int) < 13806045*56 := by decide

theorem concave_join_price : (95851112 : Int) < 13806045*(7*8) := by decide

theorem root_debit_le : (2*13806045-13127871 : Int) < 2*13806045 := by decide

-- Common-denominator form of the exact affine bound, for every integer q >= 164.
theorem affine_tail (q : Int) (hq : 164 <= q) :
    2586582187086997 * q > 424006815269563148 := by omega

end NBD7MixedCluster36

#print axioms NBD7MixedCluster36.hub_credit
#print axioms NBD7MixedCluster36.exterior_linear_price
#print axioms NBD7MixedCluster36.exterior_tail_price
#print axioms NBD7MixedCluster36.root_credit_price
#print axioms NBD7MixedCluster36.concave_join_price
#print axioms NBD7MixedCluster36.root_debit_le
#print axioms NBD7MixedCluster36.affine_tail
