import Std
open Lean.Grind Std
namespace CollarThreshold42
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

private theorem sq (x : R) : 0 ≤ x*x := by
  simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := x))

-- The exact scalar estimate underlying the collar counterexample.
theorem corner_bound (C l g : R) (hC : 0 ≤ C)
    (hl0 : -2 ≤ l) (hl1 : l ≤ 2) (hg0 : 0 ≤ g) (hg1 : g ≤ 4)
    (hh0 : 0 ≤ C*l*(g*g)+g) (hh1 : C*l*(g*g)+g ≤ 4) :
    C*(l*g)*(l*g) ≤ 8 := by
  have ht0 : -4 ≤ C*l*(g*g) := by grind
  have ht1 : C*l*(g*g) ≤ 4 := by grind
  by_cases hl : 0 ≤ l
  · have hp : 0 ≤ C*l*(g*g) := by
      exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hC hl) (sq g)
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right hl1 hp
    have heq : (C*l*(g*g))*l = C*(l*g)*(l*g) := by grind
    rw [← heq]
    grind
  · have hln : 0 ≤ -l := by grind
    have hpn : 0 ≤ -(C*l*(g*g)) := by
      have he : -(C*l*(g*g)) = C*(-l)*(g*g) := by grind
      rw [he]
      exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hC hln) (sq g)
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right (show -l ≤ 2 by grind) hpn
    have heq : (-(C*l*(g*g)))*(-l) = C*(l*g)*(l*g) := by grind
    rw [← heq]
    grind

-- Two opposite-corner estimates control both diagonal coefficients.
theorem opposite_coefficient_bound (C A B : R) (hC : 0 ≤ C)
    (hp : C*(A+B)*(A+B) ≤ 8) (hm : C*(A-B)*(A-B) ≤ 8) :
    C*(A*A+B*B) ≤ 8 := by
  have hsum : C*((A+B)*(A+B)+(A-B)*(A-B)) ≤ 16 := by
    have h1 := OrderedRing.mul_le_mul_of_nonneg_left hp hC
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hm hC
    grind
  have hid : (A+B)*(A+B)+(A-B)*(A-B)=2*(A*A+B*B) := by grind
  rw [hid] at hsum
  have h2 : 0 ≤ 2 := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hsum (show 0 ≤ (1/2:R) by grind)
  have heq : (1/2:R)*(C*(2*(A*A+B*B)))=C*(A*A+B*B) := by grind
  rw [heq] at hmul
  grind

-- A unit direction cannot have a positive projection larger than the scalar bound.
theorem unit_projection_bound (C a b A B : R)
    (hC : 0 ≤ C) (hu : a*a+b*b=1)
    (hAB : C*(A*A+B*B) ≤ 8) :
    C*(a*A+b*B)*(a*A+b*B) ≤ 8 := by
  have hcross := sq (a*B-b*A)
  have hid : (a*A+b*B)*(a*A+b*B)+(a*B-b*A)*(a*B-b*A)=
      (a*a+b*b)*(A*A+B*B) := by grind
  rw [hu] at hid
  have hle : (a*A+b*B)*(a*A+b*B) ≤ A*A+B*B := by grind
  have hmul : C*((a*A+b*B)*(a*A+b*B)) ≤ C*(A*A+B*B) :=
    OrderedRing.mul_le_mul_of_nonneg_left hle hC
  have hmul' : C*(a*A+b*B)*(a*A+b*B) ≤ C*(A*A+B*B) := by grind
  exact le_trans hmul' hAB

theorem threshold_contradiction (C a b A B : R)
    (hC : 0 ≤ C) (hthreshold : 800000000/15389929 < C)
    (hu : a*a+b*b=1)
    (hp : C*(A+B)*(A+B) ≤ 8) (hm : C*(A-B)*(A-B) ≤ 8)
    (hlower : 3923/10000 ≤ a*A+b*B) : False := by
  have hab := opposite_coefficient_bound C A B hC hp hm
  have hproj := unit_projection_bound C a b A B hC hu hab
  have hsq : (3923/10000:R)*(3923/10000:R) ≤ (a*A+b*B)*(a*A+b*B) := by
    have hp := sq (a*A+b*B-3923/10000)
    have hn := sq (a*A+b*B+3923/10000)
    grind
  have hfinal := OrderedRing.mul_le_mul_of_nonneg_left hsq hC
  have hfinal' : C*(15389929/100000000:R) ≤ C*((a*A+b*B)*(a*A+b*B)) := by grind
  have hproj' : C*((a*A+b*B)*(a*A+b*B)) ≤ 8 := by grind
  have hnum : C*(15389929/100000000:R) ≤ 8 := le_trans hfinal' hproj'
  have hpos : 0 < (15389929/100000000:R) := by grind
  have hstrict := OrderedRing.mul_lt_mul_of_pos_right hthreshold hpos
  have heq : (800000000/15389929:R)*(15389929/100000000:R)=8 := by grind
  rw [heq] at hstrict
  exact (not_lt_of_ge hnum) hstrict

#print axioms corner_bound
#print axioms opposite_coefficient_bound
#print axioms unit_projection_bound
#print axioms threshold_contradiction
end CollarThreshold42
