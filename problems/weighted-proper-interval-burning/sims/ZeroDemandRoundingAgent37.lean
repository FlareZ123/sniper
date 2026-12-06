import Std

namespace ZeroDemandRoundingAgent37

private theorem square_nonneg (x : Int) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- The two inequalities in the affine majorant of max(D0,D1+W).
-- F,P are common-denominator scaled total vertex and positive-demand masses.
theorem affine_majorant (F P D0 D1 W : Int)
    (_hp : 0 <= P) (hpf : P <= F) (hd : D1 <= D0)
    (hw : P*D0 <= F*W+P*D1) :
    F*D0 <= (F-P)*D0+P*D1+F*W ∧
    F*(D1+W) <= (F-P)*D0+P*D1+F*W := by
  have h : 0 <= (F-P)*(D0-D1) :=
    Int.mul_nonneg (by omega) (by omega)
  have i1 : (F-P)*D0+P*D1+F*W = F*D0+(F*W+P*D1-P*D0) := by grind
  have i2 : (F-P)*D0+P*D1+F*W = F*(D1+W)+(F-P)*(D0-D1) := by grind
  constructor
  · rw [i1]; omega
  · rw [i2]; omega

-- Removing short-block mass never worsens the weighted-cut estimate.
theorem short_credit (F P y Ps : Int) (hp : P <= F)
    (hy : 0 <= y) (hs : Ps <= y) (hf : 0 <= F) (hps : 0 <= Ps) :
    0 <= F*y-P*Ps := by
  by_cases h : 0 <= P
  · have h1 := Int.mul_nonneg (show 0 <= F-P by omega) hy
    have h2 := Int.mul_nonneg h (show 0 <= y-Ps by omega)
    have he : F*y-P*Ps = (F-P)*y+P*(y-Ps) := by grind
    rw [he]; omega
  · have h1 := Int.mul_nonneg hf hy
    have h2 := Int.mul_nonpos_of_nonpos_of_nonneg (show P <= 0 by omega) hps
    omega

-- Exact denominator-cleared sum-of-squares behind the phase cost.
-- The scaled inequality is valid for rational F,P,M after common scaling.
theorem phase_sos (F P M m : Int) (hf : 0 <= F) (hm : 0 <= m)
    (hmp : P <= M) :
    0 <= 5*F^2*m^2+4*F^2 -
      (4*F*m^2*(F-M+2*P)-4*m^2*P^2+4*F*m*(F-M-P)) := by
  have hsq : 0 <= (m*(F-2*P)-2*F)*(m*(F-2*P)-2*F) := by
    apply square_nonneg
  have hmul : 0 <= 4*F*m*(m+1)*(M-P) := by
    exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hf) hm) (by omega)) (by omega)
  have he : 5*F^2*m^2+4*F^2 -
      (4*F*m^2*(F-M+2*P)-4*m^2*P^2+4*F*m*(F-M-P)) =
      (m*(F-2*P)-2*F)*(m*(F-2*P)-2*F)+4*F*m*(m+1)*(M-P) := by grind
  rw [he]; omega

-- In units u = sqrt(F/2), multiply the phase overshoot by 4m^3.
theorem overshoot_identity (u m : Int) :
    5*u^2*m^2+4*u^2+20*m^4-20*u*m^3 =
      5*m^2*(u-2*m)^2+4*u^2 := by grind

-- Even special-size transition n=2m: 11(1/m-1/n) covers the error.
theorem even_credit (m : Int) (hm : 0 <= m) :
    0 <= 11*m^2-8*m^2 := by
  have h : 0 <= m*m := square_nonneg m
  have he : 11*m^2-8*m^2 = 3*(m*m) := by grind
  rw [he]; omega

-- Odd special-size transition n=2m-1: cleared numerator of
-- 11(m-1)/(2m-1) - 21/4 + 4/m - 1/m^2.
theorem odd_credit (m : Int) (hm : 3 <= m) :
    0 <= 44*m^2*(m-1)-21*m^2*(2*m-1)+16*m*(2*m-1)-4*(2*m-1) := by
  let n := m-3
  have hn : 0 <= n := by omega
  have h2 : 0 <= n*n := Int.mul_nonneg hn hn
  have h3 : 0 <= n*n*n := Int.mul_nonneg h2 hn
  have he : 44*m^2*(m-1)-21*m^2*(2*m-1)+16*m*(2*m-1)-4*(2*m-1) =
      2*(n*n*n)+27*(n*n)+84*n+67 := by dsimp [n]; grind
  rw [he]; omega

-- Initial transition: 11/m covers every nearest-integer rounding overshoot.
theorem nearest_credit (m : Int) (hm : 1 <= m) :
    0 <= 44*m^2-(21*m^2+16*m+4) := by
  let n := m-1
  have hn : 0 <= n := by omega
  have h2 : 0 <= n*n := Int.mul_nonneg hn hn
  have he : 44*m^2-(21*m^2+16*m+4) = 23*(n*n)+30*n+3 := by dsimp [n]; grind
  rw [he]; omega

-- Base reserves, after multiplying 5n - n^2 >= 5/4 + 11/n by 4n.
theorem base_reserve :
    (∀ n : Nat, n = 3 ∨ n = 4 → 5*n+44 <= 4*n*(5*n-n*n)) := by
  intro n hn
  rcases hn with h | h <;> subst n <;> decide

#print axioms affine_majorant
#print axioms short_credit
#print axioms phase_sos
#print axioms overshoot_identity
#print axioms even_credit
#print axioms odd_credit
#print axioms nearest_credit
#print axioms base_reserve
end ZeroDemandRoundingAgent37
