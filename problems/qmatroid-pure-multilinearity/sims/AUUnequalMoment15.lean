import Std

namespace AUUnequalMoment15

-- If the lower anti-diagonals have vanished, the remaining correction
-- covectors vanish on the enlarged prefix of the longer chain.
theorem prefixSupport (h k l i j : Nat)
    (hk : k < h) (_lk : l < k) (ij : i <= h - k + l) (jk : j <= k) :
    i + j < h + l + 1 := by omega

-- The next short-chain coordinate has only the first uneliminated
-- anti-diagonal, at the very last long-chain coordinate.
theorem uniqueNextEntry (h l i s : Nat)
    (ih : i <= h) (sl : h + l + 1 <= s)
    (entry : i + (l + 1) = s) :
    i = h ∧ s = h + l + 1 := by omega

-- The enlarged nilpotent prefix forces a polynomial of sufficiently
-- high valuation to kill that next short-chain vector.
theorem nextShortKilled (h k l a : Nat)
    (hk : k < h) (val : h - k + l <= a) : l + 1 <= a := by omega

-- A proper K-hyperplane is too small for the image of the binary
-- (dm-2)-dimensional nonsingular pencil at a fixed nonzero vector.
theorem properImageTooSmall (d m : Nat) (hd : 3 <= d) (hm : 1 <= m) :
    d * (m - 1) < d * m - 2 := by
  have he : d * m = d * (m - 1) + d := by
    calc
      d * m = d * ((m - 1) + 1) := congrArg (fun x : Nat => d * x) (by omega)
      _ = d * (m - 1) + d := by rw [Nat.mul_add, Nat.mul_one]
  calc
    d * (m - 1) < d * (m - 1) + d - 2 := by omega
    _ = d * m - 2 := by rw [he]

-- Confluent Cauchy interpolation: a numerator of degree < r*h cannot
-- have r distinct roots each of multiplicity >= h. Arithmetic core.
theorem multiplicityBudget (r h degree : Nat) (small : degree < r * h)
    (zeros : r * h <= degree) : False := by omega

-- In the h=2 primitive-twist branch two rank-one linear parts cannot
-- differ by an invertible map of K-dimension three.
theorem pureRankBudget (r1 r2 rdiff : Nat) (a : r1 <= 1) (b : r2 <= 1)
    (subadd : rdiff <= r1 + r2) (full : 3 <= rdiff) : False := by omega

-- For h=2, B<=Q-1 contradicts the marked-pair lower bound
-- 4(Q-1)B >= 3(Q-2)Q^2+12. The factorization below avoids division.
theorem markedPairContradiction (q b : Nat) (hq : 8 <= q) (hb : b <= q - 1)
    (marks : 3 * (q - 2) * q * q + 12 <= 4 * (q - 1) * b) : False := by
  have qpos : 1 <= q := by omega
  have qminus : q - 1 <= q := by omega
  have ub1 : 4 * (q - 1) * b <= 4 * q * q := by
    have x : 4 * (q - 1) <= 4 * q := Nat.mul_le_mul_left 4 qminus
    exact Nat.mul_le_mul x (Nat.le_trans hb qminus)
  have factor : 4 < 3 * (q - 2) := by omega
  have strict : 4 * q * q < 3 * (q - 2) * q * q := by
    exact Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_right factor (by omega)) (by omega)
  omega

end AUUnequalMoment15
#print axioms AUUnequalMoment15.prefixSupport
#print axioms AUUnequalMoment15.uniqueNextEntry
#print axioms AUUnequalMoment15.nextShortKilled
#print axioms AUUnequalMoment15.properImageTooSmall
#print axioms AUUnequalMoment15.multiplicityBudget
#print axioms AUUnequalMoment15.pureRankBudget
#print axioms AUUnequalMoment15.markedPairContradiction
