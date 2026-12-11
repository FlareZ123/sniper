import Std

/- Integer core of the nonsink zero-hull charge and nonprimitive residue
   correction. Graph contraction and cyclotomic valuations are analytic. -/
namespace ForestBaseHull57

theorem hullCharge (k s L h b D delta budget P : Int)
    (hk : 0 < k) (hs : 0 < s) (hL : 3 <= L)
    (hb : 0 <= b) (hbL : b <= L-2) (hD : D <= h-1)
    (hd : delta <= L-1) (hP : 0 <= P)
    (hp : 0 < b -> 0 < P)
    (hmass : (k*s)*(h-b) - s*delta + P <= budget) :
    (k*s)*(D-L+3) < budget + s*(L-1) := by
  have hks : 0 < k*s := Int.mul_pos hk hs
  have hδ := Int.mul_le_mul_of_nonneg_left hd (show 0 <= s by omega)
  have hd1 : D-L+3 <= h-b := by omega
  have hx := Int.mul_le_mul_of_nonneg_left hd1 (show 0 <= k*s by omega)
  by_cases hb0 : b = 0
  · have hd2 : D-L+3 < h-b := by omega
    have hy := Int.mul_lt_mul_of_pos_left hd2 hks
    omega
  · have hpp := hp (show 0 < b by omega)
    omega

/-- Integer rounding of a strict nonsink budget. -/
theorem strictFloor (x q y : Int) (hq : 0 < q)
    (h : q*y < x) : y <= (x-1)/q := by
  exact (Int.le_ediv_iff_mul_le hq).2 (by rw [Int.mul_comm]; omega)

/-- Full-normalizer factor cancels the one-face dimension subtraction,
    including at a lower order dividing nM. -/
theorem normalizerCorrection (d G e s delta : Int)
    (hd : d <= G-delta) (he : s <= e) :
    d-1-e+delta <= G-1-s := by omega

/-- In a total-mass charge, one unit is reserved for the zero hull. -/
theorem baseDegreeCap (k U mass0 g1 : Int) (hk : 0 < k)
    (hm : k*g1+mass0 <= U-1) : g1 <= (U-1-mass0)/k := by
  exact (Int.le_ediv_iff_mul_le hk).2 (by rw [Int.mul_comm]; omega)

/-- A marked hull block contains a positive parent mass. -/
theorem baseInternalCap (k budget internal0 g1 b1 P : Int)
    (hk : 0 < k) (hp : 0 < P)
    (h : k*(g1-b1)+internal0+P <= budget) :
    g1 <= b1+(budget-internal0-1)/k := by
  have h1 : k*(g1-b1) < budget-internal0 := by omega
  have h2 := strictFloor (budget-internal0) k (g1-b1) hk h1
  omega

/-- Four primary scales at ell=7,k=3,sigma=1/3 cannot pay V=1. -/
theorem rankThreeFourScale :
    (2 : Nat)*6*49 + 11*6*7 + 76*6 + 534 < 6*343 := by decide

/-- At ell=3,k=2,sigma=1/3 two primary scales fail. -/
theorem rankTwoTwoScale : (1 : Nat)*2+3 < 6 := by decide

/-- At ell=17,k=2,sigma=1/2 three primary scales fail. -/
theorem orderSixQ16 : (5 : Nat)*16*17 + 73*16 + 1229 < 16*289 := by decide

#print axioms hullCharge
#print axioms strictFloor
#print axioms normalizerCorrection
#print axioms baseDegreeCap
#print axioms baseInternalCap
#print axioms rankThreeFourScale
#print axioms rankTwoTwoScale
#print axioms orderSixQ16
end ForestBaseHull57
