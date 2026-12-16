import Std

namespace AxisPencils92

/-- Integer positive part, used for a corner coordinate. -/
def pos (x : Int) : Int := max 0 x

 theorem pos_mono {x y : Int} (h : x ≤ y) : pos x ≤ pos y := by
  unfold pos
  omega

 theorem pos_eq_zero_of_nonpos {x : Int} (h : x ≤ 0) : pos x = 0 := by
  unfold pos
  omega

/-- The non-anchor coordinate of an artificial corner is monotone in the
    transferred long coordinate, for every positive long coefficient. -/
 theorem transfer_monotone (a b u t₁ t₂ : Int)
    (hb : 0 ≤ b) (ht : t₁ ≤ t₂) :
    pos (a*u + b*t₁) ≤ pos (a*u + b*t₂) := by
  apply pos_mono
  have hm := Int.mul_le_mul_of_nonneg_left ht hb
  omega

/-- Beyond the end of an axis ear, every nonnegative-short row of an
    artificial corner dominates the corresponding row of q_R. -/
 theorem beyond_positive (a b R u v : Int)
    (hb : 1 ≤ b) (ha : b*R ≤ a) (hu : 0 ≤ u) :
    pos (R*u + v) ≤ pos (a*u + b*v) := by
  have hm := Int.mul_le_mul_of_nonneg_right ha hu
  have he : b*R*u + b*v = b*(R*u+v) := by
    rw [Int.mul_add, Int.mul_assoc]
  by_cases hp : R*u+v ≤ 0
  · rw [pos_eq_zero_of_nonpos hp]
    unfold pos
    omega
  · have hh : 0 ≤ R*u+v := by omega
    have hb' := Int.mul_le_mul_of_nonneg_right hb hh
    apply pos_mono
    simp only [Int.one_mul] at hb'
    omega

/-- A negative-short row whose evaluation at q_R is nonpositive
    stays nonpositive on all slopes at or beyond R. -/
 theorem beyond_negative (a b R u v : Int)
    (hb : 0 ≤ b) (ha : b*R ≤ a) (hu : u ≤ 0)
    (hR : R*u+v ≤ 0) : pos (a*u+b*v) = 0 := by
  have hm : a*u ≤ b*R*u := Int.mul_le_mul_of_nonpos_right ha hu
  have he : b*R*u+b*v = b*(R*u+v) := by
    rw [Int.mul_add, Int.mul_assoc]
  have hn := Int.mul_le_mul_of_nonneg_left hR hb
  simp only [Int.mul_zero] at hn
  apply pos_eq_zero_of_nonpos
  omega

/-- The close-root numerator for v_i=t and v_j=C-t. -/
 theorem close_numerator (uᵢ uⱼ C t : Int) :
    uᵢ*(C-t)-uⱼ*t = uᵢ*C-(uᵢ+uⱼ)*t := by
  rw [Int.mul_sub, Int.add_mul]
  omega

/-- A nonzero long-transfer coefficient prevents proportionality to the
    pair-sum form, even after adding a common coefficient to all rows. -/
 theorem independent_pair_forms (bᵢ bⱼ x c : Int)
    (h : bᵢ ≠ bⱼ) : ¬ (bᵢ = x+c ∧ bⱼ = x+c) := by
  omega

/-- Product identity for the exact cross-multiplied five-point balance. -/
 theorem balance_product (h U V : Nat) :
    (h^3*U^4)*(h*V^4)^4 = (h^7*V^14)*(V^2*U^4) := by
  simp only [Nat.mul_pow, ← Nat.pow_mul, Nat.reduceMul]
  calc
    h^3*U^4*(h^4*V^16) = (h^3*h^4)*V^16*U^4 := by ac_rfl
    _ = h^7*(V^14*V^2)*U^4 := by rw [← Nat.pow_add, ← Nat.pow_add]
    _ = (h^7*V^14)*(V^2*U^4) := by ac_rfl

/-- If both scale bounds hold, their weighted product proves the
    21/5 exponent. We do not use rounded floating-point powers. -/
 theorem balance (h U V N : Nat) (hU : 0 < U) (hV : 0 < V)
    (hv : V ≤ h) (h1 : N*V^2 ≤ h^3*U^4) (h2 : N*U ≤ h*V^4) :
    N^5 ≤ h^21 := by
  have h2p : (N*U)^4 ≤ (h*V^4)^4 := Nat.pow_le_pow_left h2 4
  have hprod := Nat.mul_le_mul h1 h2p
  rw [balance_product] at hprod
  have he : N*V^2*(N*U)^4 = N^5*(V^2*U^4) := by
    rw [Nat.mul_pow]
    calc
      N*V^2*(N^4*U^4) = (N*N^4)*(V^2*U^4) := by ac_rfl
      _ = N^5*(V^2*U^4) := by rw [← Nat.pow_succ']
  rw [he] at hprod
  have hp : 0 < V^2*U^4 := Nat.mul_pos (Nat.pow_pos hV) (Nat.pow_pos hU)
  have hcancel := Nat.le_of_mul_le_mul_right hprod hp
  have hvp : V^14 ≤ h^14 := Nat.pow_le_pow_left hv 14
  calc
    N^5 ≤ h^7*V^14 := hcancel
    _ ≤ h^7*h^14 := Nat.mul_le_mul_left _ hvp
    _ = h^21 := by rw [← Nat.pow_add]

#print axioms pos_mono
#print axioms transfer_monotone
#print axioms beyond_positive
#print axioms beyond_negative
#print axioms close_numerator
#print axioms independent_pair_forms
#print axioms balance_product
#print axioms balance

end AxisPencils92
