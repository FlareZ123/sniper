import Lean

/-- The denominator-cleared sign certificate for rational T,t,X. -/
def endpointSignCertificate (d Tn tn Xn : Int) : Int :=
  d * Tn * Tn * Xn +
  tn * d * (Tn - d) * (Tn - d) +
  2 * tn * (d - tn) * (Tn - d) * (Tn + d) +
  tn * (d - tn) * (d - tn) * (3 * Tn + d)

theorem endpointSignCertificate_pos (d Tn tn Xn : Int)
    (hd : 0 < d) (hT : 2 * d < Tn) (ht0 : 0 < tn)
    (ht1 : tn < d) (hX : 0 < Xn) :
    0 < endpointSignCertificate d Tn tn Xn := by
  have hTpos : 0 < Tn := by omega
  have hTm : 0 < Tn - d := by omega
  have hTp : 0 < Tn + d := by omega
  have htn : 0 < d - tn := by omega
  have hcoef : 0 < 3 * Tn + d := by omega
  have htwo : 0 < (2 : Int) := by omega
  have h1 : 0 < d * Tn * Tn * Xn := by
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos hd hTpos) hTpos) hX
  have h2 : 0 < tn * d * (Tn - d) * (Tn - d) := by
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos ht0 hd) hTm) hTm
  have h3a : 0 < (2 : Int) * tn := Int.mul_pos htwo ht0
  have h3b : 0 < ((2 : Int) * tn) * (d - tn) := Int.mul_pos h3a htn
  have h3c : 0 < ((2 : Int) * tn * (d - tn)) * (Tn - d) := Int.mul_pos h3b hTm
  have h3 : 0 < (2 : Int) * tn * (d - tn) * (Tn - d) * (Tn + d) := Int.mul_pos h3c hTp
  have h4 : 0 < tn * (d - tn) * (d - tn) * (3 * Tn + d) := by
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos ht0 htn) htn) hcoef
  exact Int.add_pos (Int.add_pos (Int.add_pos h1 h2) h3) h4

/-- rho >= l gives l+l <= l+rho; multiplication by A>0 preserves it. -/
theorem endpoint_margin (h l A Y rho : Int)
    (hA : 0 < A) (hrho : l <= rho)
    (hcore : h * (l + Y) < A * (l + l)) :
    h * (l + Y) < A * (l + rho) := by
  have hsum : l + l <= l + rho := by omega
  have hmul : A * (l + l) <= A * (l + rho) := Int.mul_le_mul_of_nonneg_left hsum (by omega)
  omega
