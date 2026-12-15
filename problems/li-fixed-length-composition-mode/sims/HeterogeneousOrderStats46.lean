import Std

def first : Nat -> Nat
  | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 3 | 4 => 3 | 5 => 3 | _ => 0

def second : Nat -> Nat
  | 0 => 3 | 1 => 3 | 2 => 3 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 0

def ratioFirst : Nat -> Nat
  | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 4 | 4 => 2 | 5 => 1 | _ => 0

def ratioSecond : Nat -> Nat
  | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 4 | 4 => 4 | 5 => 4 | _ => 0

def valleyFirst : Nat -> Nat
  | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 4 | 5 => 4 | _ => 0

def valleySecond : Nat -> Nat
  | 0 => 6 | 1 => 5 | 2 => 4 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 0

def positive6 (f : Nat -> Nat) : Prop :=
  0 < f 0 ∧ 0 < f 1 ∧ 0 < f 2 ∧ 0 < f 3 ∧ 0 < f 4 ∧ 0 < f 5

def logConcave6 (f : Nat -> Nat) : Prop :=
  f 1 ^ 2 >= f 0 * f 2 ∧
  f 2 ^ 2 >= f 1 * f 3 ∧
  f 3 ^ 2 >= f 2 * f 4 ∧
  f 4 ^ 2 >= f 3 * f 5

def ratioLogConcave6 (f g : Nat -> Nat) : Prop :=
  f 1 ^ 2 * g 0 * g 2 >= f 0 * f 2 * g 1 ^ 2 ∧
  f 2 ^ 2 * g 1 * g 3 >= f 1 * f 3 * g 2 ^ 2 ∧
  f 3 ^ 2 * g 2 * g 4 >= f 2 * f 4 * g 3 ^ 2 ∧
  f 4 ^ 2 * g 3 * g 5 >= f 3 * f 5 * g 4 ^ 2

def ratioNonincreasing6 (f g : Nat -> Nat) : Prop :=
  f 0 * g 1 >= f 1 * g 0 ∧
  f 1 * g 2 >= f 2 * g 1 ∧
  f 2 * g 3 >= f 3 * g 2 ∧
  f 3 * g 4 >= f 4 * g 3 ∧
  f 4 * g 5 >= f 5 * g 4

def mass5 (f g : Nat -> Nat) (k : Nat) : Nat :=
  f k * g (5 - k) + f (5 - k) * g k

theorem sum_squares_le (A B X Y : Nat) (hA : X <= A * A) (hB : Y <= B * B) :
    X + Y <= (A + B) * (A + B) := by
  calc
    X + Y <= A * A + B * B := Nat.add_le_add hA hB
    _ <= (A + B) * (A + B) := by
      calc
        A * A + B * B <= A * A + (A * B + B * A) + B * B := by omega
        _ = (A + B) * (A + B) := by
          simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_left_comm]

theorem two_coordinate_total4_log_concavity
    (f0 f1 f2 f3 f4 g0 g1 g2 g3 g4 : Nat)
    (hf0 : f1 * f1 >= f0 * f2)
    (hf2 : f3 * f3 >= f2 * f4)
    (hg0 : g1 * g1 >= g0 * g2)
    (hg2 : g3 * g3 >= g2 * g4) :
    (f3 * g1 + f1 * g3) * (f3 * g1 + f1 * g3) >=
      f2 * g2 * (f4 * g0 + f0 * g4) := by
  let A := f3 * g1
  let B := f1 * g3
  let X := f2 * g2 * f4 * g0
  let Y := f2 * g2 * f0 * g4
  have hA : X <= A * A := by
    dsimp [X, A]
    calc
      f2 * g2 * f4 * g0 = (f2 * f4) * (g0 * g2) := by simp [Nat.mul_left_comm, Nat.mul_comm]
      _ <= (f3 * f3) * (g1 * g1) := Nat.mul_le_mul hf2 hg0
      _ = (f3 * g1) * (f3 * g1) := by simp [Nat.mul_left_comm, Nat.mul_comm]
  have hB : Y <= B * B := by
    dsimp [Y, B]
    calc
      f2 * g2 * f0 * g4 = (f0 * f2) * (g2 * g4) := by simp [Nat.mul_left_comm, Nat.mul_comm]
      _ <= (f1 * f1) * (g3 * g3) := Nat.mul_le_mul hf0 hg2
      _ = (f1 * g3) * (f1 * g3) := by simp [Nat.mul_left_comm, Nat.mul_comm]
  have hsum := sum_squares_le A B X Y hA hB
  dsimp [A, B, X, Y] at hsum
  calc
    f2 * g2 * (f4 * g0 + f0 * g4) = f2 * g2 * f4 * g0 + f2 * g2 * f0 * g4 := by simp [Nat.mul_add, Nat.mul_assoc]
    _ <= (f3 * g1 + f1 * g3) * (f3 * g1 + f1 * g3) := hsum

theorem sum_squares_lt (A B X Y : Nat) (hA : X <= A * A) (hB : Y <= B * B)
    (hAp : 0 < A) (hBp : 0 < B) : X + Y < (A + B) * (A + B) := by
  have hAB : 0 < A * B := Nat.mul_pos hAp hBp
  calc
    X + Y <= A * A + B * B := Nat.add_le_add hA hB
    _ < A * A + (A * B + B * A) + B * B := by omega
    _ = (A + B) * (A + B) := by
      simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_left_comm]

theorem two_coordinate_total4_strict
    (f0 f1 f2 f3 f4 g0 g1 g2 g3 g4 : Nat)
    (hf0 : f1 * f1 >= f0 * f2)
    (hf2 : f3 * f3 >= f2 * f4)
    (hg0 : g1 * g1 >= g0 * g2)
    (hg2 : g3 * g3 >= g2 * g4)
    (hf3 : 0 < f3) (hg1 : 0 < g1) (hf1 : 0 < f1) (hg3 : 0 < g3) :
    (f3 * g1 + f1 * g3) * (f3 * g1 + f1 * g3) >
      f2 * g2 * (f4 * g0 + f0 * g4) := by
  let A := f3 * g1
  let B := f1 * g3
  let X := f2 * g2 * f4 * g0
  let Y := f2 * g2 * f0 * g4
  have hA : X <= A * A := by
    dsimp [X, A]
    calc
      f2 * g2 * f4 * g0 = (f2 * f4) * (g0 * g2) := by simp [Nat.mul_left_comm, Nat.mul_comm]
      _ <= (f3 * f3) * (g1 * g1) := Nat.mul_le_mul hf2 hg0
      _ = (f3 * g1) * (f3 * g1) := by simp [Nat.mul_left_comm, Nat.mul_comm]
  have hB : Y <= B * B := by
    dsimp [Y, B]
    calc
      f2 * g2 * f0 * g4 = (f0 * f2) * (g2 * g4) := by simp [Nat.mul_left_comm, Nat.mul_comm]
      _ <= (f1 * f1) * (g3 * g3) := Nat.mul_le_mul hf0 hg2
      _ = (f1 * g3) * (f1 * g3) := by simp [Nat.mul_left_comm, Nat.mul_comm]
  have hAp : 0 < A := by dsimp [A]; exact Nat.mul_pos hf3 hg1
  have hBp : 0 < B := by dsimp [B]; exact Nat.mul_pos hf1 hg3
  have hsum := sum_squares_lt A B X Y hA hB hAp hBp
  dsimp [A, B, X, Y] at hsum
  calc
    f2 * g2 * (f4 * g0 + f0 * g4) = f2 * g2 * f4 * g0 + f2 * g2 * f0 * g4 := by simp [Nat.mul_add, Nat.mul_assoc]
    _ < (f3 * g1 + f1 * g3) * (f3 * g1 + f1 * g3) := hsum

theorem exponential_tilt_identity (A B u : Nat) (hu : 0 < u) :
    (A + u * B) * (u * A + B) = u * (A + B) * (A + B) + A * B * (u - 1) * (u - 1) := by
  have hle : 1 <= u := by omega
  have h : u - 1 + 1 = u := Nat.sub_add_cancel hle
  rw [← h]
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  omega

theorem exponential_tilt_failure (A B q : Nat) (hA : 0 < A) (hB : 0 < B) (hq : 1 < q) :
    (A + q * q * B) * (q * q * A + B) >
      (q * (A + B)) * (q * (A + B)) := by
  have hqpos : 0 < q := by omega
  have hq2 : 0 < q * q := Nat.mul_pos hqpos hqpos
  have hid := exponential_tilt_identity A B (q * q) hq2
  have hqle : 2 <= q := by omega
  have hq2two : 2 <= q * q := Nat.le_trans hqle (Nat.le_mul_self q)
  have hq2sub : 0 < q * q - 1 := by omega
  have hAB : 0 < A * B := Nat.mul_pos hA hB
  have hABq : 0 < A * B * (q * q - 1) := Nat.mul_pos hAB hq2sub
  have hextra : 0 < A * B * (q * q - 1) * (q * q - 1) := Nat.mul_pos hABq hq2sub
  rw [hid]
  have hmul : q * q * (A + B) * (A + B) = (q * (A + B)) * (q * (A + B)) := by
    simp [Nat.mul_left_comm, Nat.mul_comm]
  rw [hmul]
  exact Nat.lt_add_of_pos_right hextra

theorem first_positive : positive6 first := by unfold positive6; decide
theorem second_positive : positive6 second := by unfold positive6; decide
theorem first_log_concave : logConcave6 first := by unfold logConcave6; decide
theorem second_log_concave : logConcave6 second := by unfold logConcave6; decide

theorem first_counterexample_masses :
    mass5 first second 3 = 18 ∧ mass5 first second 4 = 13 ∧ mass5 first second 5 = 10 := by decide

theorem first_counterexample_fails :
    (mass5 first second 4)^2 < mass5 first second 3 * mass5 first second 5 := by decide

theorem valley_first_positive : positive6 valleyFirst := by unfold positive6; decide
theorem valley_second_positive : positive6 valleySecond := by unfold positive6; decide
theorem valley_first_log_concave : logConcave6 valleyFirst := by unfold logConcave6; decide
theorem valley_second_log_concave : logConcave6 valleySecond := by unfold logConcave6; decide
theorem valley_masses :
    mass5 valleyFirst valleySecond 3 = 25 ∧
    mass5 valleyFirst valleySecond 4 = 24 ∧
    mass5 valleyFirst valleySecond 5 = 25 := by decide
theorem valley_strictly_non_unimodal :
    mass5 valleyFirst valleySecond 4 < mass5 valleyFirst valleySecond 3 ∧
    mass5 valleyFirst valleySecond 4 < mass5 valleyFirst valleySecond 5 := by decide

theorem ratio_first_positive : positive6 ratioFirst := by unfold positive6; decide
theorem ratio_second_positive : positive6 ratioSecond := by unfold positive6; decide
theorem ratio_first_log_concave : logConcave6 ratioFirst := by unfold logConcave6; decide
theorem ratio_second_log_concave : logConcave6 ratioSecond := by unfold logConcave6; decide
theorem ratio_aligned_ratio_log_concave :
    ratioLogConcave6 ratioFirst ratioSecond := by unfold ratioLogConcave6; decide
theorem ratio_aligned_ratio_nonincreasing :
    ratioNonincreasing6 ratioFirst ratioSecond := by unfold ratioNonincreasing6; decide

theorem ratio_aligned_masses :
    mass5 ratioFirst ratioSecond 3 = 32 ∧
    mass5 ratioFirst ratioSecond 4 = 12 ∧
    mass5 ratioFirst ratioSecond 5 = 5 := by decide

theorem ratio_aligned_counterexample_fails :
    (mass5 ratioFirst ratioSecond 4)^2 <
      mass5 ratioFirst ratioSecond 3 * mass5 ratioFirst ratioSecond 5 := by decide
