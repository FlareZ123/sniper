import Std
namespace BoostFibersCritic
variable {F : Type} [Lean.Grind.Field F]

def Z (D r s : F) : F := r*r+D*s*s
def dot (D a b r s : F) : F := a*r+D*b*s
def cross (a b r s : F) : F := a*s-b*r
def N (D x t r s : F) : F := x*x+D*t*t-Z D r s

theorem lagrange (D a b r s : F) :
    Z D a b * Z D r s = dot D a b r s ^ 2 + D*cross a b r s ^ 2 := by
  simp [Z,dot,cross]; grind

theorem norm_product (D a b c e : F) :
    N D (1+dot D a b c e) (cross a b c e) (a+c) (b+e) =
      (1-Z D a b)*(1-Z D c e) := by
  simp [N,Z,dot,cross]; grind

-- The exact inverse fiber in the scalar-one affine boost chart.
theorem affine_fiber (D x t r s a b c e L : F) (hL : L ≠ 0)
    (h1 : 1+dot D a b c e=L*x) (h2 : cross a b c e=L*t)
    (h3 : a+c=L*r) (h4 : b+e=L*s) :
    cross a b r s=t ∧ 1-Z D a b=L*(x-dot D a b r s) ∧ c=L*r-a ∧ e=L*s-b := by
  have hi := Lean.Grind.Field.mul_inv_cancel hL
  simp [Z,dot,cross] at *
  constructor <;> grind

theorem affine_fiber_converse (D x t r s a b L : F)
    (hc : cross a b r s=t) (hl : 1-Z D a b=L*(x-dot D a b r s)) :
    let c := L*r-a
    let e := L*s-b
    1+dot D a b c e=L*x ∧ cross a b c e=L*t ∧ a+c=L*r ∧ b+e=L*s := by
  simp [Z,dot,cross] at *; grind

theorem reconstruction (D r s d t : F) (hz : Z D r s ≠ 0) :
    let a := (Z D r s)⁻¹*(d*r+D*t*s)
    let b := (Z D r s)⁻¹*(d*s-t*r)
    dot D a b r s=d ∧ cross a b r s=t ∧ Z D a b*Z D r s=d*d+D*t*t := by
  have hi := Lean.Grind.Field.mul_inv_cancel hz
  have hd : dot D ((Z D r s)⁻¹*(d*r+D*t*s)) ((Z D r s)⁻¹*(d*s-t*r)) r s=d := by
    simp [dot,Z] at *; grind
  have hc : cross ((Z D r s)⁻¹*(d*r+D*t*s)) ((Z D r s)⁻¹*(d*s-t*r)) r s=t := by
    simp [cross,Z] at *; grind
  simp only [hd,hc,true_and]
  rw [lagrange,hd,hc]
  grind

theorem reconstruction_unique (D a b r s : F) (hz : Z D r s ≠ 0) :
    let d := dot D a b r s
    let t := cross a b r s
    a=(Z D r s)⁻¹*(d*r+D*t*s) ∧ b=(Z D r s)⁻¹*(d*s-t*r) := by
  have hi := Lean.Grind.Field.mul_inv_cancel hz
  simp [Z,dot,cross] at *; constructor <;> grind

theorem exact_spinor_fiber (D a b r s d t : F)
    (hd : dot D a b r s=d) (ht : cross a b r s=t) :
    Z D r s*(1-Z D a b)=Z D r s-D*t*t-d*d := by
  have H := lagrange D a b r s
  rw [hd,ht] at H
  grind

theorem excluded_parameters_disjoint (D x t r s : F) (hn : N D x t r s ≠ 0) :
    x*x ≠ Z D r s-D*t*t := by
  simp [N] at hn; grind

theorem null_direction (D r s a t k b : F) (hr : r ≠ 0) (hk : D*k*k= -1)
    (hs : s=k*r) (hb : b*r=k*a*r-t) :
    cross a b r s=t ∧ dot D a b r s= -D*k*t ∧ r*r*Z D a b=D*t*t-2*D*k*a*t*r := by
  have hi := Lean.Grind.Field.mul_inv_cancel hr
  simp [cross,dot,Z] at *
  have hb' : b=k*a-r⁻¹*t := by grind
  constructor <;> grind

open Lean.Grind Std
section Ordered
variable [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [OrderedRing F]

private theorem sq_nonneg' (x : F) : 0 ≤ x*x := by
  have H := OrderedRing.sq_nonneg (a:=x); grind
private theorem norm_nonneg (D r s : F) (hD : 0 < D) : 0 ≤ Z D r s := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ D by grind) (sq_nonneg' s)
  have h' := sq_nonneg' r
  unfold Z; grind

theorem physical_fiber_necessity (D a b r s t : F) (_hD : 0 < D) (hz : 0 < Z D r s)
    (ha : Z D a b < 1) (ht : cross a b r s=t) :
    0 < Z D r s-D*t*t := by
  have h := lagrange D a b r s
  rw [ht] at h
  have h' := OrderedRing.mul_lt_mul_of_pos_right ha hz
  have h'' := sq_nonneg' (dot D a b r s)
  grind

theorem physical_parameter_iff (D a b r s t d : F) (hz : 0 < Z D r s)
    (hd : dot D a b r s=d) (ht : cross a b r s=t) :
    Z D a b < 1 ↔ d*d < Z D r s-D*t*t := by
  have he := exact_spinor_fiber D a b r s d t hd ht
  constructor
  · intro h
    have H := OrderedRing.mul_pos (show 0 < Z D r s by grind) (show 0 < 1-Z D a b by grind)
    grind
  · intro h
    have H : 0 < Z D r s*(1-Z D a b) := by grind
    have hh := OrderedRing.mul_pos_iff.mp H
    grind

theorem positive_denominator (D x t r s a b : F) (_hD : 0 < D)
    (hx : 0 < x) (hN : 0 < N D x t r s) (hA : Z D a b < 1) (hZ : 0 < Z D r s)
    (ht : cross a b r s=t) : 0 < x-dot D a b r s := by
  have h := lagrange D a b r s
  rw [ht] at h
  have h' := OrderedRing.mul_lt_mul_of_pos_right hA hZ
  have hsq : dot D a b r s * dot D a b r s < x*x := by unfold N at hN; grind
  by_cases hn : 0 < x-dot D a b r s
  · exact hn
  · have hp : 0 ≤ dot D a b r s := by grind
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right (show x ≤ dot D a b r s by grind) hp
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show x ≤ dot D a b r s by grind) (show 0 ≤ x by grind)
    grind

end Ordered
#print axioms lagrange
#print axioms norm_product
#print axioms affine_fiber
#print axioms affine_fiber_converse
#print axioms reconstruction
#print axioms reconstruction_unique
#print axioms exact_spinor_fiber
#print axioms excluded_parameters_disjoint
#print axioms null_direction
#print axioms physical_fiber_necessity
#print axioms physical_parameter_iff
#print axioms positive_denominator
end BoostFibersCritic
