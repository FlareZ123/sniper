import Std

-- Scalar weighted AM-GM identities used in the exact certificate.
private theorem sq_nonneg (z : Int) : 0 ≤ z^2 := by
  rw [Int.pow_succ, Int.pow_one]
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem weighted_1_1 (x y : Int) :
    1*x^2+1*y^2-2*x^1*y^1 = (x-y)^2*(1*x^0*y^0) := by grind

theorem weighted_1_1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 1*x^2+1*y^2-2*x^1*y^1 := by
  rw [weighted_1_1]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 1*x^0*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_1_1
#print axioms weighted_1_1_nonneg

theorem weighted_1_2 (x y : Int) :
    1*x^3+2*y^3-3*x^1*y^2 = (x-y)^2*(1*x^1*y^0 + 2*x^0*y^1) := by grind

theorem weighted_1_2_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 1*x^3+2*y^3-3*x^1*y^2 := by
  rw [weighted_1_2]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 1*x^1*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 2*x^0*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_1_2
#print axioms weighted_1_2_nonneg

theorem weighted_1_3 (x y : Int) :
    1*x^4+3*y^4-4*x^1*y^3 = (x-y)^2*(1*x^2*y^0 + 2*x^1*y^1 + 3*x^0*y^2) := by grind

theorem weighted_1_3_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 1*x^4+3*y^4-4*x^1*y^3 := by
  rw [weighted_1_3]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 1*x^2*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 2*x^1*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 3*x^0*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_1_3
#print axioms weighted_1_3_nonneg

theorem weighted_1_4 (x y : Int) :
    1*x^5+4*y^5-5*x^1*y^4 = (x-y)^2*(1*x^3*y^0 + 2*x^2*y^1 + 3*x^1*y^2 + 4*x^0*y^3) := by grind

theorem weighted_1_4_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 1*x^5+4*y^5-5*x^1*y^4 := by
  rw [weighted_1_4]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 1*x^3*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 2*x^2*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 3*x^1*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 4*x^0*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_1_4
#print axioms weighted_1_4_nonneg

theorem weighted_1_5 (x y : Int) :
    1*x^6+5*y^6-6*x^1*y^5 = (x-y)^2*(1*x^4*y^0 + 2*x^3*y^1 + 3*x^2*y^2 + 4*x^1*y^3 + 5*x^0*y^4) := by grind

theorem weighted_1_5_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 1*x^6+5*y^6-6*x^1*y^5 := by
  rw [weighted_1_5]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 1*x^4*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 2*x^3*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 3*x^2*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 4*x^1*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 5*x^0*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_1_5
#print axioms weighted_1_5_nonneg

theorem weighted_1_6 (x y : Int) :
    1*x^7+6*y^7-7*x^1*y^6 = (x-y)^2*(1*x^5*y^0 + 2*x^4*y^1 + 3*x^3*y^2 + 4*x^2*y^3 + 5*x^1*y^4 + 6*x^0*y^5) := by grind

theorem weighted_1_6_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 1*x^7+6*y^7-7*x^1*y^6 := by
  rw [weighted_1_6]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 1*x^5*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 2*x^4*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 3*x^3*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 4*x^2*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 5*x^1*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h5 : 0 ≤ 6*x^0*y^5 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_1_6
#print axioms weighted_1_6_nonneg

theorem weighted_2_1 (x y : Int) :
    2*x^3+1*y^3-3*x^2*y^1 = (x-y)^2*(2*x^1*y^0 + 1*x^0*y^1) := by grind

theorem weighted_2_1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 2*x^3+1*y^3-3*x^2*y^1 := by
  rw [weighted_2_1]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 2*x^1*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 1*x^0*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_2_1
#print axioms weighted_2_1_nonneg

theorem weighted_2_2 (x y : Int) :
    2*x^4+2*y^4-4*x^2*y^2 = (x-y)^2*(2*x^2*y^0 + 4*x^1*y^1 + 2*x^0*y^2) := by grind

theorem weighted_2_2_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 2*x^4+2*y^4-4*x^2*y^2 := by
  rw [weighted_2_2]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 2*x^2*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 4*x^1*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 2*x^0*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_2_2
#print axioms weighted_2_2_nonneg

theorem weighted_2_3 (x y : Int) :
    2*x^5+3*y^5-5*x^2*y^3 = (x-y)^2*(2*x^3*y^0 + 4*x^2*y^1 + 6*x^1*y^2 + 3*x^0*y^3) := by grind

theorem weighted_2_3_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 2*x^5+3*y^5-5*x^2*y^3 := by
  rw [weighted_2_3]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 2*x^3*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 4*x^2*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 6*x^1*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 3*x^0*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_2_3
#print axioms weighted_2_3_nonneg

theorem weighted_2_4 (x y : Int) :
    2*x^6+4*y^6-6*x^2*y^4 = (x-y)^2*(2*x^4*y^0 + 4*x^3*y^1 + 6*x^2*y^2 + 8*x^1*y^3 + 4*x^0*y^4) := by grind

theorem weighted_2_4_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 2*x^6+4*y^6-6*x^2*y^4 := by
  rw [weighted_2_4]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 2*x^4*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 4*x^3*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 6*x^2*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 8*x^1*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 4*x^0*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_2_4
#print axioms weighted_2_4_nonneg

theorem weighted_2_5 (x y : Int) :
    2*x^7+5*y^7-7*x^2*y^5 = (x-y)^2*(2*x^5*y^0 + 4*x^4*y^1 + 6*x^3*y^2 + 8*x^2*y^3 + 10*x^1*y^4 + 5*x^0*y^5) := by grind

theorem weighted_2_5_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 2*x^7+5*y^7-7*x^2*y^5 := by
  rw [weighted_2_5]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 2*x^5*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 4*x^4*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 6*x^3*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 8*x^2*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 10*x^1*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h5 : 0 ≤ 5*x^0*y^5 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_2_5
#print axioms weighted_2_5_nonneg

theorem weighted_3_1 (x y : Int) :
    3*x^4+1*y^4-4*x^3*y^1 = (x-y)^2*(3*x^2*y^0 + 2*x^1*y^1 + 1*x^0*y^2) := by grind

theorem weighted_3_1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 3*x^4+1*y^4-4*x^3*y^1 := by
  rw [weighted_3_1]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 3*x^2*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 2*x^1*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 1*x^0*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_3_1
#print axioms weighted_3_1_nonneg

theorem weighted_3_2 (x y : Int) :
    3*x^5+2*y^5-5*x^3*y^2 = (x-y)^2*(3*x^3*y^0 + 6*x^2*y^1 + 4*x^1*y^2 + 2*x^0*y^3) := by grind

theorem weighted_3_2_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 3*x^5+2*y^5-5*x^3*y^2 := by
  rw [weighted_3_2]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 3*x^3*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 6*x^2*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 4*x^1*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 2*x^0*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_3_2
#print axioms weighted_3_2_nonneg

theorem weighted_3_3 (x y : Int) :
    3*x^6+3*y^6-6*x^3*y^3 = (x-y)^2*(3*x^4*y^0 + 6*x^3*y^1 + 9*x^2*y^2 + 6*x^1*y^3 + 3*x^0*y^4) := by grind

theorem weighted_3_3_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 3*x^6+3*y^6-6*x^3*y^3 := by
  rw [weighted_3_3]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 3*x^4*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 6*x^3*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 9*x^2*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 6*x^1*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 3*x^0*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_3_3
#print axioms weighted_3_3_nonneg

theorem weighted_3_4 (x y : Int) :
    3*x^7+4*y^7-7*x^3*y^4 = (x-y)^2*(3*x^5*y^0 + 6*x^4*y^1 + 9*x^3*y^2 + 12*x^2*y^3 + 8*x^1*y^4 + 4*x^0*y^5) := by grind

theorem weighted_3_4_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 3*x^7+4*y^7-7*x^3*y^4 := by
  rw [weighted_3_4]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 3*x^5*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 6*x^4*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 9*x^3*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 12*x^2*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 8*x^1*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h5 : 0 ≤ 4*x^0*y^5 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_3_4
#print axioms weighted_3_4_nonneg

theorem weighted_4_1 (x y : Int) :
    4*x^5+1*y^5-5*x^4*y^1 = (x-y)^2*(4*x^3*y^0 + 3*x^2*y^1 + 2*x^1*y^2 + 1*x^0*y^3) := by grind

theorem weighted_4_1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 4*x^5+1*y^5-5*x^4*y^1 := by
  rw [weighted_4_1]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 4*x^3*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 3*x^2*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 2*x^1*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 1*x^0*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_4_1
#print axioms weighted_4_1_nonneg

theorem weighted_4_2 (x y : Int) :
    4*x^6+2*y^6-6*x^4*y^2 = (x-y)^2*(4*x^4*y^0 + 8*x^3*y^1 + 6*x^2*y^2 + 4*x^1*y^3 + 2*x^0*y^4) := by grind

theorem weighted_4_2_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 4*x^6+2*y^6-6*x^4*y^2 := by
  rw [weighted_4_2]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 4*x^4*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 8*x^3*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 6*x^2*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 4*x^1*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 2*x^0*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_4_2
#print axioms weighted_4_2_nonneg

theorem weighted_4_3 (x y : Int) :
    4*x^7+3*y^7-7*x^4*y^3 = (x-y)^2*(4*x^5*y^0 + 8*x^4*y^1 + 12*x^3*y^2 + 9*x^2*y^3 + 6*x^1*y^4 + 3*x^0*y^5) := by grind

theorem weighted_4_3_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 4*x^7+3*y^7-7*x^4*y^3 := by
  rw [weighted_4_3]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 4*x^5*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 8*x^4*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 12*x^3*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 9*x^2*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 6*x^1*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h5 : 0 ≤ 3*x^0*y^5 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_4_3
#print axioms weighted_4_3_nonneg

theorem weighted_5_1 (x y : Int) :
    5*x^6+1*y^6-6*x^5*y^1 = (x-y)^2*(5*x^4*y^0 + 4*x^3*y^1 + 3*x^2*y^2 + 2*x^1*y^3 + 1*x^0*y^4) := by grind

theorem weighted_5_1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 5*x^6+1*y^6-6*x^5*y^1 := by
  rw [weighted_5_1]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 5*x^4*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 4*x^3*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 3*x^2*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 2*x^1*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 1*x^0*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_5_1
#print axioms weighted_5_1_nonneg

theorem weighted_5_2 (x y : Int) :
    5*x^7+2*y^7-7*x^5*y^2 = (x-y)^2*(5*x^5*y^0 + 10*x^4*y^1 + 8*x^3*y^2 + 6*x^2*y^3 + 4*x^1*y^4 + 2*x^0*y^5) := by grind

theorem weighted_5_2_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 5*x^7+2*y^7-7*x^5*y^2 := by
  rw [weighted_5_2]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 5*x^5*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 10*x^4*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 8*x^3*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 6*x^2*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 4*x^1*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h5 : 0 ≤ 2*x^0*y^5 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_5_2
#print axioms weighted_5_2_nonneg

theorem weighted_6_1 (x y : Int) :
    6*x^7+1*y^7-7*x^6*y^1 = (x-y)^2*(6*x^5*y^0 + 5*x^4*y^1 + 4*x^3*y^2 + 3*x^2*y^3 + 2*x^1*y^4 + 1*x^0*y^5) := by grind

theorem weighted_6_1_nonneg (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ 6*x^7+1*y^7-7*x^6*y^1 := by
  rw [weighted_6_1]
  apply Int.mul_nonneg (sq_nonneg _)
  have h0 : 0 ≤ 6*x^5*y^0 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h1 : 0 ≤ 5*x^4*y^1 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 4*x^3*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h3 : 0 ≤ 3*x^2*y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h4 : 0 ≤ 2*x^1*y^4 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  have h5 : 0 ≤ 1*x^0*y^5 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
  omega

#print axioms weighted_6_1
#print axioms weighted_6_1_nonneg

