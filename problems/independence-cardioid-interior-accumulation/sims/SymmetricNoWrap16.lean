import Std
set_option warningAsError true
open Lean.Grind
namespace SymmetricNoWrap16
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- If the root bound has numerator at most one half, the
-- denominator's squared lower bound 3/8 excludes a quotient > 1.
theorem root_small_h (n d : F) (_hn : 0 ≤ n) (hn' : n ≤ 1/2)
    (hd : 0 < d) (hd' : 3/8 ≤ d*d) : n < d := by
  by_cases h : n < d
  · exact h
  have hdle : d ≤ n := by grind
  have hdhalf : d ≤ 1/2 := by grind
  have hhalf : (1/2:F) ≤ 1/2 := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hdhalf (show 0 ≤ d by grind)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hdhalf (show (0:F) ≤ 1/2 by grind)
  grind

-- Exact radicals establish cos(pi/4)*cos(3*pi/8)>1/4.
-- Here s=sqrt(2), x=cos(pi/4), y=cos(3*pi/8).
theorem radical_product (s x y : F) (hs : 0 < s) (hs2 : s*s=2)
    (hx : 0 < x) (hx2 : x*x=1/2)
    (hy : 0 < y) (hy2 : y*y=(2-s)/4) : (1/4:F) < x*y := by
  have hslt : s < 3/2 := by
    by_cases h : s < 3/2
    · exact h
    have hl : (3/2:F) ≤ s := by grind
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hl (show 0 ≤ s by grind)
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hl (show (0:F) ≤ 3/2 by grind)
    grind
  have he : (x*y)*(x*y) = (2-s)/8 := by
    calc
      (x*y)*(x*y) = (x*x)*(y*y) := by grind
      _ = (1/2)*((2-s)/4) := by rw [hx2,hy2]
      _ = (2-s)/8 := by grind
  have hp : (1/16:F) < (x*y)*(x*y) := by
    rw [he]
    have hpos : (0:F) < 1/8 := by grind
    have h := OrderedRing.mul_lt_mul_of_pos_right hslt hpos
    have he1 : (3/2:F)*(1/8)=3/16 := by grind
    have he2 : (2-s)/8 = 1/4-s*(1/8) := by grind
    grind
  have hxy : 0 < x*y := OrderedRing.mul_pos hx hy
  by_cases h : (1/4:F) < x*y
  · exact h
  have hl : x*y ≤ (1/4:F) := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hl (show 0 ≤ x*y by grind)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hl (show (0:F) ≤ 1/4 by grind)
  grind

-- The two successive positive-real-part constraints on children
-- yield the numerical contradiction independently of trigonometry.
theorem child_product_bound (L m a b x y : F)
    (hL : 1 < L) (hm : 0 < m) (ha : 0 < a) (hb : 0 < b)
    (hx : 0 < x) (hy : 0 < y)
    (h1 : m*a*x ≤ 1/2) (h2 : m*b*y ≤ 1/2)
    (hprod : L=m*a*b) (hgate : 1 < 4*m*x*y) : False := by
  have hma : 0 < m*a := OrderedRing.mul_pos hm ha
  have hmb : 0 < m*b := OrderedRing.mul_pos hm hb
  have hp1 : 0 < m*a*x := OrderedRing.mul_pos hma hx
  have hp2 : 0 < m*b*y := OrderedRing.mul_pos hmb hy
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h1 (show 0 ≤ m*b*y by grind)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 (show (0:F) ≤ 1/2 by grind)
  have he : m*a*x*(m*b*y)=m*x*y*L := by grind
  have he2 : (1/2:F)*(1/2)=1/4 := by grind
  have h6 : m*x*y*L ≤ 1/4 := by grind
  have h7 := OrderedRing.mul_le_mul_of_nonneg_left h6 (show (0:F) ≤ 4 by grind)
  have h8 : 4*(1/4:F)=1 := by grind
  have he3 : 4*(m*x*y*L)=4*m*x*y*L := by grind
  have h5 := OrderedRing.mul_lt_mul_of_pos_right hgate (show 0 < L by grind)
  grind

#print axioms root_small_h
#print axioms radical_product
#print axioms child_product_bound
end SymmetricNoWrap16
