import Std
set_option warningAsError true
namespace LocalizedMonodromy69

-- First-order jet coefficients of a finite composition of regular and defect maps.
def defects : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + defects bs

def increment (q c : Rat) : List Bool → Rat
  | [] => 0
  | b::bs => q + (if b then c else 0) + increment q c bs

theorem average_increment (q c : Rat) (w : List Bool) :
    increment q c w = (w.length : Rat)*q + (defects w : Rat)*c := by
  induction w with
  | nil => simp [increment, defects] <;> grind
  | cons b bs ih =>
    cases b <;> simp [increment, defects, ih, Rat.natCast_add] <;> grind

-- Denominator-free critical-ray polynomial and derivative identities.
theorem scaled_ray (C a eta B x u v vk r sigma k : Rat)
    (hC : C = k*B*x*u) (hD : a*eta = -(k+1)*B*u) :
    sigma*C+a*r*eta*(v*x)+B*(v*x)*u*vk =
      B*x*u*(v*vk-(k+1)*r*v+k*sigma) := by grind

theorem stable_derivative (a eta B u vk r k : Rat)
    (hD : a*eta = -(k+1)*B*u) :
    a*r*eta+(k+1)*B*u*vk = a*eta*(r-vk) := by grind

-- Real and imaginary components of a complex near-identity derivative.
theorem contraction_identity (b x y : Rat) :
    (1+b*x)*(1+b*x)+(b*y)*(b*y) = 1+2*b*x+b*b*(x*x+y*y) := by grind

-- Uniform negative real derivative and small positive step imply contraction.
theorem contraction_bound (b x y c : Rat) (hb : 0 < b) (_hc : 0 < c)
    (hx : x ≤ -c) (hs : b*(x*x+y*y) ≤ c) :
    (1+b*x)*(1+b*x)+(b*y)*(b*y) ≤ 1-b*c := by
  rw [contraction_identity]
  have h : b * (2*x+b*(x*x+y*y)) ≤ b*(-c) := by
    apply Rat.mul_le_mul_of_nonneg_left _ (Rat.le_of_lt hb)
    grind
  grind

#print axioms average_increment
#print axioms scaled_ray
#print axioms stable_derivative
#print axioms contraction_identity
#print axioms contraction_bound
end LocalizedMonodromy69
