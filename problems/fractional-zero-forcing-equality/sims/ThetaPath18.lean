import Std
namespace ThetaPath18

-- At an outside vertex whose external neighbors all avoid a fort,
-- two internal path-neighbor indicators cannot sum to one.
theorem path_zero_step (a b : Nat) (ha : a = 0) (hb : b ≤ 1)
    (hfort : a + b ≠ 1) : b = 0 := by omega

theorem theta_endpoint_zero (a b c : Nat) (hb : b = 0) (hc : c = 0)
    (ha : a ≤ 1) (hfort : a + b + c ≠ 1) : a = 0 := by omega

-- Half weights on three neighbors hit every fort that hits each pair.
theorem three_pair_cover (a b c : Nat)
    (hab : 1 ≤ a+b) (hac : 1 ≤ a+c) (hbc : 1 ≤ b+c) :
    2 ≤ a+b+c := by omega

-- Average four minimum transversals, then remove one unit from
-- their common vertex.  A hit there requires an extra hit in the family.
theorem four_set_cover (a b c d x : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d)
    (hx : x ≤ 1) (hExtra : x = 1 → 5 ≤ a+b+c+d) :
    4+x ≤ a+b+c+d := by
  by_cases h : x = 1
  · have := hExtra h
    omega
  · omega

-- Use integer weights after clearing denominators.  Q is unit vertex
-- capacity; Delta is the deficit in these scaled units.
theorem seed_saturation (Q Delta load unused excess : Nat)
    (hcap : load ≤ Q) (h : Q-load+unused+excess ≤ Delta) :
    Q ≤ load+Delta := by omega

-- Branch mass is the summed load minus repeated hits.  The same
-- minimum-set deficit pays for both missing load and repeated hits.
theorem branch_hit_mass (Q k Delta load mass deficit excess : Nat)
    (hload : k*Q ≤ load+deficit)
    (hmass : load ≤ mass+excess) (hbudget : deficit+excess ≤ Delta) :
    k*Q ≤ mass+Delta := by omega

theorem interface_mass (Q k Delta mass good blocked bad1 bad2 : Nat)
    (hk : k ≥ 1) (hmass : k*Q ≤ mass+Delta)
    (hblocked : blocked ≤ (k-1)*Q)
    (hbad1 : bad1 ≤ Delta) (hbad2 : bad2 ≤ Delta)
    (hremove : mass ≤ good+blocked+bad1+bad2) :
    Q ≤ good+3*Delta := by
  have he : k*Q = (k-1)*Q+Q := by
    have hk' : k = (k-1)+1 := by omega
    calc
      k*Q = ((k-1)+1)*Q := congrArg (· * Q) hk'
      _ = (k-1)*Q+Q := by simp [Nat.add_mul]
  omega

theorem local_class_mass (Q Delta load good bad1 bad2 : Nat)
    (hload : Q ≤ load+Delta) (hbad1 : bad1 ≤ Delta)
    (hbad2 : bad2 ≤ Delta) (hremove : load ≤ good+bad1+bad2) :
    Q ≤ good+3*Delta := by omega

theorem same_path_deficit (Q Delta localMass interfaceMass : Nat)
    (hlocal : Q ≤ localMass+3*Delta)
    (hinterface : Q ≤ interfaceMass+3*Delta)
    (hcap : localMass+interfaceMass ≤ Q) : Q ≤ 6*Delta := by omega

-- Cycle rank r=c+2t, and c+t disjoint private-cycle forts already
-- suffice if there is at least one rank-one block.  Otherwise a
-- disjoint bridge-backbone fort supplies the additional unit.
theorem rank_one_present (c t : Nat) (hc : 1 ≤ c) :
    c+2*t+1 ≤ 2*(c+t) := by omega

theorem rank_two_only (t : Nat) : 2*t+1 ≤ 2*(t+1) := by omega

end ThetaPath18
#print axioms ThetaPath18.path_zero_step
#print axioms ThetaPath18.theta_endpoint_zero
#print axioms ThetaPath18.three_pair_cover
#print axioms ThetaPath18.four_set_cover
#print axioms ThetaPath18.seed_saturation
#print axioms ThetaPath18.branch_hit_mass
#print axioms ThetaPath18.interface_mass
#print axioms ThetaPath18.local_class_mass
#print axioms ThetaPath18.same_path_deficit
#print axioms ThetaPath18.rank_one_present
#print axioms ThetaPath18.rank_two_only
