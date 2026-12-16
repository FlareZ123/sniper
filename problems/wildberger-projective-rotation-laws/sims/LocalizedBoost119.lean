import Std
namespace LocalizedBoost119
-- Modulo 8, 4xy(y-x)=0 is the sole nonlinear obstruction in the
-- multiplicativity calculation for the level-2 character.
theorem parity8 : ∀ x y : Fin 8, 4 * x * y * (y - x) = 0 := by decide

theorem odd_square8 : ∀ a : Fin 8, a.val % 2 = 1 → a*a=1 := by decide

theorem char_product8 : ∀ x y u v : Fin 8,
  x+u-y-v+4*x*v*(u-y) = (1+4*x*v)*(x-y+u-v) := by decide

theorem char_J8 : ∀ x y : Fin 8, (1+4*x*y)*(x-y)=x-y := by decide

theorem odd_det_mod4 : ∀ a b d : Fin 4,
  a.val % 2 = 0 → d.val % 2 = 0 → b.val % 2 = 1 → a*d-b*b ≠ 1 := by decide

theorem mod3_symmetric : ∀ a b d : Fin 3,
  a*d-b*b=1 → (b=0 ∧ a=d) ∨ a+d=0 := by decide

#print axioms parity8
#print axioms odd_square8
#print axioms char_product8
#print axioms char_J8
#print axioms odd_det_mod4
#print axioms mod3_symmetric
end LocalizedBoost119
