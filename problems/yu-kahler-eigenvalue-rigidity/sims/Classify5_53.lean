import Std
open Lean.Grind
namespace YuClassify5_53
set_option warningAsError true
set_option maxHeartbeats 0

def disc {R : Type u} [CommRing R] (s p t r u v : R) : R :=
  12*s^3*v^2 - 4*s^2*p*u*v + s^2*t*u^2 - 4*s*r*u^2 + 12*u^3

def pencil {R : Type u} [CommRing R] (s p t r u d : R) : R :=
  disc (s+d) (p+d*s) (t+d*p) (r+d*t) (u+d*r) (d*u)

theorem pencil_at_minus_sum {R : Type u} [CommRing R] (s p t r u : R) :
  pencil s p t r u (-s) = 12*(u-s*r)^3 := by
  unfold pencil disc
  grind

theorem pencil_factor {R : Type u} [CommRing R] (s p t r d : R) :
  pencil s p t r (s*r) d = r^2*(d+s)^3 *
    ((p+8*s^2)*d^2 - 3*(p*s+t)*d + 8*r+s*t) := by
  unfold pencil disc
  grind

theorem product_poly {R : Type u} [CommRing R] (s z : R) :
  z^5-s*z^4-8*s^2*z^3-8*s^3*z^2-s^4*z+s^5 =
    (z+s)^3*(z^2-4*s*z+s^2) := by grind

-- Coefficient obstruction after the exact determinant identity. We take
-- polynomial coefficient vanishing as an explicit algebraic premise.
theorem normalized_coefficients {R : Type u} [Field R]
    (s p t r u : R) (hu : u ≠ 0)
    (h3 : (3:R) ≠ 0) (h8 : (8:R) ≠ 0) (h12 : (12:R) ≠ 0)
    (h0 : pencil s p t r u (-s) = 0)
    (h2 : p+8*s^2=0) (h1 : -3*(p*s+t)=0) (hc : 8*r+s*t=0) :
    s ≠ 0 ∧ p = -8*s^2 ∧ t = 8*s^3 ∧ r = -s^4 ∧ u = -s^5 := by
  have h := pencil_at_minus_sum s p t r u
  rw [h0] at h
  have hsr : u=s*r := by grind
  have hs : s ≠ 0 := by grind
  have hp : p = -8*s^2 := by grind
  have ht : t = 8*s^3 := by grind
  have hr : r = -s^4 := by
    have he : 8*(r+s^4)=0 := by grind
    grind
  have hup : u = -s^5 := by grind
  exact ⟨hs,hp,ht,hr,hup⟩

-- Fully algebraic necessary conditions using three generic sample values
-- of the factored quadratic; callers obtain coefficient vanishing by
-- the infinite-field polynomial identity, not from numerical fitting.
theorem exceptional_coeffs_sufficient {R : Type u} [CommRing R] (s d : R) :
  pencil s (-8*s^2) (8*s^3) (-s^4) (-s^5) d = 0 := by
  unfold pencil disc
  grind

theorem root_pair_factor {R : Type u} [CommRing R] (s z h : R) (hh : h*h=3) :
  (z+s)^3*(z^2-4*s*z+s^2) =
    (z+s)^3*(z-(2+h)*s)*(z-(2-h)*s) := by grind

#print axioms pencil_at_minus_sum
#print axioms pencil_factor
#print axioms product_poly
#print axioms normalized_coefficients
#print axioms exceptional_coeffs_sufficient
#print axioms root_pair_factor
-- Two singleton groups and one odd repeated-ratio group: only the
-- length-three middle string can be identically singular. Its two
-- endpoint divisibility conditions are equivalent to the exceptional locus.
theorem singleton_endpoint_conditions {R : Type u} [CommRing R]
    (a b : R) :
    let h := 2*a*b+a+b+2
    (h = -(a+b+4) ↔ 2*(a*b+a+b+3)=0) ∧
    (h = -4*a*b-a-b ↔ 2*(3*a*b+a+b+1)=0) := by
  dsimp
  constructor <;> constructor <;> intro hh <;> grind

theorem singleton_locus {R : Type u} [Field R] (a b : R) (h2 : (2:R) ≠ 0) :
    (2*(a*b+a+b+3)=0 ∧ 2*(3*a*b+a+b+1)=0) ↔
    (a*b=1 ∧ a+b = -4) := by
  constructor
  · intro h
    have h1 : a*b+a+b+3=0 := by grind
    have h3 : 3*a*b+a+b+1=0 := by grind
    have h4 : 2*(a*b-1)=0 := by grind
    have h5 : a*b=1 := by grind
    exact ⟨h5,by grind⟩
  · intro h
    constructor <;> grind

theorem last_short_string_det {R : Type u} [CommRing R] (a b d : R)
    (hs : a+b = -4) (hp : a*b=1) :
    -4*((a*b+a+b)*d^2+((a+b+1)*(a*b+a+b)-3*a*b)*d+(a+b+1)*a*b)
      = 12*(d-1)^2 := by grind

#print axioms singleton_endpoint_conditions
#print axioms singleton_locus
#print axioms last_short_string_det
end YuClassify5_53
