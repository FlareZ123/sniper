import Std

namespace MedialSpectralPalette36

-- The two variables are any restricted row multiplicities; cap is arbitrary.
theorem cappedDot (a b cap : Nat) :
    min a cap * min b cap <= cap * min a b := by
  rcases Nat.le_total a b with hab | hba
  · rw [Nat.min_eq_left hab, Nat.mul_comm cap a]
    exact Nat.mul_le_mul (Nat.min_le_left a cap) (Nat.min_le_right b cap)
  · rw [Nat.min_eq_right hba]
    exact Nat.mul_le_mul (Nat.min_le_right a cap) (Nat.min_le_left b cap)

-- If the sum of all off-diagonal agreement budgets is bounded by the
-- Gram lower bound, cancellation gives the scalar Plotkin inequality.
-- L,U,V are scaled agreement, distinct-pair cap, and diagonal allowance.
theorem plotkinCancel (m L U V : Nat) (hm : 0 < m)
    (h : m*m*L <= m*m*U + m*V) : m*L <= m*U+V := by
  have h' : m*(m*L) <= m*(m*U+V) := by
    simpa only [Nat.mul_add, Nat.mul_assoc] using h
  exact Nat.le_of_mul_le_mul_left h' hm

theorem plotkinGap (m L U V : Nat) (hm : 0 < m) (hLU : U <= L)
    (h : m*m*L <= m*m*U + m*V) : m*(L-U) <= V := by
  have hc := plotkinCancel m L U V hm h
  have he : m*L = m*U+m*(L-U) := by
    rw [<- Nat.mul_add, Nat.add_sub_of_le hLU]
  omega

-- Tail-eigenvalue scalar estimate, in common-denominator natural units.
-- Positivity and the covariance spectral decomposition are analytic inputs.
theorem tailSquareBound (xs : List Nat) (cap : Nat)
    (h : forall x, x ∈ xs -> x <= cap) :
    (xs.map (fun x => x*x)).sum <= cap*xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    have hp : a*a <= cap*a := Nat.mul_le_mul_right a ha
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

-- The exact endpoint is x0=4573/2000, D0=x0^2.
def a : Nat := 4573
def b : Nat := 2000
def c : Nat := a*b + 4*b*b - a*a

theorem x_above_two : 2*b < a := by decide +kernel
theorem heavy_mass_positive : a*a < a*b+4*b*b := by decide +kernel
theorem d0_exact : a*a = 20912329 ∧ b*b = 4000000 := by decide +kernel
-- [4/x0^2*(1-x0+4/x0)]^2 > 1-2/x0, denominator-cleared.
theorem strict_charge_gap : 16*b*b*c*c > (a-2*b)*a^5 := by decide +kernel

theorem exact_margin : 16*b*b*c*c - (a-2*b)*a^5 = 1197387613429384711 := by
  decide +kernel

#print axioms cappedDot
#print axioms plotkinCancel
#print axioms plotkinGap
#print axioms tailSquareBound
#print axioms x_above_two
#print axioms heavy_mass_positive
#print axioms d0_exact
#print axioms strict_charge_gap
#print axioms exact_margin

end MedialSpectralPalette36
