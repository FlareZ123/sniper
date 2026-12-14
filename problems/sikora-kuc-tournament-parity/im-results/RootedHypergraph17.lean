import Std
namespace RootedHypergraph17

theorem exponent_identity (w q r e rho : Int) :
    -(w + q*r - 1)*e + w*(e-rho) = -((q*r - 1)*e + w*rho) := by
  simp only [Int.sub_eq_add_neg, Int.add_mul, Int.mul_add, Int.neg_mul, Int.neg_add, Int.neg_neg, Int.mul_neg]
  omega

theorem anchor_shift_parity (w b a : Nat) (hw : w % 2 = 1) :
    (w * (b + a) + w*b) % 2 = a % 2 := by
  have h1 : (w * (b + a)) % 2 = (b + a) % 2 := by
    rw [Nat.mul_mod, hw]
    simp
  have h2 : (w * b) % 2 = b % 2 := by
    rw [Nat.mul_mod, hw]
    simp
  rw [Nat.add_mod, h1, h2]
  omega

end RootedHypergraph17
