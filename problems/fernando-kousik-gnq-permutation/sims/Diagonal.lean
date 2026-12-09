import Std

namespace FKDiagonal

-- The arithmetic obstruction once the nonzero fiber is partitioned into
-- free orbits of size d, and Q ≡ 1 (mod d).
theorem power_mod_one (Q d k : Nat) (hd : 1 < d) (h : Q % d = 1) :
    Q ^ k % d = 1 := by
  rw [Nat.pow_mod, h, Nat.one_pow, Nat.mod_eq_of_lt hd]

theorem obstruction (Q d k : Nat) (hd : 1 < d) (h : Q % d = 1) :
    ¬ d ∣ Q ^ k := by
  intro hdiv
  have hz : Q ^ k % d = 0 := Nat.mod_eq_zero_of_dvd hdiv
  have ho := power_mod_one Q d k hd h
  omega

#print axioms power_mod_one
#print axioms obstruction
end FKDiagonal
