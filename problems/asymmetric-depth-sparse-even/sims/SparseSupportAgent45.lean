import Lean

namespace SparseSupportAgent45

-- Arithmetic core of the near-derangement support bound. The graph-theoretic
-- argument supplies hsmall and hcs; this file does not formalize that argument.
theorem near_derangement
    (a mu t q n : Int)
    (hmu : 1 <= mu) (ha : 16 * mu <= a)
    (hsmall : 2 * a - 4 * mu + 1 <= t)
    (hcs : a * a * t <= (t + 2 * a - 1) * (mu * t + a - 2 * mu))
    (hq : mu * q = a * a) (hn : n = q + 2 * a + mu + 1) :
    mu * (n - t - 4 * a - mu) <= 2 * a := by
  have ha0 : 0 < a := by omega
  have ht0 : 0 < t := by omega
  have hmut : t <= mu * t := by
    have h := Int.mul_le_mul_of_nonneg_right hmu (by omega : 0 <= t)
    simpa using h
  have h7 : 7 * a <= 4 * (mu * t) := by omega
  let b := t + 2 * a - 1
  have hb : 0 <= b := by dsimp [b]; omega
  have hc : a * a * t <= b * (mu * t + a) := by
    exact Int.le_trans hcs (Int.mul_le_mul_of_nonneg_left (by omega) hb)
  have hd : 7 * (mu * t + a) <= 11 * (mu * t) := by omega
  have he := Int.mul_le_mul_of_nonneg_left hd hb
  have hf := Int.mul_le_mul_of_nonneg_left hc (by omega : 0 <= (7 : Int))
  have hg : (7 * (a * a)) * t <= (11 * mu * b) * t := by
    calc
      (7 * (a * a)) * t = 7 * (a * a * t) := by simp [Int.mul_assoc]
      _ <= 7 * (b * (mu * t + a)) := hf
      _ = b * (7 * (mu * t + a)) := by simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
      _ <= b * (11 * (mu * t)) := he
      _ = (11 * mu * b) * t := by simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have hh : 7 * (a * a) <= 11 * mu * b := Int.le_of_mul_le_mul_right hg ht0
  have hma : 16 * (mu * a) <= a * a := by
    have h := Int.mul_le_mul_of_nonneg_right ha (by omega : 0 <= a)
    simpa [Int.mul_assoc] using h
  have hhexp : 11 * mu * b = 11 * (mu * t) + 22 * (mu * a) - 11 * mu := by
    calc
      11 * mu * b = (11 * mu) * t + (11 * mu) * (2 * a) - 11 * mu := by
        dsimp [b]
        simp [Int.mul_sub, Int.mul_add]
      _ = 11 * (mu * t) + 22 * (mu * a) - 11 * mu := by
        have h : (11 : Int) * 2 = 22 := by decide
        calc
          _ = 11 * (mu * t) + (11 * 2) * (mu * a) - 11 * mu := by
            simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
          _ = _ := by rw [h]
  have hhalf : a * a <= 2 * (mu * t) := by omega
  have hqhalf : q <= 2 * t := by
    have hp : mu * q <= mu * (2 * t) := by
      rw [hq]
      simpa [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using hhalf
    exact Int.le_of_mul_le_mul_left hp (by omega : 0 < mu)
  have hfinal : mu * (q - b) <= 2 * a := by
    by_cases h : q <= b
    · have hneg : mu * (q - b) <= 0 := by
        have hh := Int.mul_le_mul_of_nonneg_left (show q - b <= 0 by omega) (show 0 <= mu by omega)
        simpa using hh
      omega
    · have hbq : b <= q := by omega
      have hcsb : (mu * q) * t <= b * (mu * t + a - 2 * mu) := by simpa [hq, b] using hcs
      have hineq : (mu * (q - b)) * t <= b * (a - 2 * mu) := by
        have hR : b * (mu * t + a - 2 * mu) = b * (mu * t) + b * a - b * (2 * mu) := by
          simp [Int.mul_sub, Int.mul_add]
        have hL : (mu * (q - b)) * t = (mu * q) * t - (mu * b) * t := by
          simp [Int.mul_sub, Int.sub_mul]
        have hM : b * (mu * t) = (mu * b) * t := by
          simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
        have hB : b * (a - 2 * mu) = b * a - b * (2 * mu) := by simp [Int.mul_sub]
        rw [hR, hM] at hcsb
        rw [hL, hB]
        omega
      have hbmul : b * (a - 2 * mu) <= b * a := Int.mul_le_mul_of_nonneg_left (by omega) hb
      have hqmul : b * a <= q * a := Int.mul_le_mul_of_nonneg_right hbq (by omega)
      have htMul : q * a <= (2 * t) * a := Int.mul_le_mul_of_nonneg_right hqhalf (by omega)
      have hcancel : (mu * (q - b)) * t <= (2 * a) * t := by
        calc
          _ <= b * (a - 2 * mu) := hineq
          _ <= b * a := hbmul
          _ <= q * a := hqmul
          _ <= (2 * t) * a := htMul
          _ = (2 * a) * t := by simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
      exact Int.le_of_mul_le_mul_right hcancel ht0
  have heq : n - t - 4 * a - mu = q - b := by dsimp [b]; omega
  simpa [heq] using hfinal

end SparseSupportAgent45
#print axioms SparseSupportAgent45.near_derangement
