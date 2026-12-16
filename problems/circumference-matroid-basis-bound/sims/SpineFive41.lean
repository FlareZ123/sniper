import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace SpineFive41

-- The tipless binary rank-five spike: five unit columns and five complements.
def ground : List Nat := List.range 10
def masks : List Nat := List.range 1024
def elems (m : Nat) : List Nat := ground.filter (fun i => m.testBit i)
def card (m : Nat) : Nat := (elems m).length
def col (i : Nat) : Nat := if i < 5 then 2^i else 31 ^^^ (2^(i-5))
def xorCol (m : Nat) : Nat := (elems m).foldl (fun a i => a ^^^ col i) 0
def isSubset (a b : Nat) : Bool := ground.all (fun i => !a.testBit i || b.testBit i)
def zeroMasks : List Nat := masks.filter (fun m => m != 0 && xorCol m == 0)
def circuit (m : Nat) : Bool := zeroMasks.all (fun z => z == m || !isSubset z m)
def circuits : List Nat := zeroMasks.filter circuit
def independent (m : Nat) : Bool := zeroMasks.all (fun z => !isSubset z m)
def bases : List Nat := masks.filter (fun m => card m == 5 && independent m)

theorem spike_circuit_count : circuits.length = 26 := by decide
theorem spike_circuit_sizes : circuits.all (fun m => card m == 4 || card m == 5) = true := by decide
theorem spike_basis_count : bases.length = 176 := by decide
theorem spike_nonempty : (31 : Nat) ∈ bases := by decide

theorem spike_circumference_prop (m : Nat) (hm : m ∈ circuits) :
    card m = 4 ∨ card m = 5 := by
  have h := List.all_eq_true.mp spike_circuit_sizes m hm
  simpa using h

-- Exact normalized-coefficient comparisons after clearing positive denominators.
theorem central3_rank5 : 3125*13*3 < 32*48*80 := by decide
theorem central3_rank6 : 3*(9+6*(6-2)) < 2*64 := by decide
theorem central3_rank7 : 9+6*(7-2) < 2*48 := by decide

theorem central4_rank5 : 3*(35*4^4+2*35*3^3*7) < 32*7^4 := by decide
theorem central4_base : 35*4^4 < 4*7^4 := by decide
theorem central4_slope : 3*35*3^3 < 9*7^3 := by decide
theorem central4_rank6 : 3*(8+9*(6-3)) < 2*64 := by decide
theorem central4_rank7 : 8+9*(7-3) < 2*48 := by decide

theorem spike_bound : 3*5^5*252 < 32*10^5 := by decide

theorem two_book_rank5 : 3*5^5 < 32*12*3^3 := by decide
theorem two_book_rank6 : 3*6^6 < 64*12*4^4 := by decide
theorem two_book_rank7 : 7^7 < 48*12*5^5 := by decide

theorem partition_11 : 1*1 < 2 := by decide
theorem partition_12 : 1*2*2 < 9 := by decide
theorem partition_13 : 1*9*3 < 32*2 := by decide
theorem partition_22 : 2*2*3 < 32 := by decide
theorem partition_23 : 2*9*3 < 32*2 := by decide
theorem partition_33 : 9*9*3 < 2*32*4 := by decide

-- Rank partitions with uniform blocks of size at most four.
def dNum (k : Nat) : Nat := 32^(k/4) * (if k%4 == 2 then 2 else if k%4 == 3 then 9 else 1)
def dDen (k : Nat) : Nat := 3^(k/4) * (if k%4 == 3 then 2 else 1)

theorem rank8_base : dNum 8 > 8^2 * dDen 8 := by decide
theorem rank9_base : dNum 9 > 9^2 * dDen 9 := by decide
theorem rank10_base : dNum 10 > 10^2 * dDen 10 := by decide
theorem rank11_base : dNum 11 > 11^2 * dDen 11 := by decide

-- Exact integer SOS certificate for the continuous two-spine upper bound.
theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hh := Int.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    rwa [he] at hh

theorem two_spine_polynomial (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    3*v^3*(v^2+8*u*v+8*u^2) ≤ 4*(u+v)^5 := by
  have hv2 : 0 ≤ v^2 := Int.pow_nonneg hv
  have hv3 : 0 ≤ v^3 := Int.pow_nonneg hv
  have hu2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have hu3 : 0 ≤ u^3 := Int.pow_nonneg hu
  have hu4 : 0 ≤ u^4 := Int.pow_nonneg hu
  have hu5 : 0 ≤ u^5 := Int.pow_nonneg hu
  have h1 := Int.mul_nonneg hv3 (square_nonneg (v-2*u))
  have h2 := Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (12:Int)) hu2) hv3
  have h3 := Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (40:Int)) hu3) hv2
  have h4 := Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (20:Int)) hu4) hv
  have h5 := Int.mul_nonneg (by decide : 0 ≤ (4:Int)) hu5
  have he : 4*(u+v)^5 - 3*v^3*(v^2+8*u*v+8*u^2) =
      v^3*((v-2*u)*(v-2*u)) + 12*u^2*v^3+40*u^3*v^2+20*u^4*v+4*u^5 := by grind
  omega

-- Homogeneous rank-five central-three bound. Split into three cones; each
-- transformed polynomial has nonnegative coefficients apart from a square.
def centralGap (t v : Int) : Int := 13*(t+v)^5-80*t^2*v^2*(2*t+3*v)

theorem monomial_nonneg (c a b : Int) (i j : Nat)
    (hc : 0 ≤ c) (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ c*a^i*b^j :=
  Int.mul_nonneg (Int.mul_nonneg hc (Int.pow_nonneg ha)) (Int.pow_nonneg hb)

theorem central_three_polynomial (t v : Int) (ht : 0 ≤ t) (hv : 0 ≤ v) :
    80*t^2*v^2*(2*t+3*v) ≤ 13*(t+v)^5 := by
  have result : 0 ≤ centralGap t v := by
    by_cases hlarge : 2*v ≤ 3*t
    · let a := 3*t-2*v
      have ha : 0 ≤ a := by dsimp [a]; omega
      have h1 := monomial_nonneg 13 a v 5 0 (by decide) ha hv
      have h2 := monomial_nonneg 325 a v 4 1 (by decide) ha hv
      have h3 := monomial_nonneg 1810 a v 3 2 (by decide) ha hv
      have h4 := monomial_nonneg 230 a v 2 3 (by decide) ha hv
      have h5 := monomial_nonneg 125 a v 1 4 (by decide) ha hv
      have h6 := monomial_nonneg 1160 a v 0 5 (by decide) ha hv
      have h7 := Int.mul_nonneg
        (Int.mul_nonneg (by decide : 0 ≤ (225:Int)) (Int.pow_nonneg hv : 0 ≤ v^3))
        (square_nonneg (2*a-3*v))
      have he : 243*centralGap t v = 13*a^5+325*a^4*v+1810*a^3*v^2+
          230*a^2*v^3+125*a*v^4+1160*v^5+225*v^3*((2*a-3*v)*(2*a-3*v)) := by
        dsimp [centralGap,a]; grind
      simp only [Int.pow_zero, Int.pow_one, Int.mul_one] at h1 h2 h3 h4 h5 h6
      omega
    · by_cases hsmall : 2*t ≤ v
      · let a := v-2*t
        have ha : 0 ≤ a := by dsimp [a]; omega
        have h1 := monomial_nonneg 13 a t 5 0 (by decide) ha ht
        have h2 := monomial_nonneg 195 a t 4 1 (by decide) ha ht
        have h3 := monomial_nonneg 930 a t 3 2 (by decide) ha ht
        have h4 := monomial_nonneg 1910 a t 2 3 (by decide) ha ht
        have h5 := monomial_nonneg 1745 a t 1 4 (by decide) ha ht
        have h6 := monomial_nonneg 599 a t 0 5 (by decide) ha ht
        have he : centralGap t v = 13*a^5+195*a^4*t+930*a^3*t^2+
            1910*a^2*t^3+1745*a*t^4+599*t^5 := by
          dsimp [centralGap,a]; grind
        simp only [Int.pow_zero, Int.pow_one, Int.mul_one] at h1 h2 h3 h4 h5 h6
        omega
      · let a := 2*t-v
        let b := 2*v-3*t
        have ha : 0 ≤ a := by dsimp [a]; omega
        have hb : 0 ≤ b := by dsimp [b]; omega
        have h1 := monomial_nonneg 3185 a b 5 0 (by decide) ha hb
        have h2 := monomial_nonneg 11475 a b 4 1 (by decide) ha hb
        have h3 := monomial_nonneg 16570 a b 3 2 (by decide) ha hb
        have h4 := monomial_nonneg 11910 a b 2 3 (by decide) ha hb
        have h5 := monomial_nonneg 4245 a b 1 4 (by decide) ha hb
        have h6 := monomial_nonneg 599 a b 0 5 (by decide) ha hb
        have he : centralGap t v = 3185*a^5+11475*a^4*b+16570*a^3*b^2+
            11910*a^2*b^3+4245*a*b^4+599*b^5 := by
          dsimp [centralGap,a,b]; grind
        simp only [Int.pow_zero, Int.pow_one, Int.mul_one] at h1 h2 h3 h4 h5 h6
        omega
  dsimp [centralGap] at result
  omega

#print axioms spike_circuit_count
#print axioms spike_circuit_sizes
#print axioms spike_basis_count
#print axioms spike_nonempty
#print axioms spike_circumference_prop
#print axioms central3_rank5
#print axioms central3_rank6
#print axioms central3_rank7
#print axioms central4_rank5
#print axioms central4_base
#print axioms central4_slope
#print axioms central4_rank6
#print axioms central4_rank7
#print axioms spike_bound
#print axioms two_book_rank5
#print axioms two_book_rank6
#print axioms two_book_rank7
#print axioms partition_11
#print axioms partition_12
#print axioms partition_13
#print axioms partition_22
#print axioms partition_23
#print axioms partition_33
#print axioms rank8_base
#print axioms rank9_base
#print axioms rank10_base
#print axioms rank11_base
#print axioms two_spine_polynomial
#print axioms central_three_polynomial
end SpineFive41
