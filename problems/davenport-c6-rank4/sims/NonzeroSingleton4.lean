import Std

namespace DavenportNonzeroSingleton4

/-- The selected four-dimensional binary character, encoded as a number below 16. -/
def hit (w g : Nat) : Bool :=
  ((List.range 4).filter (fun i => Nat.testBit w i && Nat.testBit g i)).length % 2 == 1

/-- Three profiles for E=(4,5,8,12), always with type 5 the five-position
    exceptional fiber. The index chooses the singleton and the two common fibers. -/
def common (profile g : Nat) : Bool :=
  if profile == 0 then g == 4 || g == 8
  else if profile == 1 then g == 4 || g == 12
  else g == 8 || g == 12

def singleton (profile : Nat) : Nat :=
  if profile == 0 then 12 else if profile == 1 then 8 else 4

def plus (profile g : Nat) : Bool :=
  if profile == 0 then g == 5 || g == 9 || g == 12 || g == 14 || g == 15
  else if profile == 1 then g == 5 || g == 8 || g == 10 || g == 11 || g == 13
  else g == 4 || g == 6 || g == 7 || g == 9 || g == 13

def delta (profile g : Nat) : Int :=
  if common profile g then -1 else if plus profile g then 1 else 0

def profileWeight (profile g : Nat) : Int := 1 - 2 * delta profile g

def gap (profile w : Nat) : Int :=
  (List.range 12).foldl
    (fun acc j => if hit w (j + 4) then acc + profileWeight profile (j + 4) else acc)
    0

theorem profile_sums :
    ∀ profile : Fin 3,
      (List.range 12).foldl (fun acc j => acc + delta profile.val (j + 4)) 0 = 3 := by
  decide

theorem all_gaps_nonnegative :
    ∀ profile : Fin 3, ∀ w : Fin 16, 0 ≤ gap profile.val w.val := by
  decide

theorem exact_zero_gap_words :
    ∀ profile : Fin 3, ∀ w : Fin 16, gap profile.val w.val = 0 →
      w.val = 0 ∨ w.val = 1 ∨ w.val = 3 := by
  decide

theorem zero_gap_avoids_common_and_singleton :
    ∀ profile : Fin 3, ∀ w : Fin 16, gap profile.val w.val = 0 →
      (∀ g : Fin 16, common profile.val g.val = true → hit w.val g.val = false) ∧
      hit w.val (singleton profile.val) = false := by
  decide

theorem zero_gap_nonempty_hits_five_fiber :
    ∀ profile : Fin 3, ∀ w : Fin 16, gap profile.val w.val = 0 → w.val ≠ 0 →
      hit w.val 5 = true := by
  decide

end DavenportNonzeroSingleton4
