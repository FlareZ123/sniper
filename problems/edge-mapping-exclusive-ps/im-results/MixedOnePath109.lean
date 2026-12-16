import Std

namespace MixedOnePath109

/-- A nonclean unit row with one path exhausts its R label and all touched
    five-groups. At most two groups have ordinary vertices; any group visited
    only by anomalous endpoints has fewer than three vertices. Given the
    established even-parity premise, exactly one five-group is used. -/
theorem oneGroup (g : Nat) (hg : g ≤ 2) (hpar : (1 + g) % 2 = 0) : g = 1 := by
  omega

/-- The three candidate group-membership facts in the triangle h,b,c.
    If b does not hit c, c must hit b. At h there is exactly one flag;
    at both other vertices the two leaves are in different five-groups.
    Each triangle flag is counted twice, making that impossible. -/
theorem forcedBC (bc cb : Bool) (oneWay : bc || cb = true)
    (hitH hitB hitC : Nat) (hH : hitH = 1)
    (hB : bc = false → hitB = 0)
    (hC : cb = true → hitC = 0)
    (parity : (hitH + hitB + hitC) % 2 = 0) : bc = true := by
  cases bc <;> simp_all <;> omega

/-- Two distinct internal red tags from a clique cannot be the endpoints
    of the sole nonsingleton path when inward tags are injective. -/
theorem twoInternalRedImpossible (red : Nat) (hred : 2 ≤ red)
    (hinward : red ≤ 1) : False := by omega

/-- In a mixed mask with q8 even, the marked anchor is tight in the
    two residual cases, so the extra two tags at unit 1 force odd parity. -/
theorem tightAnchorForcesOddUnit (u0 u1 u2 d0 d1 : Nat)
    (hd1 : d1 ≤ 1)
    (hu0 : 2 + 2*d0 ≤ u0)
    (hu2 : 2 ≤ u2) (extra : 4 ≤ u1)
    (tight : u0+u1+u2 = 6+2*(d0+d1)) : d1 = 1 := by omega

/-- At a unit site with a sink receiving three internal hits, each of
    the other three leaves points to it and has at most one other
    internal hit. These other hits form a directed three-cycle. An
    ordinary arc between two saturated leaves would share the sink as
    a common outneighbor. Three ordinary sources cannot all aim at
    the sink on a single residual strand. -/
theorem sinkCapacity (ordinaryToSink ordinaryElsewhere : Nat)
    (hthree : ordinaryToSink + ordinaryElsewhere = 3)
    (hzero : ordinaryElsewhere = 0) (htwo : ordinaryToSink ≤ 2) : False := by
  omega

/-- The anchor counts all supported saturated vertices outside the q8 row,
    not merely odd ones. B=0 supplies all 32 actual tags. -/
theorem outsideAnchor (c q d S U V Nout : Nat)
    (hc : c ≤ 2) (hU : 6 + 2*d ≤ U)
    (hV : 2*(8-c) + 2*Nout + 2*S ≤ V)
    (htotal : U+V = 32) (hO : S+d+q ≥ 6) : Nout+1 ≤ c+q := by
  omega

/-- An incoming asymmetric site edge into q8 forces at least 1+c
    supported saturated vertices outside that row, which violates the
    unmarked anchor for either c=0 or c=1. -/
theorem noIncomingQ8 (c q Nout : Nat) (hq : q ≤ 1)
    (hbudget : Nout+1 ≤ c+q) (hforced : 1+c ≤ Nout) : False := by
  omega

#print axioms oneGroup
#print axioms forcedBC
#print axioms twoInternalRedImpossible
#print axioms tightAnchorForcesOddUnit
#print axioms sinkCapacity
#print axioms outsideAnchor
#print axioms noIncomingQ8
end MixedOnePath109
