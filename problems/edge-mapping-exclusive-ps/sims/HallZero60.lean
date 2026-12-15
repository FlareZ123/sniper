import Std

namespace HallZero60

/-- The arithmetic core of the weighted-deletion argument for H1.
    `h` is the number of vertices left after deleting A and its neighbours. -/
theorem weighted_deletion_implies_H1
    (q k a o m h : Int)
    (hdel : h >= q - a - o - m)
    (hout : o <= 2 * a)
    (hweight : 10 * (q + k) >= 30 * a + 10 * o + 12 * h) :
    14 * a <= (10 * k - 2 * q) + 12 * m := by
  omega

/-- Rearrangement showing that the Hall deficiency is at most d/14. -/
theorem hall_deficiency_bound
    (a m d : Int)
    (hHall : 14 * a <= d + 12 * m) :
    14 * (a - m) <= d - 2 * m := by
  omega

/-- For d < 14, every subset has at least as many mutual-source neighbours. -/
theorem hall_covers_when_d_lt_14
    (a m d : Int)
    (ha : 0 <= a) (hm : 0 <= m)
    (hd : d < 14)
    (hHall : 14 * a <= d + 12 * m) :
    a <= m := by
  omega

/-- For the K=6 nonmaximal rows, d <= 16 and two or more mutual neighbours
    also force zero Hall deficiency. -/
theorem hall_covers_when_d_le_16_and_m_ge_2
    (a m d : Int)
    (ha : 0 <= a) (hm : 2 <= m)
    (hd : d <= 16)
    (hHall : 14 * a <= d + 12 * m) :
    a <= m := by
  omega

/-- In the two nonmaximal K=6 rows, d=14 or d=16. -/
theorem nonmaximal_k6_constants (k q d : Int)
    (hk : k = 2 \/ k = 3)
    (hq : (k = 2 -> q = 3) /\ (k = 3 -> q = 7))
    (hd : d = 10 * k - 2 * q) :
    d = 14 \/ d = 16 := by
  rcases hk with h2 | h3
  · subst k
    have hq' : q = 3 := hq.1 rfl
    subst q
    simp [hd]
  · subst k
    have hq' : q = 7 := hq.2 rfl
    subst q
    simp [hd]

end HallZero60
