import Std

namespace CyclicPrimeSquareAgent45

-- Algebraic core: all same-cell triples are divisible by p^2.
theorem sameCellDet (p a b t1 t2 t3 u1 u2 u3 : Int) :
  ((a+p*t2)-(a+p*t1))*((b+p*u3)-(b+p*u1)) -
  ((a+p*t3)-(a+p*t1))*((b+p*u2)-(b+p*u1)) =
  p*p*((t2-t1)*(u3-u1)-(t3-t1)*(u2-u1)) := by
  grind

-- A pair of points in one coarse cell fixes a direction for the third point.
theorem pairDet (p x y x3 y3 t u : Int) :
  (x+p*t-x)*(y3-y)-(x3-x)*(y+p*u-y) =
  p*(t*(y3-y)-u*(x3-x)) := by
  grind

-- Coordinates z along a coarse line: y = a*x + b + p*z.
theorem lineLiftDet (p a b x1 x2 x3 z1 z2 z3 : Int) :
  (x2-x1)*((a*x3+b+p*z3)-(a*x1+b+p*z1)) -
  (x3-x1)*((a*x2+b+p*z2)-(a*x1+b+p*z1)) =
  p*((x2-x1)*(z3-z1)-(x3-x1)*(z2-z1)) := by
  grind

-- Every coarse cell of multiplicity m supplies binomial coefficients,
-- and the line-weight cost of its pairs is 2*P + 3*T0.
theorem pairMoment (m : Int) :
    m*(m*(m-1)) = 2*(m*(m-1)) + m*(m-1)*(m-2) := by
  grind

-- Double-sum variance identity in unscaled form.
theorem varianceExpansion (p N w : Int) :
  (p*w-N)*(p*w-N) = p*p*w*w - 2*p*N*w + N*N := by
  grind

-- Cauchy certificate for two coordinates, general list version follows by
-- summing over unordered pairs.  This is the basic Gram determinant identity.
theorem cauchyTwo (a b c d : Int) :
    (a*a+b*b)*(c*c+d*d)-(a*c+b*d)*(a*c+b*d) = (a*d-b*c)*(a*d-b*c) := by
  grind

-- A finite Cauchy-Schwarz proof, over integers without a square root.
def normX (xs : List (Int × Int)) : Int := (xs.map (fun v => v.1*v.1)).sum
def normY (xs : List (Int × Int)) : Int := (xs.map (fun v => v.2*v.2)).sum
def dotXY (xs : List (Int × Int)) : Int := (xs.map (fun v => v.1*v.2)).sum
def tailSquares (a b : Int) (xs : List (Int × Int)) : Int :=
  (xs.map (fun v => (a*v.2-b*v.1)*(a*v.2-b*v.1))).sum

theorem tailSquares_identity (a b : Int) (xs : List (Int × Int)) :
    tailSquares a b xs = a*a*normY xs+b*b*normX xs-2*a*b*dotXY xs := by
  induction xs with
  | nil => simp [tailSquares, normX, normY, dotXY]
  | cons v xs ih =>
    simp only [tailSquares, normX, normY, dotXY, List.map_cons, List.sum_cons] at *
    grind

theorem tailSquares_nonneg (a b : Int) (xs : List (Int × Int)) :
    0 ≤ tailSquares a b xs := by
  induction xs with
  | nil => simp [tailSquares]
  | cons v xs ih =>
    simp only [tailSquares, List.map_cons, List.sum_cons] at *
    have h : 0 ≤ (a*v.2-b*v.1)*(a*v.2-b*v.1) := by
      let z := a*v.2-b*v.1
      change 0 ≤ z*z
      by_cases hz : 0 ≤ z
      · exact Int.mul_nonneg hz hz
      · have hn : 0 ≤ -z := by omega
        have hs := Int.mul_nonneg hn hn
        grind
    omega

theorem cauchyList (xs : List (Int × Int)) :
    dotXY xs * dotXY xs ≤ normX xs * normY xs := by
  induction xs with
  | nil => simp [dotXY, normX, normY]
  | cons v xs ih =>
    have h := tailSquares_nonneg v.1 v.2 xs
    rw [tailSquares_identity] at h
    simp only [normX, normY, dotXY, List.map_cons, List.sum_cons] at *
    grind

-- Exact normalization and slice determinant obligations of the original
-- positivity manuscript, for arbitrary integer representatives.
theorem affineSubtractDet (x1 x2 x3 y1 y2 y3 a b : Int) :
    (x2-x1)*((y3-a*x3-b)-(y1-a*x1-b)) -
    (x3-x1)*((y2-a*x2-b)-(y1-a*x1-b)) =
    (x2-x1)*(y3-y1)-(x3-x1)*(y2-y1) := by grind

theorem divisorSliceDet (a m t1 t2 t3 y1 y2 y3 : Int) :
    ((a+m*t2)-(a+m*t1))*(y3-y1)-
    ((a+m*t3)-(a+m*t1))*(y2-y1) =
    m*((t2-t1)*(y3-y1)-(t3-t1)*(y2-y1)) := by grind

-- An arithmetic consequence of the weighted line-incidence Cauchy estimate.
-- P is the number of repeated-cell pairs in one dyadic bin; U is the
-- pair/line weighted occupancy. All variables are integers. The squared
-- hypothesis is needed only in the low-U branch (no erroneous squaring of
-- a one-sided inequality).
theorem dyadicBinBound (p m N P U V : Int)
    (hp : 0 < p) (hm : 2 ≤ m) (hN : 0 < N) (hNmax : N ≤ p*p)
    (hU : 0 ≤ U) (_hV : 0 ≤ V) (hP : m*N ≤ 4*P)
    (hVmax : V ≤ 2*p*m*N)
    (hc : 2*p*U < N*P → (N*P-p*U)*(N*P-p*U) ≤ p*p*m*U*V) :
    N*N*N ≤ 128*p*p*p*U := by
  have hm0 : 0 ≤ m := by omega
  have hN0 : 0 ≤ N := by omega
  have hp0 : 0 ≤ p := by omega
  have hmN : 0 < m*N := Int.mul_pos (by omega) hN
  have hP0 : 0 ≤ P := by omega
  by_cases h : 2*p*U < N*P
  · have h1 : 0 ≤ N*P := Int.mul_nonneg hN0 hP0
    have h2 : N*P ≤ 2*(N*P-p*U) := by grind
    have h3 := Int.mul_self_le_mul_self h1 h2
    have h4 := hc h
    have h5 : 0 ≤ p*p*m*U := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hp0 hp0) hm0) hU
    have h6 := Int.mul_le_mul_of_nonneg_left hVmax h5
    have h7 : (N*P)*(N*P) ≤ 8*p*p*p*m*m*N*U := by grind
    have h8 := Int.mul_le_mul_of_nonneg_left hP hN0
    have h9 : 0 ≤ m*N*N := Int.mul_nonneg (Int.mul_nonneg hm0 hN0) hN0
    have h10 : m*N*N ≤ 4*N*P := by grind
    have h11 := Int.mul_self_le_mul_self h9 h10
    have h12 : m*m*N*N*N*N ≤ 128*p*p*p*m*m*N*U := by grind
    have h13 : (m*m*N)*(N*N*N) ≤ (m*m*N)*(128*p*p*p*U) := by grind
    exact Int.le_of_mul_le_mul_left h13 (Int.mul_pos (Int.mul_pos (by omega) (by omega)) hN)
  · have h1 : N*P ≤ 2*p*U := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left hP hN0
    have h3 : m*N*N ≤ 8*p*U := by grind
    have h4 := Int.mul_le_mul_of_nonneg_right hm (Int.mul_nonneg hN0 hN0)
    have h5 : N*N ≤ 4*p*U := by grind
    have h6 := Int.mul_le_mul_of_nonneg_left hNmax (Int.mul_nonneg hN0 hN0)
    have h7 := Int.mul_le_mul_of_nonneg_right h5 (Int.mul_nonneg hp0 hp0)
    have h8 : N*N*N ≤ 4*p*p*p*U := by grind
    have h9 : 0 ≤ p*p*p*U := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hp0 hp0) hp0) hU
    grind

-- Median-bin cross-incidence consequence after the geometric-series and
-- Cauchy estimate.  R is repeated-cell mass; H,L are high/low mass, and
-- T is the determinant-zero triple count.
theorem medianSplitBound (p R H L T : Int)
    (hp : 0 < p) (hR : 0 ≤ R) (hH : 0 < H) (hL : 0 < L)
    (hT : 0 ≤ T) (hRmax : R ≤ p*p) (hh : R ≤ 4*H) (hl : R ≤ 4*L)
    (hc : 2*p*T < H*L → (H*L-p*T)*(H*L-p*T) ≤ 144*p*p*p*L*T) :
    R*R*R ≤ 36864*p*p*p*T := by
  have hp0 : 0 ≤ p := by omega
  have hH0 : 0 ≤ H := by omega
  have hL0 : 0 ≤ L := by omega
  by_cases h : 2*p*T < H*L
  · have h1 := Int.mul_self_le_mul_self (Int.mul_nonneg hH0 hL0) (show H*L ≤ 2*(H*L-p*T) by grind)
    have h2 := hc h
    have h3 : H*H*L*L ≤ 576*p*p*p*L*T := by grind
    have h4 : L*(H*H*L) ≤ L*(576*p*p*p*T) := by grind
    have h5 := Int.le_of_mul_le_mul_left h4 hL
    have h6 := Int.mul_self_le_mul_self hR hh
    have h7 := Int.mul_le_mul h6 hl hR (Int.mul_nonneg (by omega : 0 ≤ 4*H) (by omega : 0 ≤ 4*H))
    grind
  · have h1 : H*L ≤ 2*p*T := by omega
    have h2 := Int.mul_le_mul hh hl hR (by omega : 0 ≤ 4*H)
    have h3 : R*R ≤ 32*p*T := by grind
    have h4 := Int.mul_le_mul h3 hRmax hR (by exact Int.mul_nonneg (Int.mul_nonneg (by omega : (0 : Int) ≤ 32) hp0) hT)
    have h5 : R*R*R ≤ 32*p*p*p*T := by grind
    have h6 : 0 ≤ p*p*p*T := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hp0 hp0) hp0) hT
    grind

-- Dimension condition for the polynomial vanishing at all irregular cells.
-- d=floor(p/100) gives p <=100*d+99.  Strict inequality after
-- multiplying the monomial count by 10000 (avoid rational arithmetic).
theorem vanishingDimension (p d E : Nat)
    (h : p ≤ 100*d+99) (he : 40000*E ≤ p*p) :
    2*E < (d+1)*(d+2)/2 := by
  have hp : p < 100*(d+1) := by omega
  have hsq : p*p < (100*(d+1))*(100*(d+1)) := Nat.mul_self_lt_mul_self hp
  have h1 : 40000*E < (100*(d+1))*(100*(d+1)) := Nat.lt_of_le_of_lt he hsq
  have h2 : (100*(d+1))*(100*(d+1)) = 10000*((d+1)*(d+1)) := by grind
  rw [h2] at h1
  have h3 : 4*E < (d+1)*(d+1) := by omega
  have h4 : (d+1)*(d+2) = (d+1)*(d+1)+(d+1) := by grind
  omega

#print axioms sameCellDet
#print axioms pairDet
#print axioms lineLiftDet
#print axioms pairMoment
#print axioms varianceExpansion
#print axioms cauchyTwo
#print axioms tailSquares_identity
#print axioms tailSquares_nonneg
#print axioms cauchyList
#print axioms affineSubtractDet
#print axioms divisorSliceDet
#print axioms dyadicBinBound
#print axioms medianSplitBound
#print axioms vanishingDimension

end CyclicPrimeSquareAgent45
