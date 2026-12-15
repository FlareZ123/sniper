import Lean

namespace PrimeMutualCoprime50

/-- If AB = 1 + Mx and B-A = M, every common divisor of A and B
    divides 1. -/
theorem common_divisor_is_unit (A B M x d : Int)
    (hprod : A*B = 1 + M*x)
    (hdiff : B-A = M)
    (hA : d ∣ A) (hB : d ∣ B) : d ∣ 1 := by
  have hM : d ∣ M := by
    rw [← hdiff]
    exact Int.dvd_sub hB hA
  have hAB : d ∣ A*B := Int.dvd_mul_of_dvd_left hA
  have hMx : d ∣ M*x := Int.dvd_mul_of_dvd_left hM
  have hsub : d ∣ A*B-M*x := Int.dvd_sub hAB hMx
  have heq : A*B-M*x = 1 := by
    rw [hprod]
    omega
  rw [heq] at hsub
  exact hsub

/-- The arithmetic parameters force c-t to be coprime to c*h:
    any common divisor first divides h, then t, hence 1. -/
theorem common_divisor_of_residue_and_modulus (r h t d : Int)
    (ht : t = 1 ∨ t = -1)
    (hResidue : d ∣ r*h+t)
    (hModulus : d ∣ (r*h+2*t)*h) : d ∣ 1 := by
  have hDiv : d ∣ h := by
    have hMul : d ∣ h*(r*h+t) := Int.dvd_mul_of_dvd_right hResidue
    have hDiff : d ∣ (r*h+2*t)*h - h*(r*h+t) := Int.dvd_sub hModulus hMul
    have hEq : (r*h+2*t)*h - h*(r*h+t) = h*t := by
      calc
        (r*h+2*t)*h - h*(r*h+t)
            = (r*h)*h + (t+t)*h - (h*(r*h)+h*t) := by
                rw [Int.add_mul, Int.mul_add, Int.two_mul]
        _ = h*t := by
          rw [Int.add_mul]
          rw [Int.mul_comm (r*h) h]
          rw [Int.mul_comm t h]
          omega
    rw [hEq] at hDiff
    rcases ht with ht | ht
    · subst t
      simpa using hDiff
    · subst t
      have hNeg : d ∣ -h := by simpa using hDiff
      simpa using hNeg
  have hrh : d ∣ r*h := by
    have h := Int.dvd_mul_of_dvd_left (b:=h) (c:=r) hDiv
    simpa [Int.mul_comm] using h
  have htDiv : d ∣ t := by
    have hEq : (r*h+t)-r*h=t := by omega
    have h := Int.dvd_sub hResidue hrh
    rw [hEq] at h
    exact h
  rcases ht with ht | ht
  · subst t
    simpa using htDiv
  · subst t
    have hNeg : d ∣ -1 := by simpa using htDiv
    simpa using hNeg

end PrimeMutualCoprime50
