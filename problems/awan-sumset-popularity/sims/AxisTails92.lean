import Std

namespace AxisTails92

/-- The factor 3*[X^3Y]-2*[X^2Y^2] of (aX+bY)^4. -/
def mixed (a b : Int) : Int := 12*a*a*b*(a-b)

def witness (E C D : Int) : Int :=
  mixed (-4) (-3) - E*mixed (-3) (-3) + C*mixed 4 4 - D*mixed 5 4

theorem witness_000 : witness 0 0 0 = 576 := by decide
theorem witness_010 : witness 0 1 0 = 576 := by decide
theorem witness_011 : witness 0 1 1 = -624 := by decide
theorem witness_100 : witness 1 0 0 = 576 := by decide
theorem witness_110 : witness 1 1 0 = 576 := by decide
theorem witness_111 : witness 1 1 1 = -624 := by decide

/-- Uniform nonzero coefficient witness for all allowed sign masks. -/
theorem witness_nonzero (E C D : Int)
    (hE : E = 0 ∨ E = 1) (hC : C = 0 ∨ C = 1)
    (hD : D = 0 ∨ D = 1) (hDC : D ≤ C) : witness E C D ≠ 0 := by
  rcases hE with rfl | rfl <;> rcases hC with rfl | rfl <;>
    rcases hD with rfl | rfl <;> first | decide | omega

private theorem tail_bound (L T M : Nat) (hT : 1 ≤ T) (hM : M ≤ L) :
    L + M*T ≤ 2*L*T := by
  have h1 := Nat.mul_le_mul_right L hT
  have h2 := Nat.mul_le_mul_right T hM
  simp only [Nat.one_mul] at h1
  rw [Nat.mul_comm T L] at h1
  rw [Nat.mul_assoc, Nat.two_mul]
  omega

/-- ab K_M^3 K_m f^2 ≤ 8 T^2, after clearing denominators,
    a=m/L, b=M/L, K_x=1+xT, f=1/(1+aT). -/
theorem general_four_narrow (L T m M : Nat) (hT : 1 ≤ T) (hM : M ≤ L) :
    m*M*(L+M*T)^3 ≤ 8*T^2*L^4*(L+m*T) := by
  have ht := Nat.pow_le_pow_left (tail_bound L T M hT hM) 3
  have h1 := Nat.mul_le_mul_left (m*M) ht
  have h2 : m*M*T ≤ L*(L+m*T) := by
    have ha := Nat.mul_le_mul_left (m*T) hM
    have hb := Nat.mul_le_mul_left L (Nat.le_add_left (m*T) L)
    calc
      m*M*T = (m*T)*M := by ac_rfl
      _ ≤ (m*T)*L := ha
      _ = L*(m*T) := by ac_rfl
      _ ≤ L*(L+m*T) := hb
  have hc := Nat.mul_le_mul_left (8*T^2*L^3) h2
  calc
    m*M*(L+M*T)^3 ≤ m*M*(2*L*T)^3 := h1
    _ = (8*T^2*L^3)*(m*M*T) := by
      simp only [Nat.mul_pow, Nat.reducePow, Nat.pow_succ]; ac_rfl
    _ ≤ (8*T^2*L^3)*(L*(L+m*T)) := hc
    _ = 8*T^2*L^4*(L+m*T) := by simp only [Nat.pow_succ]; ac_rfl

/-- ab K_M^3 K_m f/T ≤ 8 T^2, with denominators cleared. -/
theorem opposite_sign_margin (L T m M : Nat) (hT : 1 ≤ T)
    (hm : m ≤ L) (hM : M ≤ L) :
    m*M*(L+M*T)^3 ≤ 8*T^3*L^5 := by
  have ht := Nat.pow_le_pow_left (tail_bound L T M hT hM) 3
  have h1 := Nat.mul_le_mul (Nat.mul_le_mul hm hM) ht
  calc
    m*M*(L+M*T)^3 ≤ (L*L)*(2*L*T)^3 := h1
    _ = 8*T^3*L^5 := by simp only [Nat.mul_pow, Nat.reducePow, Nat.pow_succ]; ac_rfl

/-- ab K_M^2 f^2 ≤ 4 T, the doubly pinned localized count. -/
theorem doubly_pinned (L T m M : Nat) (hT : 1 ≤ T) (hM : M ≤ L) :
    m*M*(L+M*T)^2 ≤ 4*T*L^2*(L+m*T)^2 := by
  have ht := Nat.pow_le_pow_left (tail_bound L T M hT hM) 2
  have h1 := Nat.mul_le_mul (Nat.mul_le_mul_left m hM) ht
  have h2 : m*T*L ≤ (L+m*T)^2 := by
    have hp := Nat.mul_le_mul (Nat.le_add_left (m*T) L) (Nat.le_add_right L (m*T))
    simpa only [Nat.pow_succ, Nat.pow_one, Nat.pow_zero, Nat.one_mul] using hp
  have hc := Nat.mul_le_mul_left (4*T*L^2) h2
  calc
    m*M*(L+M*T)^2 ≤ m*L*(2*L*T)^2 := h1
    _ = (4*T*L^2)*(m*T*L) := by simp only [Nat.mul_pow, Nat.reducePow, Nat.pow_succ]; ac_rfl
    _ ≤ 4*T*L^2*(L+m*T)^2 := hc

#print axioms witness_nonzero
#print axioms general_four_narrow
#print axioms opposite_sign_margin
#print axioms doubly_pinned
end AxisTails92
