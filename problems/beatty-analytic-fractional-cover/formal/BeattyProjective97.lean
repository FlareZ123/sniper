import Std

namespace BeattyProjective97

/-- For ten pairwise independent uniform ternary coordinates the first
and second factorial moments force a forbidden divisibility if every
word has at least three zero coordinates.  N is the number of grid
coefficient vectors, and c_j counts those with j zeros. -/
theorem ten_no_three_minimum
    (h c3 c4 c5 c6 c7 c8 c9 c10 : Nat)
    (h0 : c3+c4+c5+c6+c7+c8+c9+c10 = 3^h)
    (h1 : 3*(3*c3+4*c4+5*c5+6*c6+7*c7+8*c8+9*c9+10*c10) = 10*3^h)
    (h2 : 9*(6*c3+12*c4+20*c5+30*c6+42*c7+56*c8+72*c9+90*c10) = 90*3^h) : False := by
  have hz : c4+c5+c6+c7+c8+c9 = 0 := by omega
  have hn : 21*c10 = 3^h := by omega
  have hc : Nat.Coprime 7 3 := by decide
  have hd : 7 ∣ 3^h := by
    refine ⟨3*c10, ?_⟩
    omega
  have hp := hc.pow_right h
  have ho : 7 ∣ 1 := hp.dvd_of_dvd_mul_right (by simpa using hd : 7 ∣ 1 * 3^h)
  omega

/-- A more general equality-case arithmetic contradiction: if the
probability of an all-zero word has denominator p*(3p-2), it cannot be
an integral multiple of 1/p^h when 3p-2 is coprime to p. -/
theorem no_power_denominator (p h c : Nat) (a : 1 < 3*p-2)
    (cop : Nat.Coprime (3*p-2) p) : p*(3*p-2)*c ≠ p^h := by
  intro e
  have hd : (3*p-2) ∣ p^h := by
    refine ⟨p*c, ?_⟩
    rw [← e]
    ac_rfl
  have hp := cop.pow_right h
  have ho : (3*p-2) ∣ 1 := hp.dvd_of_dvd_mul_right (by simpa using hd : (3*p-2) ∣ 1*p^h)
  exact (Nat.not_dvd_of_pos_of_lt (by decide : 0 < 1) a) ho

#print axioms ten_no_three_minimum
#print axioms no_power_denominator
end BeattyProjective97
