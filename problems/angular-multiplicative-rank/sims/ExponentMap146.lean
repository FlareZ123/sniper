import Std

namespace AngularMultiplicityRank

/-- If beta = p/q, the numerator and denominator of
    (2 beta - 1) / (3 beta - 2) are 2p-q and 3p-2q. -/
def exponentPair (p q : Nat) : Nat × Nat := (2*p-q, 3*p-2*q)

theorem beta_three_halves : exponentPair 3 2 = (4, 5) := rfl
theorem beta_two : exponentPair 2 1 = (3, 4) := rfl
theorem beta_seven_fifths : exponentPair 7 5 = (9, 11) := rfl

end AngularMultiplicityRank
