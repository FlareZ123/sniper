import Mathlib

def F (n : Nat) : Nat := 1 + ((n + 1) * (n + 1)) / 4

theorem F_mono {m n : Nat} (h : m ≤ n) : F m ≤ F n := by
  unfold F
  have h1 : m + 1 ≤ n + 1 := Nat.add_le_add_right h 1
  have h2 : (m + 1) * (m + 1) ≤ (n + 1) * (n + 1) := Nat.mul_le_mul h1 h1
  exact Nat.add_le_add_right (Nat.div_le_div_right h2) 1

theorem F_259 : F 259 = 16901 := by norm_num [F]
theorem F_13 : F 13 = 50 := by norm_num [F]
theorem F_5 : F 5 = 10 := by norm_num [F]

theorem D5_A49_bound {m a : Nat} (hm : m ≤ 259)
    (ha : 343 * F a < F m) : a ≤ 12 := by
  by_contra h
  have ha' : 13 ≤ a := by omega
  have hmono : F 13 ≤ F a := F_mono ha'
  have hscaled : 17150 ≤ 343 * F a := by
    calc
      17150 = 343 * F 13 := by norm_num [F]
      _ ≤ 343 * F a := Nat.mul_le_mul_left 343 hmono
  have hupper : F m ≤ 16901 := by
    calc
      F m ≤ F 259 := F_mono hm
      _ = 16901 := F_259
  omega

theorem D5_A7_bound {m a : Nat} (hm : m ≤ 259)
    (ha : 2401 * F a < F m) : a ≤ 4 := by
  by_contra h
  have ha' : 5 ≤ a := by omega
  have hmono : F 5 ≤ F a := F_mono ha'
  have hscaled : 24010 ≤ 2401 * F a := by
    calc
      24010 = 2401 * F 5 := by norm_num [F]
      _ ≤ 2401 * F a := Nat.mul_le_mul_left 2401 hmono
  have hupper : F m ≤ 16901 := by
    calc
      F m ≤ F 259 := F_mono hm
      _ = 16901 := F_259
  omega

theorem D5_loss49 {s a : Nat} (hs : 90 ≤ s) (ha : a ≤ 12) :
    5 * (s - a - 5) > 4 * s := by
  omega

theorem D5_loss7 {s a : Nat} (hs : 90 ≤ s) (ha : a ≤ 4) :
    5 * (s - a - 5) > 4 * s := by
  omega

theorem D6_polynomial (t : Int) (ht : 18 ≤ t) :
    0 < 7 * t ^ 2 - 100 * t - 320 := by
  have hs : 0 ≤ (t - 18) ^ 2 := sq_nonneg (t - 18)
  nlinarith

theorem D6_loss (t : Int) (ht : 18 ≤ t) :
    50 * (2 * t + 6) < 7 * t ^ 2 - 20 := by
  have hp := D6_polynomial t ht
  nlinarith

#print axioms D5_A49_bound
#print axioms D5_A7_bound
#print axioms D5_loss49
#print axioms D6_polynomial
#print axioms D6_loss
