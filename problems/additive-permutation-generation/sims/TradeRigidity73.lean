import Std.Tactic

namespace TradeRigidity73

-- A residual component has 3*l incidence edges and a missing boundary incidence.
theorem boundary_neighbor (l b d : Nat) (hd : 0 < d)
    (h : 3*l + d = 3*b) : l + 1 <= b := by omega

-- Cycle rank 3*l - (l+b) + 1 is at most l.
theorem residual_rank (l b : Int) (h : l + 1 <= b) :
    3*l - (l+b) + 1 <= l := by omega

-- If d disjoint doubled triples have been collapsed, 2e-v >= v/3.
theorem collapsed_density (v d e : Int) (hd : 3*d <= v)
    (he : e = v-d) : v <= 3*(2*e-v) := by omega

-- The pinned forcing theorem yields a uniform linear gain for v >= 30000.
theorem trade_gain (v D S : Int) (hv : 30000 <= v)
    (hD : v <= 3*D) (hS : 20000*S <= 10000*v - 2*D + 10000) :
    60000*S <= 29999*v := by omega

-- beta = 1/240000: pattern count costs 2 beta and fixed c costs beta.
theorem pattern_exponent (v S : Int) (h : 60000*S <= 29999*v) :
    240000*S + 3*v <= 120000*v - v := by omega

-- Exact integer version of 16*m^4 <= m^2 when 4*m <= denominator.
theorem squaring_bound (m d : Nat) (h : 4*m <= d) :
    16*m^4 <= d^2*m^2 := by
  have hsq := Nat.mul_le_mul h h
  have hsq' : 16*m^2 <= d^2 := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hsq
  have hmul := Nat.mul_le_mul_right (m^2) hsq'
  rw [Nat.mul_assoc, ← Nat.pow_add] at hmul
  exact hmul

-- A unique preimage contributes one extendible prefix; every ambiguous
-- prefix has at least one pair in the bad mass.
theorem prefix_sandwich (total unique bad ext ambiguous : Nat)
    (hT : total = unique + bad) (hE : ext = unique + ambiguous)
    (hA : ambiguous <= bad) : unique <= ext /\ ext <= total /\ total-ext <= bad := by
  omega

#print axioms boundary_neighbor
#print axioms residual_rank
#print axioms collapsed_density
#print axioms trade_gain
#print axioms pattern_exponent
#print axioms squaring_bound
#print axioms prefix_sandwich
end TradeRigidity73
