import Std

namespace JacobiJet41

def jet (a : Rat) : Nat → Rat
  | 0 => 1
  | 1 => a
  | k+2 => (a^2 - ((k+1 : Nat) : Rat)^2) * jet a k

-- Independently check the first-negative-jet order, with no numerical sampling.
theorem jet_positive_through (a : Rat) (N : Nat) (ha : (N : Rat) < a)
    (k : Nat) (hk : k ≤ N+1) : 0 < jet a k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    match k with
    | 0 => change (0 : Rat) < 1; decide
    | 1 =>
      have hn : (0 : Rat) ≤ (N : Rat) := Rat.natCast_nonneg
      simpa [jet] using (show 0 < a by grind)
    | j+2 =>
      have hp := ih j (by omega) (by omega)
      have hj : j+1 ≤ N := by omega
      have hj' := Rat.natCast_le_natCast.mpr hj
      have hnon : (0 : Rat) ≤ ((j+1 : Nat) : Rat) := Rat.natCast_nonneg
      have h1 : 0 < a-((j+1 : Nat) : Rat) := by grind
      have h2 : 0 < a+((j+1 : Nat) : Rat) := by grind
      have h3 := Rat.mul_pos h1 h2
      have h4 : 0 < a^2-((j+1 : Nat) : Rat)^2 := by grind
      rw [jet]
      exact Rat.mul_pos h4 hp

theorem first_negative_jet (a : Rat) (N : Nat)
    (ha : (N : Rat) < a) (hb : a < ((N+1 : Nat) : Rat)) : jet a (N+2) < 0 := by
  have hp := jet_positive_through a N ha N (by omega)
  have hn : (0 : Rat) ≤ (N : Rat) := Rat.natCast_nonneg
  have hn' : (0 : Rat) ≤ ((N+1 : Nat) : Rat) := Rat.natCast_nonneg
  have h1 : a-((N+1 : Nat) : Rat)<0 := by grind
  have h2 : 0<a+((N+1 : Nat) : Rat) := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h1 h2
  have h4 : a^2-((N+1 : Nat) : Rat)^2<0 := by grind
  rw [jet]
  have h5 := Rat.mul_lt_mul_of_pos_right h4 hp
  simpa using h5

#print axioms jet_positive_through
#print axioms first_negative_jet
end JacobiJet41
