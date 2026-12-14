import Std

namespace DustLocal124

-- Exact absorption of a small, otherwise arbitrary, disconnected component.
theorem absorption (a eps x y : Rat) (ha : a+eps=1) :
  a*a*a*(3*x-1)+2*eps*eps*eps*y*y-(3*a*a*x+3*eps*eps*y-1) =
  3*a*a*eps*(1-x)+eps*eps*(1-y)*(3-2*eps*(1+y)) := by grind

theorem absorptionNonnegative (a eps x y : Rat)
    (ha : a+eps=1) (ha0 : 0 ≤ a) (he : 0 ≤ eps) (he' : eps ≤ 3/4)
    (hx : x ≤ 1) (_hy0 : 0 ≤ y) (hy : y ≤ 1) :
    3*a*a*x+3*eps*eps*y-1 ≤ a*a*a*(3*x-1)+2*eps*eps*eps*y*y := by
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ (3 : Rat)) ha0) ha0) he) (by grind : 0 ≤ 1-x)
  have h2 := Rat.mul_le_mul_of_nonneg_left (by grind : 1+y ≤ 2) (c := 2*eps) (by grind)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg he he) (by grind : 0 ≤ 1-y)
  have h4 := Rat.mul_nonneg h3 (by grind : 0 ≤ 3-2*eps*(1+y))
  have h5 := absorption a eps x y ha
  grind

theorem badRowMean (r n eps s : Rat)
    (hr : 1/16 ≤ r) (hn : n ≤ 1/128) (he : eps ≤ 1/1024)
    (hs : r-2*n-eps ≤ s) : 1/32 ≤ s := by grind

theorem smallCross (a eps : Rat) (ha : a+eps=1) (he : eps ≤ 1/1024) :
    3 ≤ (7/2 : Rat)*a-1/4-2*eps := by grind

theorem largeCross (a eps delta : Rat)
    (ha : a+eps=1) (he : eps ≤ 1/1024) (hd : delta ≤ 1/16384) :
    3 ≤ 3*a+1/32-32*delta-2*eps := by grind

theorem activeVertexGap (a b l P : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (hl : 2 ≤ l)
    (hP : a*b*l*(l-1)/2 ≤ P) : 0 ≤ 3*a*b*(1-l)+4*P := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ l-1) (by grind : 0 ≤ 2*l-3)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg ha hb) h1
  grind

theorem negativeSpectrum (alpha A C b : Rat)
    (ha : (7/11 : Rat) ≤ alpha) (_ha' : alpha ≤ 1)
    (hC : 0 ≤ C) (_hA : A ≤ C) (_hb : 0 ≤ b)
    (hr : (2*alpha-1)*C ≤ b) : C ≤ 4*b := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ 2*alpha-1-1/4) hC
  grind

#print axioms absorption
#print axioms absorptionNonnegative
#print axioms badRowMean
#print axioms smallCross
#print axioms largeCross
#print axioms activeVertexGap
#print axioms negativeSpectrum
end DustLocal124
