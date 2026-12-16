import Std.Tactic

namespace Mixed241Valuation146

-- The rational expression is specialized at a uniformizer pi with pi^1089=2.
-- These are purely integer consequences of the valuation and residue-field
-- minimum-term conditions. The field/transfer and coefficient calculations
-- are proved separately in the manuscript and exact checker.

def aVal : Int := -4352
def bVal (y L : Int) : Int := -4473 + y - L
def cVal (y z K : Int) : Int := -4110 + y + z - K
def dVal (L K : Int) : Int := -3869 - L - K

theorem a_above_b (y L : Int) (hL : y + 121 <= L) :
    bVal y L < aVal := by
  unfold bVal aVal
  omega

-- A sum of four terms cannot vanish with a unique smallest valuation.
-- Here a is strictly above b, so the minimum among b,c,d must occur at
-- least twice. With residue field F_2 and three normalized units at that
-- valuation, a three-way minimum cannot cancel either.
-- Thus precisely one of the following three two-way minima occurs.
theorem tie_cases (y z L K : Int)
    (h : (bVal y L = dVal L K ∧ bVal y L < cVal y z K) ∨
         (bVal y L = cVal y z K ∧ bVal y L < dVal L K) ∨
         (cVal y z K = dVal L K ∧ cVal y z K < bVal y L)) :
    (241-y-z < L ∧ K=604-y) ∨
    (L < 241-y-z ∧ K=363+z+L) ∨
    (L=241-y-z ∧ 604-y < K) := by
  unfold bVal cVal dVal at h
  omega

theorem z_mass_lower (y z L K : Int)
    (hL : y+121 <= L)
    (h : (241-y-z < L ∧ K=604-y) ∨
         (L < 241-y-z ∧ K=363+z+L) ∨
         (L=241-y-z ∧ 604-y < K)) :
    min (604-y) (484+y+z) <= K := by
  omega

theorem z_three_prefixes (y z L K : Int)
    (hy : 1 <= y) (hz : 1 <= z) (hw : y+z <= 120)
    (hL : y+121 <= L)
    (h : (241-y-z < L ∧ K=604-y) ∨
         (L < 241-y-z ∧ K=363+z+L) ∨
         (L=241-y-z ∧ 604-y < K)) :
    361+2*z < K := by
  omega

theorem large_y_gaps (y z L K : Int)
    (hy : 1 <= y) (hz : 1 <= z) (hw : y+z <= 120)
    (hL : 482-y <= L)
    (h : (241-y-z < L ∧ K=604-y) ∨
         (L < 241-y-z ∧ K=363+z+L) ∨
         (L=241-y-z ∧ 604-y < K)) :
    K=604-y ∧ 241+z <= cVal y z K - bVal y L ∧
       241+z <= aVal-bVal y L := by
  unfold aVal bVal cVal
  omega

theorem large_z_gaps (y z L K : Int)
    (hy : 1 <= y) (hz : 1 <= z) (hw : y+z <= 120)
    (hL : y+121 <= L) (hK : 845 <= K)
    (h : (241-y-z < L ∧ K=604-y) ∨
         (L < 241-y-z ∧ K=363+z+L) ∨
         (L=241-y-z ∧ 604-y < K)) :
    L=241-y-z ∧ 241+y <= bVal y L-cVal y z K ∧
       241+y <= aVal-cVal y z K := by
  unfold aVal bVal cVal
  omega

#print axioms a_above_b
#print axioms tie_cases
#print axioms z_mass_lower
#print axioms z_three_prefixes
#print axioms large_y_gaps
#print axioms large_z_gaps
end Mixed241Valuation146
