import Quintic66Part0
import Quintic66Part1
import Quintic66Part2
import Quintic66Part3
namespace Quintic66
theorem finite_check (n : Nat) (hn1 : 5 ≤ n) (hn2 : n ≤ 27) : check n 64 (root n) = true := by
  by_cases h5 : n = 5
  · subst n
    exact check_5
  by_cases h6 : n = 6
  · subst n
    exact check_6
  by_cases h7 : n = 7
  · subst n
    exact check_7
  by_cases h8 : n = 8
  · subst n
    exact check_8
  by_cases h9 : n = 9
  · subst n
    exact check_9
  by_cases h10 : n = 10
  · subst n
    exact check_10
  by_cases h11 : n = 11
  · subst n
    exact check_11
  by_cases h12 : n = 12
  · subst n
    exact check_12
  by_cases h13 : n = 13
  · subst n
    exact check_13
  by_cases h14 : n = 14
  · subst n
    exact check_14
  by_cases h15 : n = 15
  · subst n
    exact check_15
  by_cases h16 : n = 16
  · subst n
    exact check_16
  by_cases h17 : n = 17
  · subst n
    exact check_17
  by_cases h18 : n = 18
  · subst n
    exact check_18
  by_cases h19 : n = 19
  · subst n
    exact check_19
  by_cases h20 : n = 20
  · subst n
    exact check_20
  by_cases h21 : n = 21
  · subst n
    exact check_21
  by_cases h22 : n = 22
  · subst n
    exact check_22
  by_cases h23 : n = 23
  · subst n
    exact check_23
  by_cases h24 : n = 24
  · subst n
    exact check_24
  by_cases h25 : n = 25
  · subst n
    exact check_25
  by_cases h26 : n = 26
  · subst n
    exact check_26
  have h27 : n = 27 := by omega
  subst n
  exact check_27

theorem screen (n : Nat) (p : Coeff) (hn1 : 5 ≤ n) (hn2 : n ≤ 27)
    (hin : Inside (root n) p) (hallow : Allowed n p) :
    0 < F n p.a p.b p.c p.d ∨ Special n p :=
  check_sound n 64 (root n) p hin hallow (finite_check n hn1 hn2)

#print axioms impossible_sound
#print axioms corners_sound
#print axioms check_sound
#print axioms finite_check
#print axioms screen
end Quintic66
