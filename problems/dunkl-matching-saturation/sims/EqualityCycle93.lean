import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 8192

namespace EqualityCycle93
open Lean.Grind

def br {R : Type} [CommRing R] (x : Nat → R) (i j : Nat) : R := x i - x j

/-- H mask 12919025; one live canonical target is an integral sum of good terms. -/
theorem orbit8_1 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 3 * br x 4 5 * br x 6 7 =
      - (br x 0 2 * br x 1 5 * br x 3 6 * br x 4 7)
      + (br x 0 2 * br x 1 4 * br x 3 6 * br x 5 7)
      + (br x 0 4 * br x 1 6 * br x 2 5 * br x 3 7)
      - (br x 0 3 * br x 1 6 * br x 2 4 * br x 5 7)
      - (br x 0 4 * br x 1 6 * br x 2 7 * br x 3 5)
      + (br x 0 2 * br x 1 6 * br x 3 5 * br x 4 7) := by
  unfold br
  grind

#print axioms orbit8_1

/-- H mask 12921009; one live canonical target is an integral sum of good terms. -/
theorem orbit8_2 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 1 * br x 2 4 * br x 3 5 * br x 6 7 =
      - (br x 0 3 * br x 1 7 * br x 2 4 * br x 5 6)
      + (br x 0 7 * br x 1 3 * br x 2 4 * br x 5 6)
      - (br x 0 7 * br x 1 5 * br x 2 4 * br x 3 6)
      - (br x 0 2 * br x 1 5 * br x 3 6 * br x 4 7)
      + (br x 0 2 * br x 1 4 * br x 3 6 * br x 5 7)
      + (br x 0 4 * br x 1 7 * br x 2 5 * br x 3 6) := by
  unfold br
  grind

#print axioms orbit8_2

/-- H mask 12921041; one live canonical target is an integral sum of good terms. -/
theorem orbit8_3 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 5 * br x 1 3 * br x 2 4 * br x 6 7 =
       (br x 0 6 * br x 1 3 * br x 2 4 * br x 5 7)
      - (br x 0 4 * br x 1 3 * br x 2 7 * br x 5 6)
      + (br x 0 2 * br x 1 3 * br x 4 7 * br x 5 6) := by
  unfold br
  grind

#print axioms orbit8_3

/-- H mask 12923057; one live canonical target is an integral sum of good terms. -/
theorem orbit8_4 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 3 * br x 4 5 * br x 6 7 =
      - (br x 0 2 * br x 1 5 * br x 3 6 * br x 4 7)
      + (br x 0 2 * br x 1 4 * br x 3 6 * br x 5 7)
      + (br x 0 4 * br x 1 6 * br x 2 5 * br x 3 7)
      - (br x 0 3 * br x 1 6 * br x 2 4 * br x 5 7)
      - (br x 0 7 * br x 1 6 * br x 2 4 * br x 3 5) := by
  unfold br
  grind

#print axioms orbit8_4

/-- H mask 12923089; one live canonical target is an integral sum of good terms. -/
theorem orbit8_5 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 5 * br x 1 3 * br x 2 4 * br x 6 7 =
       (br x 0 6 * br x 1 3 * br x 2 4 * br x 5 7)
      - (br x 0 4 * br x 1 3 * br x 2 7 * br x 5 6)
      + (br x 0 2 * br x 1 3 * br x 4 7 * br x 5 6) := by
  unfold br
  grind

#print axioms orbit8_5

/-- H mask 12986577; one live canonical target is an integral sum of good terms. -/
theorem orbit8_6 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 5 * br x 3 4 * br x 6 7 =
      - (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 7)
      + (br x 0 2 * br x 1 5 * br x 3 6 * br x 4 7)
      + (br x 0 6 * br x 1 5 * br x 2 4 * br x 3 7) := by
  unfold br
  grind

#print axioms orbit8_6

/-- H mask 12988625; one live canonical target is an integral sum of good terms. -/
theorem orbit8_7 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 5 * br x 3 4 * br x 6 7 =
      - (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 7)
      + (br x 0 2 * br x 1 5 * br x 3 6 * br x 4 7)
      + (br x 0 6 * br x 1 5 * br x 2 4 * br x 3 7) := by
  unfold br
  grind

#print axioms orbit8_7

/-- H mask 13904081; one live canonical target is an integral sum of good terms. -/
theorem orbit8_8 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 5 * br x 1 3 * br x 2 4 * br x 6 7 =
       (br x 0 6 * br x 1 3 * br x 2 4 * br x 5 7)
      - (br x 0 4 * br x 1 3 * br x 2 7 * br x 5 6)
      + (br x 0 2 * br x 1 3 * br x 4 7 * br x 5 6) := by
  unfold br
  grind

#print axioms orbit8_8

/-- H mask 13906129; one live canonical target is an integral sum of good terms. -/
theorem orbit8_9 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 5 * br x 2 3 * br x 6 7 =
       (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 7)
      - (br x 0 4 * br x 1 3 * br x 2 7 * br x 5 6)
      - (br x 0 4 * br x 1 6 * br x 2 7 * br x 3 5) := by
  unfold br
  grind

#print axioms orbit8_9

/-- H mask 14952657; one live canonical target is an integral sum of good terms. -/
theorem orbit8_10 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 5 * br x 2 3 * br x 6 7 =
      - (br x 0 4 * br x 1 5 * br x 2 7 * br x 3 6)
      + (br x 0 4 * br x 1 3 * br x 2 6 * br x 5 7)
      + (br x 0 4 * br x 1 7 * br x 2 6 * br x 3 5) := by
  unfold br
  grind

#print axioms orbit8_10

/-- H mask 3312653059025; one live canonical target is an integral sum of good terms. -/
theorem orbit10_1 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 5 * br x 2 3 * br x 6 7 * br x 8 9 =
      - (br x 0 4 * br x 1 5 * br x 2 7 * br x 3 6 * br x 8 9)
      + (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 8 * br x 7 9)
      - (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 9 * br x 7 8) := by
  unfold br
  grind

#print axioms orbit10_1

/-- H mask 3312657253201; one live canonical target is an integral sum of good terms. -/
theorem orbit10_2 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 5 * br x 2 3 * br x 6 7 * br x 8 9 =
      - (br x 0 4 * br x 1 5 * br x 2 7 * br x 3 6 * br x 8 9)
      + (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 8 * br x 7 9)
      - (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 9 * br x 7 8) := by
  unfold br
  grind

#print axioms orbit10_2

/-- H mask 3313181606609; one live canonical target is an integral sum of good terms. -/
theorem orbit10_3 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 5 * br x 2 3 * br x 6 7 * br x 8 9 =
       (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 8 * br x 7 9)
      - (br x 0 4 * br x 1 5 * br x 2 8 * br x 3 6 * br x 7 9)
      - (br x 0 3 * br x 1 5 * br x 2 6 * br x 4 9 * br x 7 8)
      + (br x 0 2 * br x 1 5 * br x 3 6 * br x 4 9 * br x 7 8)
      + (br x 0 9 * br x 1 5 * br x 2 4 * br x 3 6 * br x 7 8)
      + (br x 0 2 * br x 1 3 * br x 4 9 * br x 5 6 * br x 7 8)
      + (br x 0 6 * br x 1 3 * br x 2 5 * br x 4 9 * br x 7 8)
      - (br x 0 4 * br x 1 3 * br x 2 6 * br x 5 9 * br x 7 8)
      - (br x 0 9 * br x 1 4 * br x 2 6 * br x 3 5 * br x 7 8) := by
  unfold br
  grind

#print axioms orbit10_3

/-- H mask 3377339728593; one live canonical target is an integral sum of good terms. -/
theorem orbit10_4 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 3 * br x 4 5 * br x 6 7 * br x 8 9 =
      - (br x 0 2 * br x 1 3 * br x 4 7 * br x 5 6 * br x 8 9)
      + (br x 0 2 * br x 1 3 * br x 4 6 * br x 5 8 * br x 7 9)
      - (br x 0 2 * br x 1 3 * br x 4 6 * br x 5 9 * br x 7 8) := by
  unfold br
  grind

#print axioms orbit10_4

/-- H mask 3377608196817; one live canonical target is an integral sum of good terms. -/
theorem orbit10_5 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 3 * br x 4 5 * br x 6 7 * br x 8 9 =
      - (br x 0 2 * br x 1 3 * br x 4 7 * br x 5 6 * br x 8 9)
      + (br x 0 2 * br x 1 3 * br x 4 6 * br x 5 8 * br x 7 9)
      - (br x 0 2 * br x 1 3 * br x 4 6 * br x 5 9 * br x 7 8) := by
  unfold br
  grind

#print axioms orbit10_5

/-- H mask 7708552086449; one live canonical target is an integral sum of good terms. -/
theorem orbit10_6 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 5 * br x 3 4 * br x 6 7 * br x 8 9 =
      - (br x 0 4 * br x 1 5 * br x 2 8 * br x 3 9 * br x 6 7)
      + (br x 0 4 * br x 1 6 * br x 2 7 * br x 3 8 * br x 5 9)
      - (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 8 * br x 7 9)
      - (br x 0 4 * br x 1 9 * br x 2 6 * br x 3 8 * br x 5 7)
      + (br x 0 4 * br x 1 9 * br x 2 5 * br x 3 8 * br x 6 7)
      + (br x 0 3 * br x 1 5 * br x 2 4 * br x 6 7 * br x 8 9) := by
  unfold br
  grind

#print axioms orbit10_6

/-- H mask 7708556280625; one live canonical target is an integral sum of good terms. -/
theorem orbit10_7 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 5 * br x 2 3 * br x 6 7 * br x 8 9 =
       (br x 0 2 * br x 1 4 * br x 3 9 * br x 5 8 * br x 6 7)
      - (br x 0 2 * br x 1 3 * br x 4 9 * br x 5 8 * br x 6 7)
      - (br x 0 3 * br x 1 9 * br x 2 4 * br x 5 8 * br x 6 7)
      - (br x 0 4 * br x 1 8 * br x 2 7 * br x 3 6 * br x 5 9)
      + (br x 0 4 * br x 1 8 * br x 2 6 * br x 3 5 * br x 7 9)
      + (br x 0 4 * br x 1 8 * br x 2 6 * br x 3 9 * br x 5 7) := by
  unfold br
  grind

#print axioms orbit10_7

/-- H mask 7740764349329; one live canonical target is an integral sum of good terms. -/
theorem orbit10_8 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 4 * br x 1 2 * br x 3 5 * br x 6 7 * br x 8 9 =
      - (br x 0 4 * br x 1 9 * br x 2 8 * br x 3 5 * br x 6 7)
      + (br x 0 2 * br x 1 8 * br x 3 6 * br x 4 7 * br x 5 9)
      - (br x 0 2 * br x 1 8 * br x 3 5 * br x 4 6 * br x 7 9)
      - (br x 0 2 * br x 1 8 * br x 3 9 * br x 4 6 * br x 5 7)
      - (br x 0 3 * br x 1 8 * br x 2 4 * br x 5 9 * br x 6 7)
      + (br x 0 4 * br x 1 8 * br x 2 5 * br x 3 9 * br x 6 7) := by
  unfold br
  grind

#print axioms orbit10_8

/-- H mask 7740768543505; one live canonical target is an integral sum of good terms. -/
theorem orbit10_9 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 5 * br x 1 3 * br x 2 4 * br x 6 7 * br x 8 9 =
      - (br x 0 2 * br x 1 3 * br x 4 6 * br x 5 7 * br x 8 9)
      - (br x 0 7 * br x 1 3 * br x 2 5 * br x 4 6 * br x 8 9)
      + (br x 0 8 * br x 1 3 * br x 2 6 * br x 4 7 * br x 5 9)
      - (br x 0 7 * br x 1 3 * br x 2 6 * br x 4 9 * br x 5 8)
      + (br x 0 4 * br x 1 3 * br x 2 6 * br x 5 8 * br x 7 9) := by
  unfold br
  grind

#print axioms orbit10_9

/-- H mask 7740831450001; one live canonical target is an integral sum of good terms. -/
theorem orbit10_10 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 2 * br x 1 5 * br x 3 4 * br x 6 7 * br x 8 9 =
      - (br x 0 4 * br x 1 5 * br x 2 8 * br x 3 9 * br x 6 7)
      + (br x 0 4 * br x 1 6 * br x 2 7 * br x 3 8 * br x 5 9)
      - (br x 0 4 * br x 1 5 * br x 2 6 * br x 3 8 * br x 7 9)
      - (br x 0 4 * br x 1 9 * br x 2 6 * br x 3 8 * br x 5 7)
      + (br x 0 4 * br x 1 9 * br x 2 5 * br x 3 8 * br x 6 7)
      + (br x 0 3 * br x 1 5 * br x 2 4 * br x 6 7 * br x 8 9) := by
  unfold br
  grind

#print axioms orbit10_10

/-- H mask 7741227860689; one live canonical target is an integral sum of good terms. -/
theorem orbit10_11 {R : Type} [CommRing R] (x : Nat → R) :
    br x 0 5 * br x 1 3 * br x 2 4 * br x 6 7 * br x 8 9 =
       (br x 0 3 * br x 1 8 * br x 2 4 * br x 5 9 * br x 6 7)
      + (br x 0 9 * br x 1 8 * br x 2 4 * br x 3 5 * br x 6 7)
      - (br x 0 6 * br x 1 7 * br x 2 5 * br x 3 8 * br x 4 9)
      + (br x 0 4 * br x 1 6 * br x 2 5 * br x 3 8 * br x 7 9)
      + (br x 0 9 * br x 1 6 * br x 2 5 * br x 3 8 * br x 4 7)
      - (br x 0 9 * br x 1 4 * br x 2 5 * br x 3 8 * br x 6 7)
      + (br x 0 2 * br x 1 5 * br x 3 8 * br x 4 9 * br x 6 7)
      - (br x 0 2 * br x 1 4 * br x 3 8 * br x 5 9 * br x 6 7) := by
  unfold br
  grind

#print axioms orbit10_11

end EqualityCycle93
