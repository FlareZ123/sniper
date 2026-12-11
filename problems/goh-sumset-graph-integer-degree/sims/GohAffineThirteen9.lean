import Std
import Lean

namespace GohAffineThirteen9

private theorem sqLower (q n : Int) (h : n ≤ q) (hq : 0 ≤ q) : n*q ≤ q^2 := by
  rw [Int.pow_succ, Int.pow_one]
  exact Int.mul_le_mul_of_nonneg_right h hq

-- Endpoint inequalities for the two high-excess branches.
theorem highEndpoint (q s : Int) (hq : 169 ≤ q) :
  91*(q-s)*(2*s-q+1) < 3*(6*q-26)*s := by
  have h : (364*s-(255*q-13))^2 + 1223*q^2-59618*q-169 =
      728*(3*(6*q-26)*s-91*(q-s)*(2*s-q+1)) := by grind
  have hs : 0 ≤ (364*s-(255*q-13))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 169 hq (by omega)
  have hp : 0 < 1223*q^2-59618*q-169 := by omega
  omega

theorem lowEndpoint (q s : Int) (hq : 169 ≤ q) :
  91*(q-s)*(3*s-2*q+1) < 2*(6*q-26)*s := by
  have h : (546*s-(443*q-39))^2 + 2495*q^2-64818*q-1521 =
      1092*(2*(6*q-26)*s-91*(q-s)*(3*s-2*q+1)) := by grind
  have hs : 0 ≤ (546*s-(443*q-39))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 169 hq (by omega)
  have hp : 0 < 2495*q^2-64818*q-1521 := by omega
  omega

-- The vertex maxima use (s+1)^2 <= s*(s+3) for s>=1.
theorem highVertex (q s : Int) (hq : 169 ≤ q) (hs : 1 ≤ s) (h : 3*s ≤ 2*q-1) :
  91*(s+1)^2 < 12*(6*q-26)*s := by
  have h1 : (s+1)^2 ≤ s*(s+3) := by grind
  have h2 : 91*(s+3) < 12*(6*q-26) := by omega
  have h3 := Int.mul_lt_mul_of_pos_right h2 (by omega : 0 < s)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int) ≤ 91)
  calc
    91*(s+1)^2 ≤ 91*(s*(s+3)) := h4
    _ = (91*(s+3))*s := by grind
    _ < _ := h3

theorem lowVertex (q s : Int) (hq : 169 ≤ q) (hs : 1 ≤ s) (h : 5*s ≤ 4*q-1) :
  91*(s+1)^2 < 16*(6*q-26)*s := by
  have h1 : (s+1)^2 ≤ s*(s+3) := by grind
  have h2 : 91*(s+3) < 16*(6*q-26) := by omega
  have h3 := Int.mul_lt_mul_of_pos_right h2 (by omega : 0 < s)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int) ≤ 91)
  calc
    91*(s+1)^2 ≤ 91*(s*(s+3)) := h4
    _ = (91*(s+3))*s := by grind
    _ < _ := h3

-- Small-B cutoff: if 17b<=q, then (q-2b)/(q+2b) times b lies below affine target.
theorem smallB (q b : Int) (hq : 169 ≤ q) (hb : 0 ≤ b) (h : 13*b ≤ q) :
  91*b*(q-2*b) < (6*q-26)*(q+2*b) := by
  have hs : 0 ≤ q-13*b := by omega
  -- A simpler rational bound: 195*b*(q-2*b) <= 11*q*(q+2*b).
  have hfac : 11*q*(q+2*b)-195*b*(q-2*b) = (q-13*b)*(11*q-30*b) := by grind
  have hlin2 : 0 ≤ 11*q-30*b := by omega
  have hp := Int.mul_nonneg hs hlin2
  have hq2 : 91*11*q < 195*(6*q-26) := by omega
  have hpos : 0 < q+2*b := by omega
  have h3 := Int.mul_lt_mul_of_pos_right hq2 hpos
  have h4 : 195*b*(q-2*b) ≤ 11*q*(q+2*b) := by omega
  have h5 := Int.mul_le_mul_of_nonneg_left h4 (by decide : (0:Int) ≤ 91)
  have h6 : 195*(91*b*(q-2*b)) = 91*(195*b*(q-2*b)) := by grind
  have h7 : 91*(11*q*(q+2*b)) = (91*11*q)*(q+2*b) := by grind
  have h8 : (195*(6*q-26))*(q+2*b) = 195*((6*q-26)*(q+2*b)) := by grind
  have hh : 195*(91*b*(q-2*b)) < 195*((6*q-26)*(q+2*b)) := by
    calc
      195*(91*b*(q-2*b)) = 91*(195*b*(q-2*b)) := h6
      _ ≤ 91*(11*q*(q+2*b)) := h5
      _ = (91*11*q)*(q+2*b) := h7
      _ < (195*(6*q-26))*(q+2*b) := h3
      _ = _ := h8
  omega

end GohAffineThirteen9
#print axioms GohAffineThirteen9.highEndpoint
#print axioms GohAffineThirteen9.lowEndpoint
#print axioms GohAffineThirteen9.highVertex
#print axioms GohAffineThirteen9.lowVertex
#print axioms GohAffineThirteen9.smallB
