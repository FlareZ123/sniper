import Lean
open Lean

def geomSum (q n : Nat) : Nat :=
  match n with
  | 0 => 0
  | n + 1 => geomSum q n + q ^ n

theorem pow_mod4_one (q n : Nat) (hq : q % 4 = 1) : q ^ n % 4 = 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
      simp [Nat.pow_succ, Nat.mul_mod, ih, hq]

theorem pow_mod4_three (q n : Nat) (hq : q % 4 = 3) :
    q ^ n % 4 = if n % 2 = 0 then 1 else 3 := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.pow_succ, Nat.mul_mod]
      by_cases he : n % 2 = 0
      · simp [he] at ih
        have hs : (n + 1) % 2 = 1 := by omega
        simp [hs, ih, hq]
      · have ho : n % 2 = 1 := by omega
        simp [ho] at ih
        have hs : (n + 1) % 2 = 0 := by omega
        simp [hs, ih, hq]

theorem geom_mod4_one (q n : Nat) (hq : q % 4 = 1) :
    geomSum q n % 4 = n % 4 := by
  induction n with
  | zero => simp [geomSum]
  | succ n ih =>
      simp [geomSum, Nat.add_mod, ih, pow_mod4_one q n hq]

theorem geom_mod4_three (q n : Nat) (hq : q % 4 = 3) :
    geomSum q n % 4 = if n % 2 = 0 then 0 else 1 := by
  induction n with
  | zero => simp [geomSum]
  | succ n ih =>
      rw [geomSum, Nat.add_mod, pow_mod4_three q n hq]
      by_cases he : n % 2 = 0
      · have hs : (n + 1) % 2 = 1 := by omega
        simp [he, hs] at ih ⊢
        omega
      · have ho : n % 2 = 1 := by omega
        have hs : (n + 1) % 2 = 0 := by omega
        simp [ho, hs] at ih ⊢
        omega

theorem half_sub_mod4_one (q : Nat) (hq : q % 8 = 1) :
    (q - 1) / 2 % 4 = 0 := by omega

theorem half_add_mod4_one (q : Nat) (hq : q % 8 = 1) :
    (q + 1) / 2 % 4 = 1 := by omega

theorem half_sub_mod4_seven (q : Nat) (hq : q % 8 = 7) :
    (q - 1) / 2 % 4 = 3 := by omega

theorem half_add_mod4_seven (q : Nat) (hq : q % 8 = 7) :
    (q + 1) / 2 % 4 = 0 := by omega

def localL (q : Nat) (chiPlus : Bool) (a : Nat) : Nat :=
  (if chiPlus then (q - 1) / 2 else (q + 1) / 2) * geomSum q a

theorem localL_split_mod4_q1 (q a : Nat) (hq : q % 8 = 1) :
    localL q true a % 4 = 0 := by
  unfold localL
  rw [Nat.mul_mod, half_sub_mod4_one q hq]
  simp

theorem localL_split_mod4_q7 (q a : Nat) (hq : q % 8 = 7) :
    localL q false a % 4 = 0 := by
  unfold localL
  rw [Nat.mul_mod, half_add_mod4_seven q hq]
  simp

theorem localL_inert_mod4_q1 (q a : Nat) (hq : q % 8 = 1) :
    localL q false a % 4 = a % 4 := by
  have hq4 : q % 4 = 1 := by omega
  unfold localL
  rw [Nat.mul_mod, half_add_mod4_one q hq, geom_mod4_one q a hq4]
  omega

theorem localL_inert_mod4_q7 (q a : Nat) (hq : q % 8 = 7) :
    localL q true a % 4 = 3 * (a % 2) % 4 := by
  have hq4 : q % 4 = 3 := by omega
  unfold localL
  rw [Nat.mul_mod, half_sub_mod4_seven q hq, geom_mod4_three q a hq4]
  omega
