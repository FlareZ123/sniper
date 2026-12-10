import Lean
import Std

namespace SnakeCone37

set_option maxHeartbeats 0
set_option maxRecDepth 8192

/-- Eq. (2): u <= 1 on the support of the lower coefficient. -/
theorem first_le_one (x y z : Nat) :
    (y + 1) * (x + y + 3) * (y + z + 3) * (2 * x + 2 * y + 2 * z + 5) ≤
    (2 * y + 3) * (2 * x + 2 * y + 5) * (y + z + 1) * (x + y + z + 3) := by
  apply Nat.le.intro (k := ((((2) * y + ((2) * z + (2))) * y + ((4) * z)) * x + ((((4) * y + ((6) * z + (15))) * y + (((2) * z + (21)) * z + (11))) * y + (((4) * z + (22)) * z))) * x + (((((2) * y + ((4) * z + (13))) * y + (((2) * z + (21)) * z + (26))) * y + (((8) * z + (38)) * z + (15))) * y + (((9) * z + (27)) * z)))
  grind

#print axioms first_le_one

/-- Eq. (3): u <= (s+1)(s+z+2)/((s+2)(s+z+1)). -/
theorem first_strong (x y z : Nat) :
    (y + 1) * (x + y + 3) * (y + z + 3) * (x + y + 2 * z + 2) * (2 * x + 2 * y + 2 * z + 5) ≤
    (2 * y + 3) * (2 * x + 2 * y + 5) * (y + z + 1) * (x + y + z + 2) * (x + y + 2 * z + 3) := by
  apply Nat.le.intro (k := (((((2) * y + ((2) * z + (2))) * y + ((4) * z)) * x + ((((6) * y + ((12) * z + (21))) * y + (((6) * z + (33)) * z + (15))) * y + (((12) * z + (30)) * z))) * x + (((((6) * y + ((18) * z + (36))) * y + (((16) * z + (80)) * z + (67))) * y + ((((4) * z + (54)) * z + (114)) * z + (37))) * y + ((((8) * z + (55)) * z + (65)) * z))) * x + ((((((2) * y + ((8) * z + (17))) * y + (((10) * z + (51)) * z + (52))) * y + ((((4) * z + (50)) * z + (112)) * z + (67))) * y + ((((16) * z + (85)) * z + (102)) * z + (30))) * y + ((((18) * z + (57)) * z + (39)) * z)))
  grind

#print axioms first_strong

/-- Eq. (6), after cancelling positive common factors. -/
theorem T_ratio (x y z : Nat) :
    (y + 1) * (x + y + 3) * (y + z + 3) * (2 * y + 2 * z + 5) * (x + y + 2 * z + 2) * (2 * x + 2 * y + 2 * z + 5) ≤
    (2 * y + 5) * (2 * x + 2 * y + 5) * (y + z + 1) * (2 * y + 2 * z + 3) * (x + y + z + 2) * (x + y + 2 * z + 3) := by
  apply Nat.le.intro (k := ((((((4) * y + ((8) * z + (14))) * y + (((4) * z + (30)) * z + (10))) * y + (((16) * z + (28)) * z)) * x + (((((12) * y + ((36) * z + (72))) * y + (((36) * z + (192)) * z + (135))) * y + ((((12) * z + (168)) * z + (339)) * z + (75))) * y + ((((48) * z + (204)) * z + (210)) * z))) * x + ((((((12) * y + ((48) * z + (102))) * y + (((68) * z + (346)) * z + (314))) * y + ((((40) * z + (420)) * z + (906)) * z + (409))) * y + (((((8) * z + (208)) * z + (892)) * z + (1042)) * z + (185))) * y + (((((32) * z + (282)) * z + (669)) * z + (473)) * z))) * x + (((((((4) * y + ((20) * z + (44))) * y + (((36) * z + (184)) * z + (189))) * y + ((((28) * z + (284)) * z + (651)) * z + (394))) * y + (((((8) * z + (192)) * z + (844)) * z + (1106)) * z + (395))) * y + (((((48) * z + (458)) * z + (1147)) * z + (916)) * z + (150))) * y + (((((76) * z + (384)) * z + (623)) * z + (315)) * z)))
  grind

#print axioms T_ratio

/-- Eq. (7), direct U_current >= u U_previous; includes b=1 as zero RHS. -/
theorem U_ratio (x y z : Nat) :
    (y + 2) * (y + z) * (x + y + 3) * (y + z + 4) * (2 * y + 2 * z + 5) * (2 * x + 2 * y + 2 * z + 5) ≤
    (2 * y + 5) * (2 * x + 2 * y + 5) * (y + z + 1) * (y + z + 2) * (2 * y + 2 * z + 3) * (x + y + z + 3) := by
  apply Nat.le.intro (k := ((((((4) * y + ((12) * z + (22))) * y + (((12) * z + (56)) * z + (50))) * y + ((((4) * z + (46)) * z + (88)) * z + (74))) * y + ((((12) * z + (38)) * z + (50)) * z + (60))) * x + ((((((8) * y + ((28) * z + (66))) * y + (((36) * z + (200)) * z + (221))) * y + ((((20) * z + (214)) * z + (534)) * z + (423))) * y + (((((4) * z + (92)) * z + (417)) * z + (658)) * z + (527))) * y + (((((12) * z + (104)) * z + (259)) * z + (335)) * z + (330)))) * x + (((((((4) * y + ((16) * z + (44))) * y + (((24) * z + (152)) * z + (201))) * y + ((((16) * z + (192)) * z + (574)) * z + (514))) * y + (((((4) * z + (104)) * z + (571)) * z + (1107)) * z + (842))) * y + (((((20) * z + (224)) * z + (752)) * z + (1140)) * z + (885))) * y + (((((26) * z + (159)) * z + (370)) * z + (525)) * z + (450))))
  grind

#print axioms U_ratio

/-- Eq. (8), boundary y=0, b=z+1; includes b=1 zero RHS. -/
theorem boundary_ratio (x z : Nat) :
    z * (x + 2) * (z + 4) * (2 * z + 5) * (2 * x + 2 * z + 5) ≤
    (2 * x + 3) * (z + 1) * (z + 2) * (6 * z + 9) * (x + z + 3) := by
  apply Nat.le.intro (k := (((((8) * z + (28)) * z + (38)) * z + (36)) * x + (((((8) * z + (64)) * z + (164)) * z + (207)) * z + (162))) * x + (((((10) * z + (63)) * z + (150)) * z + (205)) * z + (162)))
  grind

#print axioms boundary_ratio

/-- The nonnegative T term in (5) after clearing denominators. -/
theorem T_identity (x y z : Nat) :
  (x+z)*(2*z+1)*(2*(y+z)+3)*(x+y+z+2) =
  (2*(x+z)+1)*(y+z+2)*z*(2*(x+y+z)+3) +
  x*(2*y+3)*(x+y+2*z+2) := by grind

/-- Factor comparison used in the T ratio. -/
theorem factor_difference (y z : Nat) :
  (2*y+3)*(2*(y+z)+1) = (2*y+1)*(2*(y+z)+3) + 4*z := by grind

/-- Difference in the ratio of the two normalization factors. -/
theorem normalization_difference (d z : Nat) :
  (d+2)*(2*(d+z)+3) = (2*d+3)*(d+z+2) + z := by grind

/-- Strengthened bound numerator in (3). -/
theorem strong_numerator (s z : Nat) :
  (s+2)*(s+z+1) = (s+1)*(s+z+2) + z := by grind

/-- For y>=1, exact numerator of 1-v in (2). -/
theorem v_difference (y z : Nat) :
  (y+1+z)*(2*(y+1)+1) = (y+1+z+2)*(y+1) + y*(y+1) + z*(y+2) := by grind

/-- Support of each negative term of C: j-1 <= min(a-1,b-1). -/
theorem negative_C_support (a b k : Nat) (ha : k ≤ a) (hb : k ≤ b) :
  k+1 ≤ a+1 ∧ k+1 ≤ b+1 := by omega

/-- Support of the positive additional term of E, at index j. -/
theorem positive_E_support (a b j : Nat) (ha : j ≤ a) (hb : j ≤ b) :
  j ≤ a+1 ∧ j ≤ b ∧ 1 ≤ a+1+b-2*j := by omega

/-- At the y=0 boundary of E, its additional positive term forces x>=1. -/
theorem boundary_x_positive (a b : Nat) (h : b ≤ a) :
  1 ≤ a+1-b := by omega

#print axioms T_identity
#print axioms factor_difference
#print axioms normalization_difference
#print axioms strong_numerator
#print axioms v_difference
#print axioms negative_C_support
#print axioms positive_E_support
#print axioms boundary_x_positive

end SnakeCone37
