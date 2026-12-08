import Std
open Lean.Grind
namespace WeightedCovariance19
variable {R : Type} [CommRing R]

/-- An equality on a cyclic ideal transports to any smaller principal ideal. -/
theorem transport (p a b k : R) (h : p * a = p * b) :
    (p*k)*a = (p*k)*b := by
  calc
    (p*k)*a = (p*a)*k := by grind
    _ = (p*b)*k := by rw [h]
    _ = (p*k)*b := by grind

/-- Cancellation is only of units, not of the history numerator. -/
theorem weighted_inverse (p z w iz iw : R)
    (hz : z*iz=1) (hw : w*iw=1) (h : p*z=p*w) : p*iz=p*iw := by
  calc
    p*iz = (p*w)*(iz*iw) := by grind
    _ = (p*z)*(iz*iw) := by rw [h]
    _ = p*iw := by grind

/-- Division by a normalizer on a cyclic ideal preserves its generators:
    if h generates pR and z*h'=h, then h' also generates pR. -/
theorem generator_after_division (p h h' z t : R)
    (hp : p=h*t) (hd : z*h'=h) : p=h'*(z*t) := by grind

/-- If two normalized continuations agree, multiplication back gives a weighted
    equality of the two intervening normalizers; no numerator cancellation. -/
theorem recover_weighted (p c z w : R) (hz : z*c=p) (hw : w*c=p) :
    p*z=p*w := by
  calc
    p*z = (w*c)*z := by rw [hw]
    _ = (z*c)*w := by grind
    _ = p*w := by rw [hz]

/-- A perturbation annihilated by the ideal numerator does not change any
    birth product whose prefix contains that ideal. -/
theorem numerator_step (na nt p k a w : R)
    (hn : na=nt) (hp : nt=p*k) (h : p*a=p*w) : na*a=nt*w := by
  rw [hn,hp]
  exact transport p a w k h

/-- The weighted normalizer acts exactly like the rank scalar on every
    coefficient of the reachable principal ideal. -/
theorem ideal_scalar (p z l r : R) (h : p*z=p*l) :
    z*(p*r)=l*(p*r) := by
  have h' := transport p z l r h
  calc
    z*(p*r) = (p*r)*z := by grind
    _ = (p*r)*l := h'
    _ = l*(p*r) := by grind

/-- The rank scalar's inverse really is the inverse normalizer on the
    whole weighted cyclic ideal, even if the normalizer is not a unit. -/
theorem intrinsic_unit (p z l il r : R) (h : p*z=p*l) (hu : l*il=1) :
    z*(il*(p*r))=p*r ∧ il*(z*(p*r))=p*r := by
  have h' := ideal_scalar p z l r h
  grind

def prodR : List R → R
  | [] => 1
  | a::xs => a * prodR xs

def sumR : List R → R
  | [] => 0
  | a::xs => a + sumR xs

inductive PairEq (p : R) : List R → List R → Prop
  | nil : PairEq p [] []
  | cons {a b : R} {xs ys : List R} :
      p*a=p*b → PairEq p xs ys → PairEq p (a::xs) (b::ys)

/-- Weighted equality telescopes through a product (history denominators). -/
theorem weighted_product (p : R) {xs ys : List R} (h : PairEq p xs ys) :
    p*prodR xs=p*prodR ys := by
  induction h with
  | nil => rfl
  | @cons a b xs ys hxy hrest ih =>
    simp only [prodR]
    calc
      p*(a*prodR xs) = (p*a)*prodR xs := by grind
      _ = (p*b)*prodR xs := by rw [hxy]
      _ = (p*prodR xs)*b := by grind
      _ = (p*prodR ys)*b := by rw [ih]
      _ = p*(b*prodR ys) := by grind

/-- Weighted equality is closed under finite sums (ideal inversion). -/
theorem weighted_sum (p : R) {xs ys : List R} (h : PairEq p xs ys) :
    p*sumR xs=p*sumR ys := by
  induction h with
  | nil => rfl
  | @cons a b xs ys hxy hrest ih =>
    simp only [sumR]
    grind

/-- A common survivor probability with common positive numerator forces the
    intervening normalizers to agree, by cross multiplication. -/
theorem common_numerator_cancel (a z w : Rat) (ha : a>0)
    (hz : z>0) (hw : w>0) (h : a/z=a/w) : z=w := by
  have ez := Rat.div_mul_cancel (a := a) (b := z) (by grind : z ≠ 0)
  have ew := Rat.div_mul_cancel (a := a) (b := w) (by grind : w ≠ 0)
  grind

/-- Twin/isolated comparison after the other deletion terms cancel. -/
theorem clone_cancel (z s u v : R) (h : z+s+u=z+z+v) (hu : u=v) : s=z := by grind

-- Exact zero-divisor obstructions. BitVec arithmetic is modulo 2^2.
theorem mod4_weighted_not_global :
    (2 : BitVec 2) * 3 = 2*1 ∧ (3 : BitVec 2) ≠ 1 ∧
    (2 : BitVec 2) * 2 = 0 ∧ (2 : BitVec 2) ≠ 0 := by decide

#print axioms transport
#print axioms weighted_inverse
#print axioms generator_after_division
#print axioms recover_weighted
#print axioms numerator_step
#print axioms ideal_scalar
#print axioms intrinsic_unit
#print axioms weighted_product
#print axioms weighted_sum
#print axioms common_numerator_cancel
#print axioms clone_cancel
#print axioms mod4_weighted_not_global
end WeightedCovariance19

namespace NoncommIntrinsic19
variable {R : Type} [Lean.Grind.Ring R]
open Lean.Grind.Semiring

/-- Observable right annihilation transports along canonical ideal factors. -/
theorem right_transport (a w h u : R) (he : a*h=w*h) :
    a*(h*u)=w*(h*u) := by
  rw [← mul_assoc, he, mul_assoc]

/-- Commutation with a two-sided unit implies commutation with its inverse. -/
theorem commute_inverse (h l il : R) (hl : h*l=l*h)
    (hr : l*il=1) (hs : il*l=1) : h*il=il*h := by
  calc
    h*il = (il*l)*(h*il) := by rw [hs,one_mul]
    _ = il*((l*h)*il) := by simp only [mul_assoc]
    _ = il*((h*l)*il) := by rw [← hl]
    _ = il*(h*(l*il)) := by rw [mul_assoc h l il]
    _ = il*h := by rw [hr,mul_one]

/-- A possibly nonunit z is intrinsically invertible on hR whenever its
    action on the generator is canonical h*l, with l an invertible commuting scalar. -/
theorem intrinsic_right_inverse (z h l il r : R) (hz : z*h=h*l)
    (hl : h*l=l*h) (hr : l*il=1) (hs : il*l=1) :
    z*(il*(h*r))=h*r ∧ il*(z*(h*r))=h*r := by
  have hi := commute_inverse h l il hl hr hs
  constructor
  · calc
      z*(il*(h*r)) = z*((il*h)*r) := by rw [mul_assoc]
      _ = z*((h*il)*r) := by rw [← hi]
      _ = (z*h)*(il*r) := by simp only [mul_assoc]
      _ = (h*l)*(il*r) := by rw [hz]
      _ = h*((l*il)*r) := by simp only [mul_assoc]
      _ = h*r := by rw [hr,one_mul]
  · calc
      il*(z*(h*r)) = il*((z*h)*r) := by rw [mul_assoc]
      _ = il*((h*l)*r) := by rw [hz]
      _ = (il*h)*(l*r) := by simp only [mul_assoc]
      _ = (h*il)*(l*r) := by rw [← hi]
      _ = h*((il*l)*r) := by simp only [mul_assoc]
      _ = h*r := by rw [hs,one_mul]

/-- A single branch of the path-product ideal equals the canonical next
    principal right ideal, even if its generator is singular. -/
theorem branch_ideal (a h next l il : R) (ha : a*h=next*l)
    (hr : l*il=1) : ∀ x : R, (∃ r, x=(a*h)*r) ↔ (∃ r, x=next*r) := by
  intro x
  constructor
  · rintro ⟨r, hrx⟩
    exact ⟨l*r, by rw [hrx,ha,mul_assoc]⟩
  · rintro ⟨r, hrx⟩
    refine ⟨il*r, ?_⟩
    rw [hrx,ha,mul_assoc,← mul_assoc l il r,hr,one_mul]

/-- Recover the rank action after an intrinsically divided isolated diamond. -/
theorem recover_rank_action (z h l il : R) (hd : z*(h*il)=h)
    (hs : il*l=1) : z*h=h*l := by
  calc
    z*h = z*(h*(il*l)) := by rw [hs,mul_one]
    _ = (z*(h*il))*l := by simp only [mul_assoc]
    _ = h*l := by rw [hd]

#print axioms right_transport
#print axioms commute_inverse
#print axioms intrinsic_right_inverse
#print axioms branch_ideal
#print axioms recover_rank_action
end NoncommIntrinsic19
