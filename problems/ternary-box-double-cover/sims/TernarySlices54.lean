import Std
namespace TernarySlices54

theorem three_slice (a b c s : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hs : 0 ≤ s) (hpar : s % 2 = 0) (heq : s + 3 = 3*a+b)
    (h0 : s = 0 → 4+2*a ≤ c)
    (h2 : s = 2 → 2 ≤ c) (h2a : s = 2 → 0 < a → 3 ≤ c)
    (h4 : s = 4 → a ≤ c) : 14*a+6*b+6*c ≥ 42 := by omega

theorem four_hull (a b c s : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hs : 0 ≤ s) (hpar : s % 2 = 0) (heq : s + 3 = 3*a+b)
    (hmod : (a+b+2*c)%4=1)
    (h0 : s = 0 → 6+2*a ≤ c)
    (h2 : s = 2 → 4 ≤ c)
    (h4 : s = 4 → 2 ≤ c) (h4a : s = 4 → a = 2 → 3 ≤ c) :
    14*a+6*b+4*c ≥ 46 := by omega

-- The three-dimensional trace sum is 7*x0+ (7+18)/2*x1+...;
-- we use twice the summed inequality, so every coefficient is integral.

theorem four_lower (x0 x1 x2 x3 x4 : Int)
    (h0 : 0 ≤ x0) (hv : x0+2*x1+4*x2+8*x3+16*x4=162)
    (hodd : 3*x0+2*x1≥6)
    (h3 : 7*x0+8*x1+9*x2+9*x3≥126)
    (h4 : 7*x0+6*x1+4*x2≥46) : x0+x1+x2+x3+x4≥21 := by omega

#print axioms three_slice
#print axioms four_hull
#print axioms four_lower
end TernarySlices54
