import LaurentBase103
import RootCertificate
namespace Fixed321Laurent103
set_option maxHeartbeats 0
set_option maxRecDepth 8192
open Agent48.Fixed321.Cluster (actualHistograms expectedHistograms root_certificate)
def certifiedCS : List Cluster := clusters 1 expectedHistograms
def R0 : List Poly := [[0, 1], [0, -1, 1], [0, 1, -2, 1], [0, -1, 3, -3, 1], [0, 1, -4, 6, -4, 1], [0, -1, 5, -10, 10, -5, 1], [0, 1, -6, 15, -20, 15, -6, 1], [0, -1, 7, -21, 35, -35, 21, -7, 1], [0, 1, -8, 28, -56, 70, -56, 28, -8, 1]]
def R1 : List Poly := [[0, 0, -1, 3, -3, 1], [0, 0, 1, -3, 4, -3, 1], [0, 0, -1, 4, -7, 7, -4, 1], [0, 0, 1, -5, 11, -14, 11, -5, 1], [0, 0, -1, 6, -16, 25, -25, 16, -6, 1], [0, 0, 1, -7, 22, -41, 50, -41, 22, -7, 1], [0, 0, -1, 8, -29, 63, -91, 91, -63, 29, -8, 1], [0, 0, 1, -9, 37, -92, 154, -182, 154, -92, 37, -9, 1]]
def R2 : List Poly := [[0, 0, 0, 1, -3, 3, -2, 3, -3, 1], [0, 0, 0, -1, 3, -4, 4, -4, 4, -3, 1], [0, 0, 0, 1, -6, 13, -14, 10, -8, 7, -4, 1], [0, 0, 0, -1, 7, -19, 27, -24, 18, -15, 11, -5, 1], [0, 0, 0, 1, -8, 26, -46, 51, -42, 33, -26, 16, -6, 1], [0, 0, 0, -1, 9, -34, 72, -97, 93, -75, 59, -42, 22, -7, 1], [0, 0, 0, 1, -10, 43, -106, 169, -190, 168, -134, 101, -64, 29, -8, 1]]
def R3 : List Poly := [[0, 0, 0, 0, -1, 3, -1, -7, 14, -14, 7, 1, -3, 1], [0, 0, 0, 0, 1, -3, 2, 5, -15, 20, -15, 5, 2, -3, 1], [0, 0, 0, 0, -1, 8, -21, 23, -4, -19, 27, -18, 3, 5, -4, 1], [0, 0, 0, 0, 1, -7, 21, -32, 19, 17, -46, 45, -21, -2, 9, -5, 1], [0, 0, 0, 0, -1, 8, -28, 53, -51, 2, 63, -91, 66, -19, -11, 14, -6, 1], [0, 0, 0, 0, 1, -9, 36, -81, 104, -53, -61, 154, -157, 85, -8, -25, 20, -7, 1]]
def R4 : List Poly := [[0, 0, 0, 0, 0, 1, 0, -19, 63, -102, 106, -86, 64, -42, 18, -1, -3, 1], [0, 0, 0, 0, 0, -1, 0, 18, -64, 120, -151, 143, -113, 79, -45, 16, 0, -3, 1], [0, 0, 0, 0, 0, 1, -9, 22, 0, -95, 214, -267, 239, -178, 116, -59, 16, 3, -4, 1], [0, 0, 0, 0, 0, -1, 4, -1, -40, 165, -359, 507, -516, 419, -294, 175, -75, 13, 7, -5, 1], [0, 0, 0, 0, 0, 1, -7, 15, 19, -185, 514, -864, 1023, -935, 713, -469, 250, -88, 6, 12, -6, 1]]
def R5 : List Poly := [[0, 0, 0, 0, 0, 0, -1, -11, 95, -295, 518, -600, 504, -334, 198, -130, 100, -68, 29, -3, -3, 1], [0, 0, 0, 0, 0, 0, 1, 11, -94, 307, -601, 812, -810, 628, -408, 254, -174, 124, -73, 27, -2, -3, 1], [0, 0, 0, 0, 0, 0, 1, -4, 35, -211, 661, -1254, 1609, -1512, 1117, -707, 435, -288, 189, -98, 29, 1, -4, 1], [0, 0, 0, 0, 0, 0, 1, 7, -93, 420, -1146, 2173, -3027, 3205, -2673, 1848, -1152, 725, -477, 287, -127, 28, 5, -5, 1]]
def R6 : List Poly := [[0, 0, 0, 0, 0, 0, 0, 1, 44, -351, 1179, -2312, 2982, -2687, 1750, -831, 267, -33, 3, -61, 106, -90, 40, -5, -3, 1], [0, 0, 0, 0, 0, 0, 0, -1, -44, 350, -1224, 2618, -3855, 4126, -3293, 1975, -873, 258, -45, 52, -118, 139, -97, 38, -4, -3, 1], [0, 0, 0, 0, 0, 0, -2, 3, 37, -283, 1182, -3265, 6212, -8409, 8342, -6224, 3572, -1604, 580, -226, 203, -251, 228, -133, 42, -1, -4, 1]]
def R7 : List Poly := [[0, 0, 0, 0, 0, 0, 0, 0, -3, -119, 1079, -4095, 9096, -13284, 13397, -9341, 4035, -189, -1516, 1776, -1445, 979, -515, 131, 80, -108, 51, -7, -3, 1], [0, 0, 0, 0, 0, 0, 0, 0, 3, 119, -1076, 4217, -10053, 16422, -19355, 16667, -10106, 3459, 751, -2352, 2385, -1815, 1124, -501, 65, 122, -117, 49, -6, -3, 1]]
def R8 : List Poly := [[0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 288, -2952, 12748, -32128, 53055, -59935, 45521, -19231, -3306, 14208, -15398, 12222, -8479, 5624, -3732, 2393, -1292, 440, 22, -122, 62, -9, -3, 1]]
theorem rb0 : build certifiedCS 0 = [R0] := by decide
theorem Rcheck1 : newRow certifiedCS [R0] 1 = R1 := by decide
theorem rb1 : build certifiedCS 1 = [R0, R1] := by
  rw [build, rb0, Rcheck1]
  rfl
theorem Rcheck2 : newRow certifiedCS [R0, R1] 2 = R2 := by decide
theorem rb2 : build certifiedCS 2 = [R0, R1, R2] := by
  rw [build, rb1, Rcheck2]
  rfl
theorem Rcheck3 : newRow certifiedCS [R0, R1, R2] 3 = R3 := by decide
theorem rb3 : build certifiedCS 3 = [R0, R1, R2, R3] := by
  rw [build, rb2, Rcheck3]
  rfl
theorem Rcheck4 : newRow certifiedCS [R0, R1, R2, R3] 4 = R4 := by decide
theorem rb4 : build certifiedCS 4 = [R0, R1, R2, R3, R4] := by
  rw [build, rb3, Rcheck4]
  rfl
theorem Rcheck5 : newRow certifiedCS [R0, R1, R2, R3, R4] 5 = R5 := by decide
theorem rb5 : build certifiedCS 5 = [R0, R1, R2, R3, R4, R5] := by
  rw [build, rb4, Rcheck5]
  rfl
theorem Rcheck6 : newRow certifiedCS [R0, R1, R2, R3, R4, R5] 6 = R6 := by decide
theorem rb6 : build certifiedCS 6 = [R0, R1, R2, R3, R4, R5, R6] := by
  rw [build, rb5, Rcheck6]
  rfl
theorem Rcheck7 : newRow certifiedCS [R0, R1, R2, R3, R4, R5, R6] 7 = R7 := by decide
theorem rb7 : build certifiedCS 7 = [R0, R1, R2, R3, R4, R5, R6, R7] := by
  rw [build, rb6, Rcheck7]
  rfl
theorem Rcheck8 : newRow certifiedCS [R0, R1, R2, R3, R4, R5, R6, R7] 8 = R8 := by decide
theorem rb8 : build certifiedCS 8 = [R0, R1, R2, R3, R4, R5, R6, R7, R8] := by
  rw [build, rb7, Rcheck8]
  rfl
theorem U7_exact : result actualHistograms 7 = [0, 0, 0, 0, 0, 0, 0, 0, -3, -119, 1079, -4095, 9096, -13284, 13397, -9341, 4035, -189, -1516, 1776, -1445, 979, -515, 131, 80, -108, 51, -7, -3, 1] := by
  rw [root_certificate]
  unfold result
  change ((build certifiedCS 7).getD 7 []).getD 0 [] = _
  rw [rb7]
  rfl

theorem U8_exact : result actualHistograms 8 = [0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 288, -2952, 12748, -32128, 53055, -59935, 45521, -19231, -3306, 14208, -15398, 12222, -8479, 5624, -3732, 2393, -1292, 440, 22, -122, 62, -9, -3, 1] := by
  rw [root_certificate]
  unfold result
  change ((build certifiedCS 8).getD 8 []).getD 0 [] = _
  rw [rb8]
  rfl

theorem U8_low_coefficient : (result actualHistograms 8).getD 8 0 = 2 := by
  rw [U8_exact]
  rfl

/-- z^9 does not divide U8=z^16 L8. In particular z^7 L8 is not
a polynomial. The radical numerator degree bound implies the contrary
by the rational substitution in the written proof. -/
theorem U8_not_divisible : ¬ ∃ p : Poly, result actualHistograms 8 = shift 9 p := by
  rintro ⟨p,h⟩
  have hc := U8_low_coefficient
  rw [h] at hc
  change (List.replicate 9 0 ++ p).getD 8 0 = 2 at hc
  simp at hc

#print axioms U7_exact
#print axioms U8_exact
#print axioms U8_not_divisible
end Fixed321Laurent103
