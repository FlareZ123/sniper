import Std

namespace Threshold

-- Twice the signed area of a triangle in a rectangle, with sorted x.
theorem triangle_bound (a b y1 y2 y3 H K : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ H)
    (hK : 0 ≤ K) (h1 : 0 ≤ y1) (h2 : 0 ≤ y2) (h3 : 0 ≤ y3)
    (h1' : y1 ≤ K) (h2' : y2 ≤ K) (h3' : y3 ≤ K) :
    -(H*K) ≤ b*(y2-y1)-a*(y3-y1) ∧
      b*(y2-y1)-a*(y3-y1) ≤ H*K := by
  have hba : 0 ≤ b-a := by omega
  have hb0 : 0 ≤ b := by omega
  have p1 := Int.mul_nonneg ha h3
  have p2 := Int.mul_nonneg hba h1
  have p3 := Int.mul_nonneg hb0 h2
  have p4 := Int.mul_nonneg ha (by omega : 0 ≤ K-y3)
  have p5 := Int.mul_nonneg hba (by omega : 0 ≤ K-y1)
  have p6 := Int.mul_nonneg hb0 (by omega : 0 ≤ K-y2)
  have p7 := Int.mul_nonneg (by omega : 0 ≤ H-b) hK
  constructor <;> grind

theorem ray_upper (q L m : Int) (hL : 0 < L) (hm : 0 ≤ m) :
    L*(2*q*m-L*m*(m+1)) ≤ q*q := by
  have p0 : 0 ≤ L*L := Int.mul_nonneg (by omega) (by omega)
  have p1 := Int.mul_nonneg p0 hm
  have p2 := Int.sq_nonneg (q-L*m)
  grind

-- Algebra behind the strip lemma for planes through a fixed normal.
theorem strip_identity (a b t g x y e f : Int)
    (hx : g*x = a*t+e) (hy : g*y = b*t+f) :
    g*(a*y-b*x) = a*f-b*e := by grind

-- Strict exponent margin for the rank-three error, denominator cleared.
theorem exponent_margin (n : Int) (_hn : 3 ≤ n) :
    2*(2*n+1)*(n-1)-3*(n-1)*(n+1) = (n-1)*(n-1) := by grind

end Threshold
#print axioms Threshold.triangle_bound
#print axioms Threshold.ray_upper
#print axioms Threshold.strip_identity
#print axioms Threshold.exponent_margin
