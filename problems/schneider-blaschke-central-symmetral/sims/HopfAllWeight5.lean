import Std

/-!
Exact positivity certificate for the all-Hopf-weight fourth-moment improvement.
Only scalar algebra is formalized; the sphere identities and analytic moment
inequalities are stated and proved in the accompanying manuscript.
-/

namespace HopfAllWeight5

open Std Lean.Grind

section Ring
variable {R : Type u} [CommRing R]

def piPoly (K u : R) : R :=
  K^3*(8*u^3-16*u^2-6*u+18)
  + K^2*(20*u^4-76*u^3+89*u^2-24*u-9)
  + K*(-28*u^4+104*u^3-82*u^2-6*u)
  + 17*u^4-72*u^3+63*u^2

def shiftedPoly (K v : R) : R :=
  (20*K^2-28*K+17)*v^4
  + (16*K^3+88*K^2-128*K+60)*v^3
  + (80*K^3+68*K^2+32*K-126)*v^2
  + (576*K-540)*v + 252*K-243

theorem shifted_identity (K u : R) :
    16*piPoly K u = shiftedPoly K (2*u-3) := by
  unfold piPoly shiftedPoly
  grind

theorem lower_coefficient_identity (K : R) :
    (32*K^3-196*K^2+416*K-306)-64*K^2
      = 32*(K-9)^3+604*(K-9)^2+3512*(K-9)+5706 := by
  grind

theorem negative_half_certificate (K v : R) :
    shiftedPoly K v - ((8*K*v+36)^2+729)
      = (20*K^2-28*K+17)*v^4
        + (16*K^3+88*K^2-128*K+60)*v^2*(v+3)
        + ((32*K^3-196*K^2+416*K-306)-64*K^2)*v^2
        -540*v+252*(K-9) := by
  unfold shiftedPoly
  grind

end Ring

section Ordered
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem coefficient_bounds (K : R) (hK : 9 ≤ K) :
    0 < 20*K^2-28*K+17 ∧
    0 < 16*K^3+88*K^2-128*K+60 ∧
    0 < 80*K^3+68*K^2+32*K-126 ∧
    0 < 576*K-540 ∧ 2025 ≤ 252*K-243 := by
  have hK0 : 0 ≤ K := by grind
  have hK2 := OrderedRing.sq_nonneg (a := K)
  have hK3 := OrderedRing.mul_nonneg hK0 hK2
  have h1 := OrderedRing.mul_nonneg hK0 (show 0 ≤ 20*K-28 by grind)
  have h2 := OrderedRing.mul_nonneg hK0 (show 0 ≤ 88*K-128 by grind)
  grind

theorem lower_coefficient_positive (K : R) (hK : 9 ≤ K) :
    0 < (32*K^3-196*K^2+416*K-306)-64*K^2 := by
  have ht : 0 ≤ K-9 := by grind
  have ht2 := OrderedRing.sq_nonneg (a := K-9)
  have ht3 := OrderedRing.mul_nonneg ht ht2
  have h := lower_coefficient_identity K
  grind

theorem negative_half_positive (K v : R) (hK : 9 ≤ K)
    (hvlo : -3 ≤ v) (hvhi : v ≤ 0) :
    (8*K*v+36)^2+729 ≤ shiftedPoly K v := by
  have hc := coefficient_bounds K hK
  have hl := lower_coefficient_positive K hK
  have hv2 := OrderedRing.sq_nonneg (a := v)
  have hv4 := OrderedRing.sq_nonneg (a := v^2)
  have h1 := OrderedRing.mul_nonneg
    (show 0 ≤ 20*K^2-28*K+17 by grind) hv4
  have h2 := OrderedRing.mul_nonneg
    (show 0 ≤ 16*K^3+88*K^2-128*K+60 by grind) hv2
  have h3 := OrderedRing.mul_nonneg h2 (show 0 ≤ v+3 by grind)
  have h4 := OrderedRing.mul_nonneg
    (show 0 ≤ (32*K^3-196*K^2+416*K-306)-64*K^2 by grind) hv2
  have h := negative_half_certificate K v
  grind

theorem nonnegative_half_positive (K v : R) (hK : 9 ≤ K)
    (hv : 0 ≤ v) : 0 < shiftedPoly K v := by
  have hc := coefficient_bounds K hK
  have hv2 := OrderedRing.sq_nonneg (a := v)
  have hv3 := OrderedRing.mul_nonneg hv hv2
  have hv4 := OrderedRing.sq_nonneg (a := v^2)
  have h1 := OrderedRing.mul_nonneg
    (show 0 ≤ 20*K^2-28*K+17 by grind) hv4
  have h2 := OrderedRing.mul_nonneg
    (show 0 ≤ 16*K^3+88*K^2-128*K+60 by grind) hv3
  have h3 := OrderedRing.mul_nonneg
    (show 0 ≤ 80*K^3+68*K^2+32*K-126 by grind) hv2
  have h4 := OrderedRing.mul_nonneg
    (show 0 ≤ 576*K-540 by grind) hv
  unfold shiftedPoly
  grind

theorem shifted_positive (K v : R) (hK : 9 ≤ K) (hv : -3 ≤ v) :
    0 < shiftedPoly K v := by
  by_cases hv0 : 0 ≤ v
  · exact nonnegative_half_positive K v hK hv0
  · have h := negative_half_positive K v hK hv (by grind)
    have hs := OrderedRing.sq_nonneg (a := 8*K*v+36)
    grind

theorem pi_positive (K u : R) (hK : 9 ≤ K) (hu : 0 ≤ u) :
    0 < piPoly K u := by
  have hv : -3 ≤ 2*u-3 := by grind
  have h := shifted_positive K (2*u-3) hK hv
  have hi := shifted_identity K u
  grind

end Ordered

end HopfAllWeight5

#print axioms HopfAllWeight5.shifted_identity
#print axioms HopfAllWeight5.lower_coefficient_identity
#print axioms HopfAllWeight5.negative_half_certificate
#print axioms HopfAllWeight5.coefficient_bounds
#print axioms HopfAllWeight5.lower_coefficient_positive
#print axioms HopfAllWeight5.negative_half_positive
#print axioms HopfAllWeight5.nonnegative_half_positive
#print axioms HopfAllWeight5.shifted_positive
#print axioms HopfAllWeight5.pi_positive
