import Lean

namespace EvenHeightBentSeam10

def hybridQ (q : Nat -> Int -> Int) (a j : Nat) (i : Int) : Int :=
  if j < a then q j (i + 1) else q j i

def height (q : Nat -> Int -> Int) (j : Nat) (i : Int) : Int :=
  q (j + 1) i - q j i

def drop (q : Nat -> Int -> Int) (j : Nat) (i : Int) : Int :=
  q j i - q j (i + 1)

def hybridHeight (q : Nat -> Int -> Int) (a j : Nat) (i : Int) : Int :=
  height (hybridQ q a) j i

def hybridDrop (q : Nat -> Int -> Int) (a j : Nat) (i : Int) : Int :=
  drop (hybridQ q a) j i

def rowSecond (q : Nat -> Int -> Int) (j : Nat) (i : Int) : Int :=
  q j (i + 1) - 2 * q j i + q j (i - 1)

def hybridRowSecond (q : Nat -> Int -> Int) (a j : Nat) (i : Int) : Int :=
  rowSecond (hybridQ q a) j i

def fluxNumerator (q : Nat -> Int -> Int) (d : Nat -> Int -> Int)
    (j : Nat) (i : Int) : Int :=
  d j i + (drop q (j + 1) i)^2 + (drop q j (i - 1))^2

def hybridFluxNumerator (q : Nat -> Int -> Int) (d : Nat -> Int -> Int)
    (a j : Nat) (i : Int) : Int :=
  let dh := if j < a then d j (i + 1) else d j i
  dh + (hybridDrop q a (j + 1) i)^2 + (hybridDrop q a j (i - 1))^2

theorem hybrid_height_lower (q : Nat -> Int -> Int) (a j : Nat) (i : Int)
    (h : j + 1 < a) :
    hybridHeight q a j i = height q j (i + 1) := by
  have hj : j < a := by omega
  simp [hybridHeight, height, hybridQ, h, hj]

theorem hybrid_height_seam (q : Nat -> Int -> Int) (a : Nat)
    (ha : 2 <= a) (i : Int) :
    hybridHeight q a (a - 1) i =
      height q (a - 1) (i + 1) + drop q a i := by
  have hp : a - 1 + 1 = a := by omega
  have hs : a - 1 < a := by omega
  simp [hybridHeight, height, hybridQ, drop, hp, hs]
  omega

theorem hybrid_height_upper (q : Nat -> Int -> Int) (a j : Nat) (i : Int)
    (h : a <= j) :
    hybridHeight q a j i = height q j i := by
  have hj1 : ¬ j + 1 < a := by omega
  simp [hybridHeight, height, hybridQ, hj1, Nat.not_lt.mpr h]

theorem hybrid_drop_lower (q : Nat -> Int -> Int) (a j : Nat) (i : Int)
    (h : j < a) :
    hybridDrop q a j i = drop q j (i + 1) := by
  simp [hybridDrop, drop, hybridQ, h]

theorem hybrid_drop_upper (q : Nat -> Int -> Int) (a j : Nat) (i : Int)
    (h : a <= j) :
    hybridDrop q a j i = drop q j i := by
  simp [hybridDrop, drop, hybridQ, Nat.not_lt.mpr h]

theorem hybrid_flux_numerator_seam (q : Nat -> Int -> Int)
    (d : Nat -> Int -> Int) (a : Nat) (i : Int) (ha : 2 <= a) :
    hybridFluxNumerator q d a (a - 1) i =
      d (a - 1) (i + 1) + (drop q a i)^2 + (drop q (a - 1) i)^2 := by
  have hp : a - 1 + 1 = a := by omega
  have hs : a - 1 < a := by omega
  simp [hybridFluxNumerator, hybridDrop, drop, hybridQ, hp, hs]

theorem hybrid_flux_numerator_lower (q : Nat -> Int -> Int)
    (d : Nat -> Int -> Int) (a j : Nat) (i : Int)
    (h : j + 1 < a) :
    hybridFluxNumerator q d a j i = fluxNumerator q d j (i + 1) := by
  have hj : j < a := by omega
  have hj1 : j + 1 < a := h
  simp [hybridFluxNumerator, fluxNumerator, hybridDrop, drop, hybridQ,
    hj, hj1]

theorem hybrid_flux_numerator_upper (q : Nat -> Int -> Int)
    (d : Nat -> Int -> Int) (a j : Nat) (i : Int)
    (h : a <= j) :
    hybridFluxNumerator q d a j i = fluxNumerator q d j i := by
  have hj : ¬ j < a := Nat.not_lt.mpr h
  have hj1 : ¬ j + 1 < a := by omega
  simp [hybridFluxNumerator, fluxNumerator, hybridDrop, drop, hybridQ,
    hj, hj1]

theorem hybrid_row_second_lower_seam (q : Nat -> Int -> Int) (a : Nat)
    (ha : 1 <= a) (i : Int) :
    hybridRowSecond q a (a - 1) i = rowSecond q (a - 1) (i + 1) := by
  have hs : a - 1 < a := by omega
  simp [hybridRowSecond, rowSecond, hybridQ, hs]

theorem hybrid_row_second_upper_seam (q : Nat -> Int -> Int) (a : Nat)
    (i : Int) :
    hybridRowSecond q a a i = rowSecond q a i := by
  simp [hybridRowSecond, rowSecond, hybridQ]

def transSecond (q : Nat -> Int -> Int) (j : Nat) (i : Int) : Int :=
  q (j + 1) i - 2 * q j i + q (j - 1) i

def hybridTransSecond (q : Nat -> Int -> Int) (a j : Nat) (i : Int) : Int :=
  transSecond (hybridQ q a) j i

theorem hybrid_transverse_lower_seam (q : Nat -> Int -> Int) (a : Nat)
    (ha : 2 <= a) (i : Int) :
    hybridTransSecond q a (a - 1) i =
      transSecond q (a - 1) (i + 1) + drop q a i := by
  have hp : a - 1 + 1 = a := by omega
  have hs : a - 1 < a := by omega
  have hprev : a - 2 < a := by omega
  simp [hybridTransSecond, transSecond, hybridQ, drop, hp, hs]
  omega

theorem hybrid_transverse_upper_seam (q : Nat -> Int -> Int) (a : Nat)
    (ha : 2 <= a) (i : Int) :
    hybridTransSecond q a a i =
      transSecond q a i - drop q (a - 1) i := by
  have hp : a - 1 + 1 = a := by omega
  have hn : ¬ a < a := by omega
  have hprev : a - 1 < a := by omega
  simp [hybridTransSecond, transSecond, hybridQ, drop, hn, hprev]
  omega

theorem lower_seam_residual_decomposition (long trans clipCoeff baseCoeff
    fluxHybrid fluxBase : Int) :
    (long + clipCoeff * (trans + 1) - fluxHybrid) -
      (long + baseCoeff * trans - fluxBase) =
      clipCoeff * trans - baseCoeff * trans + clipCoeff -
        fluxHybrid + fluxBase := by
  simp only [Int.mul_add]
  omega

theorem upper_seam_residual_decomposition (long trans clipCoeff baseCoeff
    fluxHybrid fluxBase : Int) :
    (long + clipCoeff * (trans - 1) - fluxHybrid) -
      (long + baseCoeff * trans - fluxBase) =
      clipCoeff * trans - baseCoeff * trans - clipCoeff +
        fluxBase - fluxHybrid := by
  simp only [Int.mul_sub]
  omega


theorem adjacent_product_covariance (x x1 y y1 : Int) :
    2 * (x * y + x1 * y1) =
      (x + x1) * (y + y1) + (x1 - x) * (y1 - y) := by
  simp only [Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_sub]
  omega

theorem adjacent_square_covariance (x x1 : Int) :
    2 * (x*x + x1*x1) = (x + x1)*(x + x1) + (x1 - x)*(x1 - x) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
  omega


def homogeneousBaseFlux : Rat := (8 : Rat) / 20
def homogeneousSeamFlux : Rat := (8 : Rat) / 24
def homogeneousSeamCoeff : Rat := (192 : Rat) / 240

def homogeneousOriginalResidual : Rat :=
  (192 : Rat) / 200 * 0 - (homogeneousBaseFlux - homogeneousBaseFlux)

def homogeneousLowerResidual : Rat :=
  homogeneousSeamCoeff * 2 - (homogeneousSeamFlux - homogeneousBaseFlux)

def homogeneousUpperResidual : Rat :=
  homogeneousSeamCoeff * (-2) - (homogeneousBaseFlux - homogeneousSeamFlux)

theorem homogeneous_original_row_exact : homogeneousOriginalResidual = 0 := by decide

theorem homogeneous_hybrid_lower_obstruction : homogeneousLowerResidual = 5 / 3 := by decide

theorem homogeneous_hybrid_upper_obstruction : homogeneousUpperResidual = -(5 / 3) := by decide


theorem adjacent_integer_sum_zero (x y : Int)
    (hlo : -1 < x + y) (hhi : x + y < 1) : x + y = 0 := by omega

def secondDifference (left center right : Int) : Int :=
  right - 2 * center + left

theorem alternating_second_difference (x : Int) :
    secondDifference (-x) x (-x) = -4 * x := by
  simp [secondDifference]
  omega


theorem averaged_row_equation_identity
    (l0 l1 a0 a1 v0 v1 f0 f1 g0 g1 : Int)
    (h0 : l0 + a0 * v0 = f0 - g0)
    (h1 : l1 + a1 * v1 = f1 - g1) :
    2 * (l0 + l1) + (a0 + a1) * (v0 + v1) +
      (a1 - a0) * (v1 - v0) = 2 * (f0 + f1 - g0 - g1) := by
  have hc := adjacent_product_covariance a0 a1 v0 v1
  omega

end EvenHeightBentSeam10
