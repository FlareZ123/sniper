import Std

namespace AsymptoticSupport73

-- Submodularity proves the product decomposition of a saturated rank face.
theorem saturated_face (rU rAV rA rUV x y : Int)
    (hsub : rU+rAV ≤ rA+rUV) (hx : x ≤ rU) (hy : y ≤ rAV-rA) :
    x+y ≤ rUV := by omega

-- The rank of A and A\j coincides at an axis vertex of full rank in A.
theorem ridge_elimination (a r bS bj : Int)
    (hA : a*r+bS=0) (hD : a*r+(bS-bj)=0) : bj=0 := by omega

-- Lower grid rounding: coordinate ceiling error at most k/d is absorbed
-- by the slack from shrinking each nonempty rank constraint by k/d.
theorem rounded_rank (d k r x e : Int) (hk : 0 ≤ k) (hr : 1 ≤ r)
    (hx : x ≤ (d-k)*r) (he : e ≤ k) : x+e ≤ d*r := by
  have h : 0 ≤ k*(r-1) := Int.mul_nonneg hk (by omega)
  grind

-- Scaled Bernoulli inequality, used to bound volume lost by shrinking.
theorem bernoulli_scaled (d t : Int) (ht : 0 ≤ t) (hdt : t ≤ d) (k : Nat) :
    (d-t)^k*d ≥ d^(k+1)-(k:Int)*t*d^k := by
  induction k with
  | zero => simp [Int.pow_one]
  | succ k ih =>
    have hp : 0 ≤ d-t := by omega
    have hd : 0 ≤ d := by omega
    have hpow : 0 ≤ d^k := Int.pow_nonneg hd
    have hcor : 0 ≤ (k:Int)*t*t*d^k :=
      Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) ht) ht) hpow
    have hmul := Int.mul_le_mul_of_nonneg_right ih hp
    simp only [Int.pow_succ, Int.natCast_succ] at hmul ⊢
    grind

#print axioms saturated_face
#print axioms ridge_elimination
#print axioms rounded_rank
#print axioms bernoulli_scaled

end AsymptoticSupport73
