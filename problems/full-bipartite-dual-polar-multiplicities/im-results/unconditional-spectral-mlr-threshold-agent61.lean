import Lean

/-- The integer numerator of the first adjacent-rank spectral MLR minor
    after substituting Q = 1/q and a = 1/E. -/
def spectralMLRThresholdNumerator (q E : Nat) : Nat × Nat :=
  (E * E, (q + 1) * E + q)

/-- The first-rank necessary condition is exactly E >= q+2 for
    positive integer q,E.  This is an arithmetic lemma; the mathematical
    derivation identifying this numerator with the spectral minor is
    documented in the accompanying research note. -/
theorem spectralMLR_integer_threshold (q E : Nat) (hq : 0 < q) :
    (q + 1) * E + q <= E * E ↔ q + 2 <= E := by
  constructor
  · intro h
    by_contra hsmall
    have hEsmall : E <= q + 1 := by omega
    have hmul : E * E <= (q + 1) * E :=
      Nat.mul_le_mul_right E hEsmall
    omega
  · intro hlarge
    have h1 : q + 1 <= E - 1 := by omega
    have h2 : q <= E - 2 := by omega
    have hmul : (q + 1) * E <= (E - 1) * E :=
      Nat.mul_le_mul_right E h1
    have hsum : (q + 1) * E + q <= (E - 1) * E + (E - 2) :=
      Nat.add_le_add hmul h2
    have hident : (E - 1) * E + E = E * E := by
      calc
        (E - 1) * E + E = (E - 1) * E + 1 * E := by simp
        _ = ((E - 1) + 1) * E := by rw [← Nat.add_mul]
        _ = E * E := by rw [Nat.sub_add_cancel (by omega : 1 <= E)]
    have hbound : (E - 1) * E + (E - 2) <= E * E := by
      calc
        (E - 1) * E + (E - 2) <= (E - 1) * E + E := by omega
        _ = E * E := hident
    omega

/-- At the former stochastic-order boundary E=q+1, the first MLR
    numerator is strictly negative. -/
theorem spectralMLR_fails_at_E_eq_q_plus_1 (q : Nat) (hq : 0 < q) :
    ¬ ((q + 1) * (q + 1) + q <= (q + 1) * (q + 1)) := by
  omega
