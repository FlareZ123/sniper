import Std

namespace FixedPartitionPadding12

/-- A square discrepancy survives deleting a small fraction of ordered pairs. -/
theorem padding_witness (rho q core full : Rat)
    (hr : 0 < rho) (hr1 : rho ≤ 1) (hq : 0 ≤ q)
    (hsmall : q ≤ rho/16) (hc : 3*rho/4 ≤ core)
    (hc1 : core ≤ 1) (hf : (1-q)*core-q ≤ full) :
    rho/4 < full/2 := by
  have hqc := Rat.mul_le_mul_of_nonneg_left hc1 hq
  have hqc' : q*core ≤ q := by simpa using hqc
  have he : (1-q)*core = core-q*core := by
    grind
  rw [he] at hf
  grind

/-- The probability of an ordered pair touching padding is at most twice its mass. -/
theorem pair_padding (p : Rat) (h0 : 0 ≤ p) (h1 : p ≤ 1) :
    1-p*p ≤ 2*(1-p) := by
  have h : 0 ≤ (1-p)*(1-p) := Rat.mul_nonneg (by grind) (by grind)
  have he : (1-p)*(1-p) = 1-2*p+p*p := by grind
  rw [he] at h
  grind

/-- Finite population rounding consumes at most half the near-minimum slack. -/
theorem index_slack (c tau err near : Rat)
    (hc : 0 < c) (ht : tau ≤ c/128) (he : err ≤ c/256)
    (hn : near ≤ tau + 2*err) : near ≤ c/64 := by grind

/-- One-sided label impurity remains small with an absolute comparison to the label index. -/
theorem impurity (c D lb tau err : Rat)
    (hc : 0 < c) (hD : c*D ≤ lb+tau+2*err)
    (hb : lb ≤ c/64) (ht : tau ≤ c/64) (he : err ≤ c/128) :
    D ≤ 3/64 := by
  apply Rat.le_of_mul_le_mul_left _ hc
  have hh : c*D ≤ c/64+c/64+2*(c/128) := by grind
  have heq : c/64+c/64+2*(c/128) = c*(3/64) := by grind
  exact heq ▸ hh

/-- An arithmetic bound for the Hamming-ball estimate used in the cube argument. -/
theorem hamming_base : (3:Nat)^8 ≤ 2^13 := by decide

#print axioms padding_witness
#print axioms pair_padding
#print axioms index_slack
#print axioms impurity
#print axioms hamming_base
end FixedPartitionPadding12
