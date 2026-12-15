import Lean

namespace PrimeMutualCoprime50

/-- Opposite-sign mutual-pair arithmetic factors the Pell norm into two
    neighboring cofactor terms. This identity is exact for t = +/- 1. -/
theorem opposite_sign_factorization (r h k t : Int)
    (ht : t = 1 ∨ t = -1) :
    let p : Int := 1 + k*h
    let q : Int := 1 + (k+1)*h
    let c : Int := r*h + 2*t
    let n : Int := r*p + 2*t*k
    let x : Int := n*q + t
    (c*p-t)*(c*q-t) = 1 + c*h*x := by
  rcases ht with ht | ht
  · subst t
    dsimp
    ring
  · subst t
    dsimp
    ring

/-- A common divisor of A and B also divides their difference M.
    If AB = 1 + Mx, it therefore divides 1. -/
theorem common_divisor_is_unit (A B M x d : Int)
    (hprod : A*B = 1 + M*x)
    (hdiff : B-A = M)
    (hA : d ∣ A) (hB : d ∣ B) : d ∣ 1 := by
  have hM : d ∣ M := by
    rw [← hdiff]
    exact dvd_sub hB hA
  have hAB : d ∣ A*B := dvd_mul_of_dvd_left hA B
  have hMx : d ∣ M*x := dvd_mul_of_dvd_left hM x
  have hsub : d ∣ A*B-M*x := dvd_sub hAB hMx
  have heq : A*B-M*x = 1 := by
    rw [hprod]
    ring
  rw [heq] at hsub
  exact hsub


/-- The arithmetic parameters force c-t to be coprime to c*h:
    any common divisor first divides h, then t, hence 1. -/
theorem common_divisor_of_residue_and_modulus (r h t d : Int)
    (ht : t = 1 ∨ t = -1)
    (hResidue : d ∣ r*h+t)
    (hModulus : d ∣ (r*h+2*t)*h) : d ∣ 1 := by
  have hDiv : d ∣ h := by
    have hMul : d ∣ h*(r*h+t) := dvd_mul_of_dvd_right hResidue h
    have hDiff : d ∣ (r*h+2*t)*h - h*(r*h+t) := dvd_sub hModulus hMul
    have hEq : (r*h+2*t)*h - h*(r*h+t) = h*t := by ring
    rw [hEq] at hDiff
    rcases ht with ht | ht
    · subst t
      simpa using hDiff
    · subst t
      have hNeg : d ∣ -h := by simpa using hDiff
      simpa using hNeg
  have hrh : d ∣ r*h := by
    have h := dvd_mul_of_dvd_left hDiv r
    simpa [mul_comm] using h
  have htDiv : d ∣ t := by
    have hEq : (r*h+t)-r*h=t := by ring
    have h := dvd_sub hResidue hrh
    rw [hEq] at h
    exact h
  rcases ht with ht | ht
  · subst t
    simpa using htDiv
  · subst t
    have hNeg : d ∣ -1 := by simpa using htDiv
    simpa using hNeg


/-- Each distinguished factor cp-t or cq-t is also coprime to ch.
    Its residue modulo ch is c-t=rh+t, which is coprime to ch. -/
theorem opposite_sign_factor_coprime_to_modulus (r h j t d : Int)
    (ht : t = 1 ∨ t = -1)
    (hFactor : d ∣ (r*h+2*t)*(1+j*h)-t)
    (hModulus : d ∣ (r*h+2*t)*h) : d ∣ 1 := by
  let c : Int := r*h+2*t
  have hCorrection : d ∣ c*j*h := by
    have h := dvd_mul_of_dvd_left hModulus j
    simpa [c, mul_assoc, mul_comm, mul_left_comm] using h
  have hResidue : d ∣ r*h+t := by
    have h := dvd_sub hFactor hCorrection
    have hEq : c*(1+j*h)-t-c*j*h = r*h+t := by
      dsimp [c]
      ring
    rw [hEq] at h
    exact h
  exact common_divisor_of_residue_and_modulus r h t d ht hResidue (by
    simpa [c] using hModulus)


/-- Eliminating the Pell variables gives a quadratic polynomial identity
    for the power x itself. -/
theorem opposite_sign_closed_form (r h k t : Int)
    (ht : t = 1 ∨ t = -1) :
    let p : Int := 1 + k*h
    let q : Int := 1 + (k+1)*h
    let n : Int := r*p + 2*t*k
    let x : Int := n*q+t
    x = r + (2*k+1)*(r*h+t) + k*(k+1)*h*(r*h+2*t) := by
  rcases ht with ht | ht
  · subst t
    dsimp
    ring
  · subst t
    dsimp
    ring

end PrimeMutualCoprime50
