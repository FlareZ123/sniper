import Std

namespace MeteredHazardGrowth62

theorem cross_of_4_5
    (a b s9 s10 : Nat)
    (ha : 0 < a) (hb : 0 < b)
    (h9 : 5 * s9 < 4 * a)
    (h10 : 4 * b < 5 * s10) :
    s9 * b < s10 * a := by
  have h1 : (5 * s9) * b < (4 * a) * b := Nat.mul_lt_mul_right hb h9
  have h2 : (4 * b) * a < (5 * s10) * a := Nat.mul_lt_mul_right ha h10
  have h1' : 5 * (s9 * b) < 4 * (a * b) := by
    simpa [Nat.mul_assoc] using h1
  have h2' : 4 * (a * b) < 5 * (s10 * a) := by
    calc
      4 * (a * b) = (4 * b) * a := by simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      _ < (5 * s10) * a := h2
      _ = 5 * (s10 * a) := by simp [Nat.mul_assoc]
  have hmul : 5 * (s9 * b) < 5 * (s10 * a) := Nat.lt_trans h1' h2'
  exact (Nat.mul_lt_mul_left (by decide : 0 < 5)).mp hmul

theorem next_count_order_strict
    (a b s9 s10 : Nat)
    (hbase : b ≤ a)
    (hcross : s9 * b < s10 * a)
    (hpositive : s10 < 21 * b) :
    21 * b - s10 < 21 * a - s9 := by
  have hab : a = b + (a - b) := by omega
  have hbpos : 0 < b := by omega
  have hmul : s10 * (a - b) ≤ (21 * b) * (a - b) :=
    Nat.mul_le_mul_right (a - b) (Nat.le_of_lt hpositive)
  have hcross' : s9 * b < (s10 + 21 * (a - b)) * b := by
    calc
      s9 * b < s10 * a := hcross
      _ = s10 * (b + (a - b)) := by rw [hab]
      _ = s10 * b + s10 * (a - b) := by simp [Nat.mul_add]
      _ ≤ s10 * b + (21 * b) * (a - b) := Nat.add_le_add_left hmul _
      _ = (s10 + 21 * (a - b)) * b := by
        simp [Nat.add_mul, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  have hquot : s9 < s10 + 21 * (a - b) :=
    (Nat.mul_lt_mul_right hbpos).mp hcross'
  rw [hab]
  omega

#print axioms cross_of_4_5
#print axioms next_count_order_strict

end MeteredHazardGrowth62
