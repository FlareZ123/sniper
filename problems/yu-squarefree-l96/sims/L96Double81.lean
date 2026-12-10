import Std

namespace L96Double81
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 8192
def E0 {F : Type} [CommRing F] (x z y t : F) : F :=
  (2) * x^2 * t + (1) * x^2 + (4) * x * z * y + (4) * x * z * t + (4) * x * z + (2) * x * y + (4) * x * t + (2) * z^2 * y + (1) * z^2 + (4) * z * y + (2) * z * t
def E1 {F : Type} [CommRing F] (x z y t : F) : F :=
  (4) * x * y * t + (2) * x * y + (2) * x * t^2 + (4) * x * t + (2) * z * y^2 + (4) * z * y * t + (4) * z * y + (2) * z * t + (1) * y^2 + (4) * y * t + (1) * t^2
def E2 {F : Type} [CommRing F] (x z y t : F) : F :=
  (2) * x * z * t + (4) * x * z + (4) * x * t + (2) * x + (1) * z^2 * y + (2) * z^2 + (4) * z * y + (4) * z * t + (4) * z + (1) * y + (2) * t
def E3 {F : Type} [CommRing F] (x z y t : F) : F :=
  (1) * x * t^2 + (4) * x * t + (1) * x + (2) * z * y * t + (4) * z * y + (4) * z * t + (2) * z + (4) * y * t + (2) * y + (2) * t^2 + (4) * t
def E4 {F : Type} [CommRing F] (x z y t : F) : F :=
  (1) * x^2 * t + (2) * x^2 + (2) * x * z * y + (4) * x * z + (4) * x * y + (4) * x * t + (4) * x + (4) * z * y + (2) * z + (2) * y + (1) * t
def E5 {F : Type} [CommRing F] (x z y t : F) : F :=
  (2) * x * y * t + (4) * x * y + (4) * x * t + (2) * x + (1) * z * y^2 + (4) * z * y + (1) * z + (2) * y^2 + (4) * y * t + (4) * y + (2) * t
def P0 {F : Type} [CommRing F] (x z y t : F) : F :=
  (7596) * x * y + (23596) * x * t + (38876) * x + (6790) * z^2 * y + (4088) * z^2 * t + (28084) * z^2 + (7596) * z * y^2 + (324) * z * y * t^2 + (10984) * z * y * t + (56808) * z * y + (80) * z * t^2 + (41144) * z * t + (177332) * z + (-486) * y^2 * t^2 + (-6606) * y^2 * t + (9666) * y^2 + (-126) * y * t^3 + (-18128) * y * t^2 + (33022) * y * t + (45134) * y + (-3598) * t^3 + (8144) * t^2 + (132320) * t + (99252) * 1
def P1 {F : Type} [CommRing F] (x z y t : F) : F :=
  (-3798) * x^2 + (-5474) * x * z^2 + (-35444) * x * z + (-486) * x * y * t + (-9540) * x * y + (-53588) * x * t + (-57414) * x + (-2044) * z^3 + (-13160) * z^2 * y + (-2782) * z^2 * t + (-45568) * z^2 + (-4905) * z * y^2 + (252) * z * y * t^2 + (-5912) * z * y * t + (-87400) * z * y + (3116) * z * t^2 + (-64604) * z * t + (-209761) * z + (-7542) * y^2 + (3324) * y * t^2 + (-43676) * y * t + (-53540) * y + (-18456) * t^2 + (-153992) * t + (-99858) * 1
def P2 {F : Type} [CommRing F] (x z y t : F) : F :=
  (4158) * x^2 + (25060) * x * z * y + (13328) * x * z + (648) * x * y * t + (27176) * x * y + (-80876) * x * t + (-27012) * x + (13188) * z^2 * y + (-8176) * z^2 * t + (-6790) * z^2 + (11128) * z * y^2 + (-648) * z * y * t^2 + (-25972) * z * y * t + (61672) * z * y + (-484) * z * t^2 + (-90632) * z * t + (-49608) * z + (-4212) * y^3 + (-6708) * y^2 * t^2 + (-17324) * y^2 * t + (-2276) * y^2 + (-1788) * y * t^3 + (3806) * y * t^2 + (-14304) * y * t + (19318) * y + (2090) * t^3 + (-31556) * t^2 + (-113074) * t + (-600) * 1
def P3 {F : Type} [CommRing F] (x z y t : F) : F :=
  (4088) * z^3 + (25024) * z^2 * y + (6212) * z^2 * t + (58458) * z^2 + (10350) * z * y^2 + (-504) * z * y * t^2 + (13660) * z * y * t + (125252) * z * y + (-4180) * z * t^2 + (88864) * z * t + (123030) * z + (972) * y^3 + (-1188) * y^2 * t + (-18012) * y^2 + (-7080) * y * t^2 + (-37400) * y * t + (-1940) * y + (35132) * t + (300) * 1
def P4 {F : Type} [CommRing F] (x z y t : F) : F :=
  (-8316) * x * z + (-39596) * x * t + (-23596) * x + (-13580) * z^2 * y + (2772) * z^2 * t + (-14112) * z^2 + (-15192) * z * y^2 + (-648) * z * y * t^2 + (-22292) * z * y * t + (-99612) * z * y + (-160) * z * t^2 + (56208) * z * t + (-57116) * z + (972) * y^2 * t^2 + (13698) * y^2 * t + (-1962) * y^2 + (252) * y * t^3 + (36850) * y * t^2 + (-26216) * y * t + (-33334) * y + (7196) * t^3 + (80094) * t^2 + (12742) * t + (1200) * 1
def P5 {F : Type} [CommRing F] (x z y t : F) : F :=
  (-14112) * x * z^2 + (-13098) * x * z + (486) * x * y + (68692) * x * t + (23378) * x + (-22680) * z^3 + (12160) * z^2 * t + (-139648) * z^2 + (14022) * z * y^2 + (7176) * z * y * t^2 + (41280) * z * y * t + (87332) * z * y + (2040) * z * t^3 + (12640) * z * t^2 + (10538) * z * t + (-31448) * z + (-1944) * y^2 * t + (4905) * y^2 + (6012) * y * t^2 + (65444) * y * t + (38072) * y + (3540) * t^3 + (33373) * t^2 + (86068) * t + (-600) * 1
theorem certificate {F : Type} [CommRing F] (x z y t : F) :
  P0 x z y t * E0 x z y t +
  P1 x z y t * E1 x z y t +
  P2 x z y t * E2 x z y t +
  P3 x z y t * E3 x z y t +
  P4 x z y t * E4 x z y t +
  P5 x z y t * E5 x z y t = 2700 * x := by
  unfold E0 E1 E2 E3 E4 E5 P0 P1 P2 P3 P4 P5
  grind
#print axioms certificate

def tri {F : Type} [CommRing F] (a b c d e f : F) : F := a*b*f + a*c*e + b*c*d

def T5 {F : Type} [CommRing F] (a0 a1 a2 a3 a4 b0 b1 b2 b3 b4 : F) : F :=
  tri a0 a1 a2 b0 b1 b2 +
  tri a0 a1 a3 b0 b1 b3 +
  tri a0 a1 a4 b0 b1 b4 +
  tri a0 a2 a3 b0 b2 b3 +
  tri a0 a2 a4 b0 b2 b4 +
  tri a0 a3 a4 b0 b3 b4 +
  tri a1 a2 a3 b1 b2 b3 +
  tri a1 a2 a4 b1 b2 b4 +
  tri a1 a3 a4 b1 b3 b4 +
  tri a2 a3 a4 b2 b3 b4

-- Bridge between the six expanded generators and actual omitted coefficients.
theorem generators {F : Type} [CommRing F] (x z y t : F) :
  E0 x z y t = T5 1 x x z z 1 y y t t /\
  E1 x z y t = T5 1 y y t t 1 x x z z /\
  E2 x z y t = T5 1 1 x z z 1 1 y t t /\
  E3 x z y t = T5 1 1 y t t 1 1 x z z /\
  E4 x z y t = T5 1 1 x x z 1 1 y y t /\
  E5 x z y t = T5 1 1 y y t 1 1 x x z := by
  unfold E0 E1 E2 E3 E4 E5 T5 tri
  grind

theorem double_impossible {F : Type} [Field F] [IsCharP F 0] (x z y t : F)
  (h0 : T5 1 x x z z 1 y y t t = 0)
  (h1 : T5 1 y y t t 1 x x z z = 0)
  (h2 : T5 1 1 x z z 1 1 y t t = 0)
  (h3 : T5 1 1 y t t 1 1 x z z = 0)
  (h4 : T5 1 1 x x z 1 1 y y t = 0)
  (h5 : T5 1 1 y y t 1 1 x x z = 0) : x = 0 := by
  have h := certificate x z y t
  have hg := generators x z y t
  grind

#print axioms generators
#print axioms double_impossible
end L96Double81
