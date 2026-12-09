import Lean
open Lean.Grind

namespace WeylTrace23

variable {R : Type} [Ring R]
def comm (a b : R) : R := a*b-b*a
def jordan (a b : R) : R := a*b+b*a

theorem anti_power_zero (h x : R) (hx : x*h = -(h*x)) (r : Nat) :
    jordan x (h*x^r) = 0 := by
  have he : x * x^r = x^r * x := by
    induction r with
    | zero => simp [Semiring.pow_zero, Semiring.one_mul, Semiring.mul_one]
    | succ r ih => rw [Semiring.pow_succ, ← Semiring.mul_assoc, ih]
  unfold jordan
  rw [← Semiring.mul_assoc x h (x^r), hx, Ring.neg_mul, Semiring.mul_assoc h x (x^r), he, ← Semiring.mul_assoc]
  grind

theorem polarized_zero (h x z : R) (hx : x*h = -(h*x)) (hz : z*h = -(h*z)) :
    jordan x (h*z) + jordan z (h*x) = 0 := by
  simp only [jordan, ← Semiring.mul_assoc, hx, hz, Ring.neg_mul]
  grind

theorem fresh_commutator (b v u : R) (h : comm v u = 1) (hb : b*u = u*b) :
    comm (b*v) u = b := by
  have he : v*u = u*v+1 := by unfold comm at h; grind
  simp only [comm, Semiring.mul_assoc, he, Semiring.left_distrib, Semiring.mul_one]
  rw [← Semiring.mul_assoc b u v, hb, Semiring.mul_assoc]
  grind

theorem scale_commutator (y u c h : R) (hc : c*u = u*c) (hh : c*h = 1) :
    comm (y*c) u*h = comm y u := by
  have hl : (y*c)*u=(y*u)*c := by rw [Semiring.mul_assoc, hc, ← Semiring.mul_assoc]
  unfold comm
  rw [hl, ← Semiring.mul_assoc u y c]
  simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Ring.neg_mul, Semiring.mul_assoc, hh, Semiring.mul_one]

theorem quaternion_conj_numerator (u i y alpha : R)
    (hi : i*i = alpha) (hui : u*i = i*u) (hyi : y*i = i*y)
    (hau : alpha*u = u*alpha) (_hay : alpha*y = y*alpha) :
    (u+i)*(i*y)*(u-i) = i*(u*y*u-alpha*y)+alpha*(y*u-u*y) := by
  have h1 : u*(i*y)*u=i*(u*y*u) := by
    rw [← Semiring.mul_assoc u i y, hui, Semiring.mul_assoc, Semiring.mul_assoc, Semiring.mul_assoc]
  have h2 : u*(i*y)*i=alpha*(u*y) := by
    calc
      u*(i*y)*i = u*(i*(y*i)) := by simp only [Semiring.mul_assoc]
      _ = u*(i*(i*y)) := by rw [hyi]
      _ = u*(alpha*y) := by rw [← Semiring.mul_assoc i i y, hi]
      _ = alpha*(u*y) := by rw [← Semiring.mul_assoc, ← hau, Semiring.mul_assoc]
  have h3 : i*(i*y)*u=alpha*(y*u) := by rw [← Semiring.mul_assoc i i y, hi, Semiring.mul_assoc]
  have h4 : i*(i*y)*i=i*(alpha*y) := by
    calc
      i*(i*y)*i = i*(i*(y*i)) := by simp only [Semiring.mul_assoc]
      _ = i*(i*(i*y)) := by rw [hyi]
      _ = i*(alpha*y) := by rw [← Semiring.mul_assoc i i y, hi]
  simp only [Ring.sub_eq_add_neg, Semiring.left_distrib, Semiring.right_distrib, Ring.mul_neg]
  rw [h1,h2,h3,h4]
  grind

theorem quaternion_square_partner (i j beta : R) (hij : j*i = -(i*j)) (hj : j*j = beta) :
    j*(i*j) = -(i*beta) := by
  rw [← Semiring.mul_assoc, hij, Ring.neg_mul, Semiring.mul_assoc, hj]

variable {V : Type} [IntModule V]

theorem quartic_cancel (a b c d : V) :
    -(a+b)+(b+c)-(c+d)+(d+a)=0 := by grind

theorem cyclic_kill (x y z : V) (h1 : -x+y-z=0) (h2 : -y+z-x=0)
    (h2torsion : ∀ t : V, t+t=0 → t=0) : x=0 := by
  apply h2torsion
  grind

theorem four_point (p12 p13 p23 p1r p2r p3r : V)
    (h2 : p2r+p13=p1r+p23) (h3 : p3r+p12=p1r+p23)
    (v1 : V) (hv1 : v1+v1=p12+p13-p23) :
    p2r=(p12-v1)+(p1r-v1) ∧ p3r=(p13-v1)+(p1r-v1) := by grind

theorem opposite_residual (p vk vi r : V) (h : p=vi+vk+r) (shift : V)
    (l : V) (hl : l=r+vk-shift) : p=vi+shift+l := by grind

theorem diagonal_residual (p vab vba vj h : V) (h1 : p=vab+vj)
    (h2 : -h+p=vj-vba) : h=vab+vba := by grind

#print axioms anti_power_zero
#print axioms polarized_zero
#print axioms fresh_commutator
#print axioms scale_commutator
#print axioms quaternion_conj_numerator
#print axioms quaternion_square_partner
#print axioms quartic_cancel
#print axioms cyclic_kill
#print axioms four_point
#print axioms opposite_residual
#print axioms diagonal_residual
end WeylTrace23
