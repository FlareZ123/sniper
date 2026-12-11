import Std
import Lean

namespace GohAffineGrowth19

private theorem sqLower (q n : Int) (h : n ≤ q) (hq : 0 ≤ q) : n*q ≤ q^2 := by
  rw [Int.pow_succ, Int.pow_one]
  exact Int.mul_le_mul_of_nonneg_right h hq

theorem indexTwoSame (j b : Int) (hj : 19 ≤ j) :
  209*b*(j-2*b+1) < (24*j-57)*(j+2*b-1) := by
  have h : (836*b-(161*j+323))^2 + 14207*j^2-239438*j-9025 =
      1672*((24*j-57)*(j+2*b-1)-209*b*(j-2*b+1)) := by grind
  have hs : 0 ≤ (836*b-(161*j+323))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := sqLower j 19 hj (by omega)
  have hp : 0 < 14207*j^2-239438*j-9025 := by omega
  omega

theorem indexTwoOpp (j b : Int) (hj : 19 ≤ j) :
  209*b*(j-b+1) < 2*(24*j-57)*(j+b) := by
  have h : (418*b-(161*j+323))^2 + 14207*j^2-199310*j-104329 =
      836*(2*(24*j-57)*(j+b)-209*b*(j-b+1)) := by grind
  have hs : 0 ≤ (418*b-(161*j+323))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := sqLower j 19 hj (by omega)
  have hp : 0 < 14207*j^2-199310*j-104329 := by omega
  omega

theorem highEndpoint (q s : Int) (hq : 1824 ≤ q) :
  209*(q-s)*(2*s-q+1) < 3*(12*q-57)*s := by
  have h : (836*s-(591*q-38))^2 + 167*q^2-304532*q-1444 =
      1672*(3*(12*q-57)*s-209*(q-s)*(2*s-q+1)) := by grind
  have hs : 0 ≤ (836*s-(591*q-38))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 1824 hq (by omega)
  have hp : 0 < 167*q^2-304532*q-1444 := by omega
  omega

theorem lowEndpoint (q s : Int) (hq : 1824 ≤ q) :
  209*(q-s)*(3*s-2*q+1) < 2*(12*q-57)*s := by
  have h : (1254*s-(1021*q-95))^2 + 5903*q^2-330182*q-9025 =
      2508*(2*(12*q-57)*s-209*(q-s)*(3*s-2*q+1)) := by grind
  have hs : 0 ≤ (1254*s-(1021*q-95))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 1824 hq (by omega)
  have hp : 0 < 5903*q^2-330182*q-9025 := by omega
  omega

theorem highVertex (q s : Int) (hq : 1824 ≤ q) (hs : 1 ≤ s) (h : 3*s ≤ 2*q-1) :
  209*(s+1)^2 < 12*(12*q-57)*s := by
  have h1 : (s+1)^2 ≤ s*(s+3) := by grind
  have h2 : 209*(s+3) < 12*(12*q-57) := by omega
  have h3 := Int.mul_lt_mul_of_pos_right h2 (by omega : 0 < s)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int) ≤ 209)
  calc
    209*(s+1)^2 ≤ 209*(s*(s+3)) := h4
    _ = (209*(s+3))*s := by grind
    _ < _ := h3

theorem lowVertex (q s : Int) (hq : 1824 ≤ q) (hs : 1 ≤ s) (h : 5*s ≤ 4*q-1) :
  209*(s+1)^2 < 16*(12*q-57)*s := by
  have h1 : (s+1)^2 ≤ s*(s+3) := by grind
  have h2 : 209*(s+3) < 16*(12*q-57) := by omega
  have h3 := Int.mul_lt_mul_of_pos_right h2 (by omega : 0 < s)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int) ≤ 209)
  calc
    209*(s+1)^2 ≤ 209*(s*(s+3)) := h4
    _ = (209*(s+3))*s := by grind
    _ < _ := h3

#print axioms indexTwoSame
#print axioms indexTwoOpp
#print axioms highEndpoint
#print axioms lowEndpoint
#print axioms highVertex
#print axioms lowVertex
end GohAffineGrowth19
