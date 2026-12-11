import Lean
namespace EqualDisplacementSigned115

-- The integer obstruction, after clearing denominators in the analytic bound.
-- u = t^2, w = |R|, e = 6D + 5t^2 + 1.
theorem signed_lattice_gap (u w e v : Int) (hu : 4 ≤ u)
    (hw : 50*u ≤ w)
    (hv : v = 2*w*(u-1) ∨ v = -(2*w*(u-1)))
    (hl : -(72*u^2) ≤ w^2*e+v)
    (hh : w^2*e+v ≤ 72*u^2) : False := by
  have hw0 : 0 ≤ w := by omega
  have hu0 : 0 ≤ u := by omega
  have hw2 : 0 ≤ w^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_nonneg hw0 hw0
  have h1 := Int.mul_le_mul_of_nonneg_right hw (show 0 ≤ 2*(u-1) by omega)
  have h2 := Int.mul_pos (show 0 < u by omega) (show 0 < 28*u-100 by omega)
  have hbig : 72*u^2 < 2*w*(u-1) := by grind
  have h3 := Int.mul_le_mul_of_nonneg_right hw hw0
  have h4 := Int.mul_le_mul_of_nonneg_right hw hu0
  have h5 : 0 < u*u := Int.mul_pos (by omega) (by omega)
  have hsmall : 2*w*(u-1)+72*u^2 < w^2 := by grind
  have hvl : -(2*w*(u-1)) ≤ v := by rcases hv with h|h <;> grind
  have hvh : v ≤ 2*w*(u-1) := by rcases hv with h|h <;> grind
  by_cases he : e = 0
  · rcases hv with h|h <;> grind
  · by_cases hep : 0 < e
    · have h6 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ e by omega) hw2
      grind
    · have h6 := Int.mul_le_mul_of_nonneg_left (show e ≤ -1 by omega) hw2
      grind

-- This signed statement directly matches both unbounded real branches.
theorem signed_center_obstruction (t R D : Int) (ht : 2 ≤ t)
    (hR : 50*t^2 ≤ R ∨ R ≤ -(50*t^2))
    (hl : -(72*t^4) ≤ R^2*(6*D+5*t^2+1)+2*R*(t^2-1))
    (hh : R^2*(6*D+5*t^2+1)+2*R*(t^2-1) ≤ 72*t^4) : False := by
  have hts : 4 ≤ t^2 := by
    have h := Int.mul_nonneg (show 0 ≤ t-2 by omega) (show 0 ≤ t+2 by omega)
    grind
  rcases hR with hRp|hRn
  · apply signed_lattice_gap (t^2) R (6*D+5*t^2+1) (2*R*(t^2-1)) hts hRp (Or.inl rfl)
    · grind
    · grind
  · apply signed_lattice_gap (t^2) (-R) (6*D+5*t^2+1) (2*R*(t^2-1)) hts (by omega) (Or.inr (by grind))
    · grind
    · grind

-- The centered quadratic identity holds without any sign assumption.
theorem signed_center_identity (N K R D : Int) (hR : R=N-K+1)
    (hD : D=N*K-R^2) : N^2+K^2=3*R^2-2*R+1+2*D := by grind

theorem sign_independent_constant (t : Int) :
    3*(t^2-1)-2*((2*t)^2-1)=-(5*t^2+1) := by grind

#print axioms signed_lattice_gap
#print axioms signed_center_obstruction
#print axioms signed_center_identity
#print axioms sign_independent_constant
end EqualDisplacementSigned115
