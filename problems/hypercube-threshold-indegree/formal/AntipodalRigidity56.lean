import Std

namespace AntipodalRigidity56

-- Squared norm comparison for the complement-antisymmetric part of the code.
theorem small_asymmetry (b u norm : Int) (h1 : 8*b <= norm)
    (h2 : norm <= 4*b+6*u) : 2*b <= 3*u := by omega

theorem far_count (d b u norm a e : Int) (he : 0 <= e)
    (h1 : norm = 2*d*b+8*e-4*a) (h2 : norm <= 4*b+6*u) :
    (d-2)*b-3*u <= 2*a := by grind

-- Codegrees at distance four are at most two, and at distance two at most four.
-- The induced distance-two graph is a matching.
theorem codegree_sum (b e s : Int) (he : 2*e <= b)
    (h : s <= b*(b-1)+2*e) : s <= b*b := by grind

-- This is the scalar consequence of the degree Cauchy inequality.
theorem far_cauchy (b a squares : Int) (hb : 0 <= b)
    (hc : a*a <= b*squares) (hm : squares <= a+2*b*b) :
    a*a <= b*a+2*b*b*b := by
  have h := Int.mul_le_mul_of_nonneg_left hm hb
  grind

theorem balanced_holes (d r h : Int) (hd : 4 <= d)
    (hr : r <= d-2) (hh : r*d <= 2*h+(r-h)*2*d) : 2*h < d := by
  by_cases hn : 2*h < d
  · exact hn
  · exfalso
    have hl := Int.mul_le_mul_of_nonneg_left (show d <= 2*h by omega) (show 0 <= d-1 by omega)
    have hu := Int.mul_le_mul_of_nonneg_left hr (show 0 <= d by omega)
    grind

-- To cover the complement of an asymmetric center, at least (d-h)/2
-- asymmetric centers are necessary, including that original center.
theorem asymmetric_lower (d b h : Int) (hd : d % 4 = 0)
    (hh : 2*h < d) (hb : d-h <= 2*b) : d/4+1 <= b := by omega

-- Uniform contradiction for d >= 36 (all quantities are scaled integers).
theorem large_asymmetric_impossible (d b a u : Int) (hd : 36 <= d)
    (hb : d+4 <= 4*b) (hu : u <= d-2) (hbu : 2*b <= 3*u)
    (ha : (d-2)*b-3*u <= 2*a)
    (hc : a*a <= b*a+2*b*b*b) : False := by
  have hbpos : 0 < b := by omega
  have h6 : 3*u < 12*b := by omega
  have hlow : (d-14)*b < 2*a := by grind
  have hlow0 : 0 <= (d-14)*b := Int.mul_nonneg (by omega) (by omega)
  have hlow1 : (d-16)*b < 2*a-2*b := by grind
  have hlow10 : 0 <= (d-16)*b := Int.mul_nonneg (by omega) (by omega)
  have hprod1 : ((d-14)*b)*((d-16)*b) < (2*a)*((d-16)*b) := by
    exact Int.mul_lt_mul_of_pos_right hlow (Int.mul_pos (by omega) hbpos)
  have hprod2 : (2*a)*((d-16)*b) < (2*a)*(2*a-2*b) := by
    exact Int.mul_lt_mul_of_pos_left hlow1 (by omega)
  have hprod3 : ((d-14)*b)*((d-16)*b) < 8*b*b*b := by grind
  have hdpoly : 0 <= (d-36)*(d-6) := Int.mul_nonneg (by omega) (by omega)
  have hpoly : 12*(d-2) < (d-14)*(d-16) := by grind
  have hpoly' : 8*b < (d-14)*(d-16) := by omega
  have hfin := Int.mul_lt_mul_of_pos_right hpoly' (Int.mul_pos hbpos hbpos)
  grind

-- Exact finite residual check, stronger than needed for 20,24,28,32.
def residualBad (d r b : Nat) : Bool :=
  let n : Int := (Int.ofNat d-2)*(Int.ofNat b)-3*(Int.ofNat r)
  let q : Int := 2*(Int.ofNat b)
  decide (n <= q / 2 ∨ n*n-n*q <= 2*(Int.ofNat b)*q*q)

def checkRange (d r : Nat) : Bool :=
  (List.range (3*r/2+1)).all (fun b => if d/4+1 <= b then !residualBad d r b else true)

theorem residual16 : checkRange 16 8 = true := by decide

theorem residual20 : checkRange 20 18 = true := by decide

theorem residual24 : checkRange 24 22 = true := by decide

theorem residual28 : checkRange 28 26 = true := by decide

theorem residual32 : checkRange 32 30 = true := by decide

theorem residual12 (b u : Nat) (hu : u <= 2) (hb : 4 <= b) (hbu : 2*b <= 3*u) : False := by omega

-- Converting a finite rational check into an obstruction on ordered far pairs.
theorem rational_obstruction (b a n : Int) (_hb : 0 < b)
    (ha : n <= 2*a) (hn : b < n) (hp : 8*b*b*b < n*n-2*b*n)
    (hc : a*a <= b*a+2*b*b*b) : False := by
  have hnon : 0 <= 2*a-n := by omega
  have hpos : 0 <= 2*a+n-2*b := by omega
  have hm := Int.mul_nonneg hnon hpos
  grind

-- d=12: Harper and minority snapping.
theorem harper12 : (462 : Nat) > 186+2 ∧ (2048-2*462)/2 = 562 := by decide
def snap (d M r m : Nat) : Nat := ((d-2)*r*M)/((d-2)*M-2*(d-1)*m)

theorem snap12 : snap 12 2048 2 561 = 5 ∧ snap 12 2048 2 5 = 2 := by decide

-- An antipodal pair of paired components contains four distinct centers.
-- At d=12 the antipodal singleton count is forced to be exactly two.
theorem singleton12 (s p : Nat) (hs : s <= 2) (hc : 186 = s+4*p) : s = 2 ∧ p = 46 := by omega

theorem direction12 (z k : Int) (h : 7*z = -1-4*k) : k <= -2 ∨ 2 <= k := by omega

theorem pair_count12 : (46 : Nat) < (12*11/2)*2 := by decide

-- Remainder two, d=0 (mod 4): for each coordinate pair the smallest
-- possible absolute signed number of paired-component orbits is d/4-1.
theorem congruence_signed (h k z : Int) (hh : 3 <= h)
    (he : (4*h-5)*z = -1-4*k) : k <= 1-h ∨ h-1 <= k := by
  by_cases hn : k <= 1-h ∨ h-1 <= k
  · exact hn
  · exfalso
    have hk : 2-h <= k ∧ k <= h-2 := by omega
    have hpos : 0 < 4*h-5 := by omega
    have hlo : -(4*h-5) < -1-4*k := by omega
    have hhi : -1-4*k < 4*h-5 := by omega
    by_cases hz : 0 <= z
    · by_cases hz1 : 1 <= z
      · have hm := Int.mul_le_mul_of_nonneg_left hz1 (show 0 <= 4*h-5 from by omega)
        grind
      · have hz0 : z = 0 := by omega
        rw [hz0, Int.mul_zero] at he
        omega
    · have hz1 : z <= -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hz1 (show 0 <= 4*h-5 from by omega)
      grind

#print axioms small_asymmetry
#print axioms far_count
#print axioms codegree_sum
#print axioms far_cauchy
#print axioms balanced_holes
#print axioms asymmetric_lower
#print axioms large_asymmetric_impossible
#print axioms residual16
#print axioms residual20
#print axioms residual24
#print axioms residual28
#print axioms residual32
#print axioms residual12
#print axioms rational_obstruction
#print axioms harper12
#print axioms snap12
#print axioms singleton12
#print axioms direction12
#print axioms pair_count12
#print axioms congruence_signed
end AntipodalRigidity56
