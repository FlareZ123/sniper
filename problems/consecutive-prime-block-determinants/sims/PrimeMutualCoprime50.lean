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

end PrimeMutualCoprime50
