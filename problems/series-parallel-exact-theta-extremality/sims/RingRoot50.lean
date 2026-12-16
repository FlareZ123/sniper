import Ring50
open Lean.Grind Std
namespace Ring50
variable {F : Type u} [Field F]

theorem ring_zero_iff (w : F) (n m : Nat) (hw : w ≠ 0)
    (ht : 1-((w-1)/w)^n ≠ 0) :
    ringPoly w n m = 0 ↔ (ratio w (((w-1)/w)^n))^m + w = 0 := by
  let t := ((w-1)/w)^n
  let a := w*(w^n+w*(w-1)^n)
  let b := -(w^n-(w-1)^n)
  have hp : w^n ≠ 0 := fun h => hw (Field.of_pow_eq_zero w n h)
  have hdiv : ∀ j : Nat, ((w-1)/w)^j = (w-1)^j / w^j := by
    intro j
    induction j with
    | zero => simp [Semiring.pow_zero,Field.inv_one,Field.div_eq_mul_inv,Semiring.mul_one]
    | succ j ih => rw [Semiring.pow_succ, ih, Semiring.pow_succ, Semiring.pow_succ]; grind
  have htw : t*w^n = (w-1)^n := by
    dsimp [t]; rw [hdiv n, Field.div_mul_cancel hp]
  have hb : b = -(w^n)*(1-t) := by dsimp [b]; grind
  have hbn : b ≠ 0 := by
    rw [hb]
    exact mul_ne_zero' (by intro h; apply hp; grind) ht
  have hr : ratio w t * b = a := by
    have hd := Field.div_mul_cancel (x := -w*(1+w*t)) ht
    unfold ratio
    dsimp [a]
    rw [hb]
    grind
  have hm : (ratio w t)^m*b^m = a^m := by
    induction m with
    | zero => simp [Semiring.pow_zero, Semiring.mul_one]
    | succ m ih => rw [Semiring.pow_succ, Semiring.pow_succ, Semiring.pow_succ]; grind
  have hbm : b^m ≠ 0 := fun h => hbn (Field.of_pow_eq_zero b m h)
  have hfact : ringPoly w n m = ((ratio w t)^m+w)*b^m := by
    rw [ring_formula]
    change a^m+w*b^m = _
    grind
  rw [hfact]
  constructor
  · intro h
    exact (Field.of_mul_eq_zero h).resolve_right hbm
  · intro h
    rw [h, Semiring.zero_mul]

#print axioms ring_zero_iff
end Ring50
