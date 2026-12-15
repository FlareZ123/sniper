import Std

namespace ConeTrace112

/-! Exact integer terminal gates for the cubic trace certificate.
The real Schur/Frobenius inequality and rational-function coefficient
positivity are proved in the manuscript and exact Python checker. -/

def gap (k n b x : Int) : Int :=
  12*k*n^3*b^2*(x-2*b) -
    (k*n^2*b*(x-b)+n^2*(x-b)^2+64*x^2)*(8*n*b+17*x)

theorem sqrt18Bound : (18 : Int)*4^2 < 17^2 := by decide

theorem positiveHomCubic (l r c0 c1 c2 c3 : Int)
    (hl : 0 ≤ l) (hr : 0 ≤ r) (hs : 0 < l+r)
    (h0 : 0 < c0) (h1 : 0 < c1) (h2 : 0 < c2) (h3 : 0 < c3) :
    0 < c0*l^3+c1*l^2*r+c2*l*r^2+c3*r^3 := by
  have hll : 0 ≤ l*l := Int.mul_nonneg hl hl
  have hrr : 0 ≤ r*r := Int.mul_nonneg hr hr
  have h01 : 0 ≤ c0*(l*l*l) := Int.mul_nonneg (Int.le_of_lt h0) (Int.mul_nonneg hll hl)
  have h12 : 0 ≤ c1*(l*l)*r := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt h1) hll) hr
  have h23 : 0 ≤ c2*l*(r*r) := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt h2) hl) hrr
  have h34 : 0 ≤ c3*(r*r*r) := Int.mul_nonneg (Int.le_of_lt h3) (Int.mul_nonneg hrr hr)
  by_cases hp : 0 < l
  · have hh : 0 < c0*(l*l*l) := Int.mul_pos h0 (Int.mul_pos (Int.mul_pos hp hp) hp)
    grind
  · have hpr : 0 < r := by omega
    have hh : 0 < c3*(r*r*r) := Int.mul_pos h3 (Int.mul_pos (Int.mul_pos hpr hpr) hpr)
    grind

-- All premises are literal cleared integer inequalities. The exact
-- matrix-to-integer implication is NOT claimed as a Lean theorem.
theorem sector1 (b x : Int) (hx : 0 < x)
    (hlo : x ≤ 21*b) (hhi : 5*b ≤ 1*x) : 0 < gap 100 250 b x := by
  let l := 21*b-x
  let r := 1*x-5*b
  have hl : 0 ≤ l := by dsimp [l]; omega
  have hr : 0 ≤ r := by dsimp [r]; omega
  have hs : 0 < l+r := by dsimp [l,r]; omega
  have h := positiveHomCubic l r 2036664000 73836206400 78789474880 2633476032 hl hr hs
    (by decide) (by decide) (by decide) (by decide)
  have he : 4096 * gap 100 250 b x =
      2036664000*l^3+73836206400*l^2*r+78789474880*l*r^2+2633476032*r^3 := by
    dsimp [gap,l,r]
    grind
  omega

theorem sector2 (b x : Int) (hx : 0 < x)
    (hlo : x ≤ 21*b) (hhi : 5*b ≤ 1*x) : 0 < gap 300 150 b x := by
  let l := 21*b-x
  let r := 1*x-5*b
  have hl : 0 ≤ l := by dsimp [l]; omega
  have hr : 0 ≤ r := by dsimp [r]; omega
  have hs : 0 < l+r := by dsimp [l,r]; omega
  have h := positiveHomCubic l r 1290344000 48334718400 55213606080 6598055232 hl hr hs
    (by decide) (by decide) (by decide) (by decide)
  have he : 4096 * gap 300 150 b x =
      1290344000*l^3+48334718400*l^2*r+55213606080*l*r^2+6598055232*r^3 := by
    dsimp [gap,l,r]
    grind
  omega

theorem sector3 (b x : Int) (hx : 0 < x)
    (hlo : x ≤ 21*b) (hhi : 9*b ≤ 2*x) : 0 < gap 200 200 b x := by
  let l := 21*b-x
  let r := 2*x-9*b
  have hl : 0 ≤ l := by dsimp [l]; omega
  have hr : 0 ≤ r := by dsimp [r]; omega
  have hs : 0 < l+r := by dsimp [l,r]; omega
  have h := positiveHomCubic l r 1874738048 321807419136 207179621184 20312765632 hl hr hs
    (by decide) (by decide) (by decide) (by decide)
  have he : 35937 * gap 200 200 b x =
      1874738048*l^3+321807419136*l^2*r+207179621184*l*r^2+20312765632*r^3 := by
    dsimp [gap,l,r]
    grind
  omega

theorem sector4 (b x : Int) (hx : 0 < x)
    (hlo : x ≤ 21*b) (hhi : 25*b ≤ 6*x) : 0 < gap 400 500 b x := by
  let l := 21*b-x
  let r := 6*x-25*b
  have hl : 0 ≤ l := by dsimp [l]; omega
  have hr : 0 ≤ r := by dsimp [r]; omega
  have hs : 0 < l+r := by dsimp [l,r]; omega
  have h := positiveHomCubic l r 149666750000 109786915110000 31916387838400 2250177028032 hl hr hs
    (by decide) (by decide) (by decide) (by decide)
  have he : 1030301 * gap 400 500 b x =
      149666750000*l^3+109786915110000*l^2*r+31916387838400*l*r^2+2250177028032*r^3 := by
    dsimp [gap,l,r]
    grind
  omega

theorem sector5 (b x : Int) (hx : 0 < x)
    (hlo : x ≤ 21*b) (hhi : 200*b ≤ 49*x) : 0 < gap 1000 1000 b x := by
  let l := 21*b-x
  let r := 49*x-200*b
  have hl : 0 ≤ l := by dsimp [l]; omega
  have hr : 0 ≤ r := by dsimp [r]; omega
  have hs : 0 < l+r := by dsimp [l,r]; omega
  have h := positiveHomCubic l r 4242872376000000 155770159082040000 5999581067507200 57516964132032 hl hr hs
    (by decide) (by decide) (by decide) (by decide)
  have he : 569722789 * gap 1000 1000 b x =
      4242872376000000*l^3+155770159082040000*l^2*r+5999581067507200*l*r^2+57516964132032*r^3 := by
    dsimp [gap,l,r]
    grind
  omega

end ConeTrace112

#print axioms ConeTrace112.sqrt18Bound
#print axioms ConeTrace112.positiveHomCubic
#print axioms ConeTrace112.sector1
#print axioms ConeTrace112.sector2
#print axioms ConeTrace112.sector3
#print axioms ConeTrace112.sector4
#print axioms ConeTrace112.sector5
